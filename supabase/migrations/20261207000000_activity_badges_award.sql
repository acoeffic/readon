-- Badges dont la donnee existe deja mais qu'aucune regle n'attribuait.
--
--  social_first_like     1re reaction donnee. L'ancienne regle comptait la table `likes` (vide,
--                        remplacee par `activity_reactions`) ; on compte les deux.
--  engage_kindle         compte Kindle lie (ligne dans kindle_sync ou kindle_read_days).
--  engage_invite_1,
--  social_invite_10/25   amis parraines dont le parrainage est `rewarded` (le filleul a termine
--                        sa 1re session : meme definition que le compteur de ReferralService).
--  social_club_founder   a cree au moins un club (reading_groups.creator_id).
--  social_club_leader    a un club cree par lui avec >= 10 membres.
--  annual_*              12 / 24 / 52 / 100 livres termines dans une meme annee civile
--                        (memes livres que books_*: termines, hors kindle_auto_finished).
--  goal_achieved_1/5     1 / 5 objectifs atteints. Atteint = meme regle que l'ecran Objectifs
--                        (get_reading_goals_progress : current_value >= target_value ; pour
--                        finish_started, termines >= demarres ; pour streak_target, flow
--                        courant). Les objectifs « glissants » (jours/semaine, minutes/jour,
--                        flow) ne comptent que s'ils sont actifs pour l'annee en cours.
--                        L'ancienne regle forcait ce compteur a 0 dans check_and_award_badges_core.
--
-- unlocked_at = vraie date quand elle est connue (1re reaction, lien Kindle, N-ieme parrainage,
-- creation du club), sinon now(). Premium : comme le reste de check_and_award_badges, le serveur
-- ne restreint pas (social_invite_* et social_club_* sont is_premium=true au catalogue).
--
-- ROLLBACK :
--   DELETE FROM user_badges WHERE badge_id IN ('social_first_like','engage_kindle','engage_invite_1',
--     'social_invite_10','social_invite_25','social_club_founder','social_club_leader',
--     'annual_1_per_month','annual_2_per_month','annual_1_per_week','annual_centenaire',
--     'goal_achieved_1','goal_achieved_5');   -- attention : supprime aussi ceux eventuellement obtenus avant
--   recreer le wrapper check_and_award_badges de 20261206300000_monthly_badges_award.sql (sans activity) ;
--   DROP FUNCTION public.check_activity_badges(uuid);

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

REVOKE ALL ON FUNCTION public.check_activity_badges(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.check_activity_badges(uuid) TO service_role;

-- Wrapper : on ajoute activity (meme signature, memes droits)
CREATE OR REPLACE FUNCTION public.check_and_award_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  RETURN QUERY SELECT * FROM check_and_award_badges_core(p_user_id);
  RETURN QUERY SELECT * FROM check_genre_badges(p_user_id);
  RETURN QUERY SELECT * FROM check_habit_badges(p_user_id);
  RETURN QUERY SELECT * FROM check_monthly_badges(p_user_id);
  RETURN QUERY SELECT * FROM check_activity_badges(p_user_id);
END;
$$;

-- Rattrapage unique
SELECT count(*) FROM profiles p, LATERAL check_activity_badges(p.id);
