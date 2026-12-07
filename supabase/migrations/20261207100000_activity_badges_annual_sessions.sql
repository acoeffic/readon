-- Correctif de 20261207000000_activity_badges_award.sql : badges annual_*.
--
-- La premiere version comptait tous les livres « termines » de l'annee, y compris ceux
-- marques termines sans les avoir lus (import de bibliotheque, lecture passee). Resultat :
-- 13 utilisateurs ont recu annual_1_per_month et 5 annual_2_per_month, alors qu'AUCUN n'a
-- 12 livres avec >= 3 sessions. Regle produit existante (20260409_min_sessions_for_stats) :
-- un livre termine ne compte que s'il a >= 3 sessions completees. On l'applique ici.
-- Les badges annual_* attribues par la premiere version sont retires (tous dates du 07/12/2026).
--
-- NB : get_reading_goals_progress en production n'applique PAS ce filtre (20260409 a ete
-- ecrase par une migration posterieure) ; goal_achieved_* suit l'ecran Objectifs tel qu'il est.
--
-- ROLLBACK : recreer la fonction de 20261207000000_activity_badges_award.sql.

CREATE OR REPLACE FUNCTION public.check_activity_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
DECLARE
  v_cur_year      integer := EXTRACT(YEAR FROM now())::integer;
  v_reactions     integer;
  v_first_react   timestamptz;
  v_kindle_since  timestamptz;
  v_ref           integer;
  v_club_since    timestamptz;
  v_club_members  integer;
  v_books_year    integer;
  v_cur_streak    integer;
  v_goals         integer;
BEGIN
  -- reactions
  SELECT COUNT(*)::integer, MIN(x.t) INTO v_reactions, v_first_react
  FROM (
    SELECT ar.created_at AS t FROM activity_reactions ar WHERE ar.user_id = p_user_id
    UNION ALL
    SELECT l.created_at FROM likes l WHERE l.user_id = p_user_id
  ) x;

  -- Kindle lie
  SELECT LEAST(
           (SELECT MIN(ks.created_at) FROM kindle_sync ks WHERE ks.user_id = p_user_id),
           (SELECT MIN(kd.created_at) FROM kindle_read_days kd WHERE kd.user_id = p_user_id)
         ) INTO v_kindle_since;

  -- parrainages aboutis
  SELECT COUNT(*)::integer INTO v_ref
  FROM referrals r WHERE r.referrer_id = p_user_id AND r.status = 'rewarded';

  -- clubs
  SELECT MIN(g.created_at),
         COALESCE(MAX((SELECT COUNT(*) FROM group_members m WHERE m.group_id = g.id)), 0)::integer
  INTO v_club_since, v_club_members
  FROM reading_groups g WHERE g.creator_id = p_user_id;

  -- livres termines : meilleure annee civile
  SELECT COALESCE(MAX(t.n), 0)::integer INTO v_books_year
  FROM (
    SELECT COUNT(*) AS n
    FROM user_books ub
    WHERE ub.user_id = p_user_id
      AND ub.status = 'finished'
      AND COALESCE(ub.kindle_auto_finished, false) = false
      AND (SELECT COUNT(*) FROM reading_sessions rs
           WHERE rs.user_id = p_user_id AND rs.book_id = ub.book_id::text
             AND rs.end_time IS NOT NULL) >= 3
    GROUP BY EXTRACT(YEAR FROM ub.updated_at)
  ) t;

  -- objectifs atteints (meme regle que get_reading_goals_progress / ReadingGoal.isCompleted)
  SELECT COALESCE((SELECT s.current_streak FROM get_user_streak_stats(p_user_id) s), 0)
  INTO v_cur_streak;

  SELECT COUNT(*)::integer INTO v_goals
  FROM (
    SELECT g.goal_type, g.target_value,
      CASE
        WHEN g.goal_type IN ('books_per_year', 'finish_started') THEN (
          SELECT COUNT(*)::integer FROM user_books ub
          WHERE ub.user_id = p_user_id AND ub.status = 'finished'
            AND EXTRACT(YEAR FROM ub.updated_at) = g.year)
        WHEN g.goal_type = 'nonfiction_books' THEN (
          SELECT COUNT(*)::integer FROM user_books ub JOIN books b ON b.id = ub.book_id
          WHERE ub.user_id = p_user_id AND ub.status = 'finished'
            AND EXTRACT(YEAR FROM ub.updated_at) = g.year
            AND b.genre IS NOT NULL
            AND LOWER(b.genre) NOT IN ('fiction','roman','romance','science-fiction','fantasy',
                                       'thriller','horreur','policier','manga','bande dessinee','comics'))
        WHEN g.goal_type = 'fiction_books' THEN (
          SELECT COUNT(*)::integer FROM user_books ub JOIN books b ON b.id = ub.book_id
          WHERE ub.user_id = p_user_id AND ub.status = 'finished'
            AND EXTRACT(YEAR FROM ub.updated_at) = g.year
            AND b.genre IS NOT NULL
            AND LOWER(b.genre) IN ('fiction','roman','romance','science-fiction','fantasy',
                                   'thriller','horreur','policier','manga','bande dessinee','comics'))
        WHEN g.goal_type = 'different_genres' THEN (
          SELECT COUNT(DISTINCT LOWER(b.genre))::integer FROM user_books ub JOIN books b ON b.id = ub.book_id
          WHERE ub.user_id = p_user_id AND ub.status = 'finished'
            AND EXTRACT(YEAR FROM ub.updated_at) = g.year AND b.genre IS NOT NULL)
        WHEN g.goal_type = 'days_per_week' THEN (
          SELECT COUNT(DISTINCT DATE(rs.end_time))::integer FROM reading_sessions rs
          WHERE rs.user_id = p_user_id AND rs.end_time IS NOT NULL
            AND DATE(rs.end_time) >= date_trunc('week', CURRENT_DATE)::date
            AND DATE(rs.end_time) <= CURRENT_DATE)
        WHEN g.goal_type = 'streak_target' THEN v_cur_streak
        WHEN g.goal_type = 'minutes_per_day' THEN (
          SELECT COALESCE(AVG(d.m)::integer, 0) FROM (
            SELECT SUM(EXTRACT(EPOCH FROM (rs.end_time - rs.start_time)) / 60)::integer AS m
            FROM reading_sessions rs
            WHERE rs.user_id = p_user_id AND rs.end_time IS NOT NULL
              AND DATE(rs.end_time) >= CURRENT_DATE - INTERVAL '7 days'
            GROUP BY DATE(rs.end_time)) d)
        ELSE 0
      END AS cur,
      CASE WHEN g.goal_type = 'finish_started' THEN (
        SELECT COUNT(*)::integer FROM user_books ub
        WHERE ub.user_id = p_user_id AND ub.status IN ('reading', 'finished')
          AND EXTRACT(YEAR FROM ub.created_at) = g.year)
      END AS extra
    FROM reading_goals g
    WHERE g.user_id = p_user_id
      AND g.target_value > 0
      AND (g.goal_type IN ('books_per_year','nonfiction_books','fiction_books','different_genres','finish_started')
           OR (g.is_active AND g.year = v_cur_year))
  ) q
  WHERE CASE WHEN q.goal_type = 'finish_started'
             THEN COALESCE(q.extra, 0) > 0 AND q.cur >= q.extra
             ELSE q.cur >= q.target_value END;

  RETURN QUERY
  WITH cand(id, metric, since) AS (
    VALUES
      ('social_first_like',   COALESCE(v_reactions, 0),                     v_first_react),
      ('engage_kindle',       (v_kindle_since IS NOT NULL)::integer,        v_kindle_since),
      ('engage_invite_1',     v_ref,
         (SELECT COALESCE(r.rewarded_at, r.created_at) FROM referrals r
           WHERE r.referrer_id = p_user_id AND r.status = 'rewarded'
           ORDER BY COALESCE(r.rewarded_at, r.created_at) OFFSET 0 LIMIT 1)),
      ('social_invite_10',    v_ref,
         (SELECT COALESCE(r.rewarded_at, r.created_at) FROM referrals r
           WHERE r.referrer_id = p_user_id AND r.status = 'rewarded'
           ORDER BY COALESCE(r.rewarded_at, r.created_at) OFFSET 9 LIMIT 1)),
      ('social_invite_25',    v_ref,
         (SELECT COALESCE(r.rewarded_at, r.created_at) FROM referrals r
           WHERE r.referrer_id = p_user_id AND r.status = 'rewarded'
           ORDER BY COALESCE(r.rewarded_at, r.created_at) OFFSET 24 LIMIT 1)),
      ('social_club_founder', (v_club_since IS NOT NULL)::integer,          v_club_since),
      ('social_club_leader',  COALESCE(v_club_members, 0),                  NULL::timestamptz),
      ('annual_1_per_month',  v_books_year,                                 NULL::timestamptz),
      ('annual_2_per_month',  v_books_year,                                 NULL::timestamptz),
      ('annual_1_per_week',   v_books_year,                                 NULL::timestamptz),
      ('annual_centenaire',   v_books_year,                                 NULL::timestamptz),
      ('goal_achieved_1',     v_goals,                                      NULL::timestamptz),
      ('goal_achieved_5',     v_goals,                                      NULL::timestamptz)
  ), due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset, c.since
    FROM cand c
    JOIN badges b ON b.id = c.id
    WHERE c.metric >= b.requirement
      AND NOT EXISTS (
        SELECT 1 FROM user_badges ub
        WHERE ub.user_id = p_user_id AND ub.badge_id = b.id
      )
  ), ins AS (
    INSERT INTO user_badges (user_id, badge_id, unlocked_at)
    SELECT p_user_id, d.id, LEAST(now(), COALESCE(d.since, now())) FROM due d
    ON CONFLICT (user_id, badge_id) DO NOTHING
    RETURNING user_badges.badge_id AS inserted_id
  )
  SELECT d.id, d.name, d.icon, d.color, d.category,
         COALESCE(d.is_premium, false), COALESCE(d.is_secret, false),
         COALESCE(d.is_animated, false), d.lottie_asset
  FROM due d JOIN ins ON ins.inserted_id = d.id;
END;
$$;

DELETE FROM user_badges
WHERE badge_id IN ('annual_1_per_month','annual_2_per_month','annual_1_per_week','annual_centenaire');
