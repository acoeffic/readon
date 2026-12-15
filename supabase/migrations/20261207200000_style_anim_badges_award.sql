-- Badges « style », « animes » et secret_flash : attribution serveur.
--
--  anim_fire_burst      une session de >= 3 h d'affilee (hors sessions corrigees/trop longues)
--  anim_weekend_warrior >= 5 h de lecture sur un meme week-end (samedi + dimanche, fuseau du profil)
--  anim_rising_star     10 livres termines dans un meme mois calendaire
--  style_speed_reader   3 livres termines en 7 jours
--  style_slow_reader    un livre termine, 1re session il y a >= 3 mois
--  style_big_books      5 livres termines de >= 500 pages
--  style_polyglot       livres termines dans >= 2 langues (code langue normalise : pt-BR = pt)
--  style_contemporary   10 livres termines publies dans l'annee en cours
--  secret_flash         3 violations de vitesse enregistrees (table speed_violations)
--
-- Un livre « termine » compte seulement s'il a >= 3 sessions valides (regle des stats,
-- 20260409_min_sessions_for_stats). Sessions valides = terminees, non is_too_fast, non cachees,
-- et sessions manuelles ante-datees exclues (hors Kindle), comme habit_stats.
-- Date de fin d'un livre = fin de sa derniere session valide (insensible aux modifications
-- ulterieures de user_books.updated_at).
--
-- NON implementes faute de donnee : style_rereader (aucun historique de relecture),
-- style_classic (pas de notion de « classique »), style_indie (pas de statut d'editeur independant).
--
-- Premium : comme le reste de check_and_award_badges, le serveur ne restreint pas
-- (anim_* et style_* sont is_premium=true au catalogue).
--
-- ROLLBACK :
--   DELETE FROM user_badges WHERE badge_id IN ('anim_fire_burst','anim_weekend_warrior','anim_rising_star',
--     'style_speed_reader','style_slow_reader','style_big_books','style_polyglot','style_contemporary','secret_flash');
--   recreer le wrapper check_and_award_badges de 20261207000000_activity_badges_award.sql ;
--   DROP FUNCTION public.check_style_badges(uuid);

CREATE OR REPLACE FUNCTION public.check_style_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
DECLARE
  v_tz       text;
  v_cur_year integer := EXTRACT(YEAR FROM now())::integer;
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
  WITH vs AS (
    SELECT rs.book_id, rs.start_time, rs.end_time, rs.is_too_long, rs.duration_capped_from_seconds
    FROM reading_sessions rs
    WHERE rs.user_id = p_user_id
      AND rs.end_time IS NOT NULL
      AND (rs.is_too_fast IS NOT TRUE)
      AND COALESCE(rs.is_hidden, false) = false
      AND NOT (
        COALESCE(rs.is_manual, false)
        AND rs.source IS DISTINCT FROM 'kindle'
        AND (rs.end_time AT TIME ZONE v_tz)::date <> (rs.created_at AT TIME ZONE v_tz)::date
      )
  ), fin AS (
    SELECT b.page_count, b.language, b.published_date, s.first_start, s.last_end
    FROM user_books ub
    JOIN books b ON b.id = ub.book_id
    JOIN LATERAL (
      SELECT MIN(v.start_time) AS first_start, MAX(v.end_time) AS last_end, COUNT(*) AS n
      FROM vs v WHERE v.book_id = ub.book_id::text
    ) s ON s.n >= 3
    WHERE ub.user_id = p_user_id
      AND ub.status = 'finished'
      AND COALESCE(ub.kindle_auto_finished, false) = false
  ), wk AS (
    SELECT v.end_time,
           EXTRACT(EPOCH FROM (v.end_time - v.start_time)) / 60.0 AS mins,
           ((v.start_time AT TIME ZONE v_tz)::date
             - CASE WHEN EXTRACT(ISODOW FROM (v.start_time AT TIME ZONE v_tz)) = 7 THEN 1 ELSE 0 END) AS wkend
    FROM vs v
    WHERE EXTRACT(ISODOW FROM (v.start_time AT TIME ZONE v_tz)) IN (6, 7)
      AND v.is_too_long IS NOT TRUE
      AND v.duration_capped_from_seconds IS NULL
  ), cand(id, since) AS (
    VALUES
      ('anim_fire_burst',
        (SELECT MIN(v.end_time) FROM vs v
          WHERE v.end_time - v.start_time >= interval '3 hours'
            AND v.is_too_long IS NOT TRUE AND v.duration_capped_from_seconds IS NULL)),
      ('anim_weekend_warrior',
        (SELECT MIN(x.end_time) FROM (
            SELECT w.end_time,
                   SUM(w.mins) OVER (PARTITION BY w.wkend ORDER BY w.end_time) AS cum
            FROM wk w) x
          WHERE x.cum >= 300)),
      ('anim_rising_star',
        (SELECT MIN(x.last_end) FROM (
            SELECT f.last_end,
                   ROW_NUMBER() OVER (PARTITION BY date_trunc('month', f.last_end AT TIME ZONE v_tz)
                                      ORDER BY f.last_end) AS rn
            FROM fin f) x
          WHERE x.rn = 10)),
      ('style_speed_reader',
        (SELECT MIN(x.last_end) FROM (
            SELECT f.last_end, LAG(f.last_end, 2) OVER (ORDER BY f.last_end) AS l2
            FROM fin f) x
          WHERE x.l2 IS NOT NULL AND x.last_end - x.l2 <= interval '7 days')),
      ('style_slow_reader',
        (SELECT MIN(f.last_end) FROM fin f
          WHERE f.last_end - f.first_start >= interval '3 months')),
      ('style_big_books',
        (SELECT f.last_end FROM fin f WHERE f.page_count >= 500
          ORDER BY f.last_end OFFSET 4 LIMIT 1)),
      ('style_polyglot',
        (SELECT x.last_end FROM (
            SELECT f.last_end,
                   ROW_NUMBER() OVER (PARTITION BY split_part(lower(f.language), '-', 1)
                                      ORDER BY f.last_end) AS rn
            FROM fin f WHERE COALESCE(f.language, '') <> '') x
          WHERE x.rn = 1 ORDER BY x.last_end OFFSET 1 LIMIT 1)),
      ('style_contemporary',
        (SELECT f.last_end FROM fin f
          WHERE substring(f.published_date FROM '^[0-9]{4}')::integer = v_cur_year
          ORDER BY f.last_end OFFSET 9 LIMIT 1)),
      ('secret_flash',
        (SELECT sv.created_at FROM speed_violations sv
          WHERE sv.user_id = p_user_id ORDER BY sv.created_at OFFSET 2 LIMIT 1))
  ), due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset, c.since
    FROM cand c
    JOIN badges b ON b.id = c.id
    WHERE c.since IS NOT NULL
      AND NOT EXISTS (
        SELECT 1 FROM user_badges ub
        WHERE ub.user_id = p_user_id AND ub.badge_id = b.id
      )
  ), ins AS (
    INSERT INTO user_badges (user_id, badge_id, unlocked_at)
    SELECT p_user_id, d.id, LEAST(now(), d.since) FROM due d
    ON CONFLICT (user_id, badge_id) DO NOTHING
    RETURNING user_badges.badge_id AS inserted_id
  )
  SELECT d.id, d.name, d.icon, d.color, d.category,
         COALESCE(d.is_premium, false), COALESCE(d.is_secret, false),
         COALESCE(d.is_animated, false), d.lottie_asset
  FROM due d JOIN ins ON ins.inserted_id = d.id;
END;
$$;

REVOKE ALL ON FUNCTION public.check_style_badges(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.check_style_badges(uuid) TO service_role;

-- Wrapper : on ajoute style (meme signature, memes droits)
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
  RETURN QUERY SELECT * FROM check_style_badges(p_user_id);
END;
$$;

-- Rattrapage unique
SELECT count(*) FROM profiles p, LATERAL check_style_badges(p.id);
