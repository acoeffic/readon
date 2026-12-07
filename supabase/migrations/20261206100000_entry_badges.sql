-- Badges d'entree : combler le vide entre « Une Heure de Magie » (1 h) et
-- « Lecteur du Dimanche » (10 h), pour offrir un deblocage dans la 1re semaine.
--
--   time_3h            (reading_time) 3 h cumulees       -> gere par check_and_award_badges_core
--   habit_sessions_3   (habit)        3 sessions
--   habit_days_5       (habit)        5 jours de lecture differents
--   habit_sessions_10  (habit)        10 sessions
--
-- La categorie « habit » est NOUVELLE a dessein : dans la RPC d'origine, tout badge
-- `reading_time` autre que time_first est compare aux MINUTES ; y mettre un badge
-- « nombre de sessions » le debloquerait par erreur des la 3e minute.
--
-- Definition d'une « vraie » session / d'un jour de lecture : memes regles que le flow
-- (get_user_streak_stats) : >= 2 min, >= 1 page lue, pas is_too_fast, et les sessions
-- manuelles ante-datees (hors Kindle) ne comptent pas. Jours Kindle inclus pour les jours.
--
-- ROLLBACK :
--   DELETE FROM user_badges WHERE badge_id IN ('time_3h','habit_sessions_3','habit_days_5','habit_sessions_10');
--   DELETE FROM badges WHERE id IN ('time_3h','habit_sessions_3','habit_days_5','habit_sessions_10');
--   UPDATE badges SET sort_order = sort_order - 1 WHERE id IN ('time_10h','time_50h','time_100h','time_250h','time_500h','time_1000h');
--   puis recreer les wrappers de 20261206000000_genre_badges_award.sql ; DROP FUNCTION check_habit_badges(uuid), habit_stats(uuid);

-- 1) catalogue
INSERT INTO badges (id, name, description, icon, category, requirement, color,
                    is_premium, is_secret, is_animated, progress_unit, sort_order)
VALUES
  ('time_3h',           'Trois Heures Envolées', '3h de lecture cumulées',      '⏳',  'reading_time', 180, '#1B7FD6', false, false, false, 'minutes',  3),
  ('habit_sessions_3',  'Rendez-vous Pris',      '3 sessions de lecture',       '🔖',  'habit',          3, '#26A69A', false, false, false, 'sessions', 1),
  ('habit_days_5',      'Le Rituel',             'Lire 5 jours différents',     '🕯️', 'habit',          5, '#00897B', false, false, false, 'jours',    2),
  ('habit_sessions_10', 'Lecteur Assidu',        '10 sessions de lecture',      '🛋️', 'habit',         10, '#00796B', false, false, false, 'sessions', 3)
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name, description = EXCLUDED.description, icon = EXCLUDED.icon,
  category = EXCLUDED.category, requirement = EXCLUDED.requirement, color = EXCLUDED.color,
  is_premium = EXCLUDED.is_premium, is_secret = EXCLUDED.is_secret, is_animated = EXCLUDED.is_animated,
  progress_unit = EXCLUDED.progress_unit, sort_order = EXCLUDED.sort_order;

-- time_3h s'intercale entre time_1h (2) et time_10h
UPDATE badges SET sort_order = CASE id
  WHEN 'time_10h' THEN 4 WHEN 'time_50h' THEN 5 WHEN 'time_100h' THEN 6
  WHEN 'time_250h' THEN 7 WHEN 'time_500h' THEN 8 WHEN 'time_1000h' THEN 9 END
WHERE id IN ('time_10h','time_50h','time_100h','time_250h','time_500h','time_1000h');

-- 2) compteurs d'habitude
CREATE OR REPLACE FUNCTION public.habit_stats(p_user_id uuid)
RETURNS TABLE(sessions integer, read_days integer)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path TO 'public' AS $$
DECLARE
  v_tz text;
BEGIN
  SELECT COALESCE(NULLIF(p.timezone, ''), 'Europe/Paris') INTO v_tz
  FROM profiles p WHERE p.id = p_user_id;
  v_tz := COALESCE(v_tz, 'Europe/Paris');
  BEGIN
    PERFORM now() AT TIME ZONE v_tz;
  EXCEPTION WHEN OTHERS THEN
    v_tz := 'Europe/Paris';
  END;

  RETURN QUERY
  WITH valid AS (
    SELECT (rs.end_time AT TIME ZONE v_tz)::date AS d
    FROM reading_sessions rs
    WHERE rs.user_id = p_user_id
      AND rs.end_time IS NOT NULL
      AND (rs.is_too_fast IS NOT TRUE)
      AND rs.start_page IS NOT NULL AND rs.end_page IS NOT NULL
      AND (rs.end_page - rs.start_page) >= 1
      AND (rs.end_time - rs.start_time) >= interval '2 minutes'
      AND NOT (
        COALESCE(rs.is_manual, false)
        AND rs.source IS DISTINCT FROM 'kindle'
        AND (rs.end_time AT TIME ZONE v_tz)::date <> (rs.created_at AT TIME ZONE v_tz)::date
      )
  )
  SELECT
    (SELECT COUNT(*)::integer FROM valid),
    (SELECT COUNT(*)::integer FROM (
        SELECT d FROM valid
        UNION
        SELECT kd.day FROM kindle_read_days kd WHERE kd.user_id = p_user_id
     ) t);
END;
$$;

-- 3) attribution
CREATE OR REPLACE FUNCTION public.check_habit_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
BEGIN
  RETURN QUERY
  WITH h AS (SELECT s.sessions, s.read_days FROM habit_stats(p_user_id) s),
  due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset
    FROM badges b, h
    WHERE b.category = 'habit'
      AND (CASE WHEN b.id LIKE 'habit_days_%' THEN h.read_days ELSE h.sessions END) >= b.requirement
      AND NOT EXISTS (
        SELECT 1 FROM user_badges ub
        WHERE ub.user_id = p_user_id AND ub.badge_id = b.id
      )
  ), ins AS (
    INSERT INTO user_badges (user_id, badge_id, unlocked_at)
    SELECT p_user_id, d.id, NOW() FROM due d
    ON CONFLICT (user_id, badge_id) DO NOTHING
    RETURNING user_badges.badge_id AS inserted_id
  )
  SELECT d.id, d.name, d.icon, d.color, d.category,
         COALESCE(d.is_premium, false), COALESCE(d.is_secret, false),
         COALESCE(d.is_animated, false), d.lottie_asset
  FROM due d JOIN ins ON ins.inserted_id = d.id;
END;
$$;

-- 4) wrappers : on ajoute habit aux genres (memes signatures, memes droits)
CREATE OR REPLACE FUNCTION public.check_and_award_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  RETURN QUERY SELECT * FROM check_and_award_badges_core(p_user_id);
  RETURN QUERY SELECT * FROM check_genre_badges(p_user_id);
  RETURN QUERY SELECT * FROM check_habit_badges(p_user_id);
END;
$$;

CREATE OR REPLACE FUNCTION public.get_all_user_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, name text, description text, icon text, category text,
              requirement integer, color text, is_premium boolean, is_secret boolean,
              is_animated boolean, progress_unit text, lottie_asset text, sort_order integer,
              tier text, unlocked_at timestamptz, progress integer, is_unlocked boolean)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
BEGIN
  RETURN QUERY
  WITH g AS (SELECT gc.grp, gc.n FROM genre_book_counts(p_user_id) gc),
       h AS (SELECT s.sessions, s.read_days FROM habit_stats(p_user_id) s)
  SELECT c.badge_id, c.name, c.description, c.icon, c.category, c.requirement, c.color,
         c.is_premium, c.is_secret, c.is_animated, c.progress_unit, c.lottie_asset,
         c.sort_order, c.tier, c.unlocked_at,
         CASE
           WHEN c.category = 'genres' AND badge_genre_group(c.badge_id) IS NOT NULL
             THEN LEAST(COALESCE(g.n, 0), c.requirement)
           WHEN c.category = 'habit'
             THEN LEAST(CASE WHEN c.badge_id LIKE 'habit_days_%' THEN h.read_days ELSE h.sessions END, c.requirement)
           ELSE c.progress
         END,
         c.is_unlocked
  FROM get_all_user_badges_core(p_user_id) c
  LEFT JOIN g ON g.grp = badge_genre_group(c.badge_id)
  CROSS JOIN h
  ORDER BY c.category, c.sort_order, c.requirement;
END;
$$;

-- 5) droits : briques internes reservees au service_role
REVOKE ALL ON FUNCTION public.habit_stats(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.check_habit_badges(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.habit_stats(uuid), public.check_habit_badges(uuid) TO service_role;
