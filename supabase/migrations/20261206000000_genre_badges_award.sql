-- Badges de genre : attribution + progression (32 badges)
--
-- Contexte : check_and_award_badges ignorait les 28 progressions par genre
-- (genre_{polar,sf,horreur,bio,histoire,devperso,romance}_{apprenti,adepte,maitre,legende})
-- et les 4 maitres (genre_master_{thriller,romance,sf,fantasy}), et
-- get_all_user_badges renvoyait progress = 0 pour eux.
--
-- Approche non destructive : on ne reecrit pas les grosses fonctions existantes.
--   * check_and_award_badges  -> renommee _core, remplacee par un wrapper (core + genres)
--   * get_all_user_badges     -> renommee _core, remplacee par un wrapper (surcharge progress)
-- Les signatures, noms et droits publics restent identiques.
--
-- ROLLBACK :
--   DROP FUNCTION public.check_and_award_badges(uuid);
--   ALTER FUNCTION public.check_and_award_badges_core(uuid) RENAME TO check_and_award_badges;
--   DROP FUNCTION public.get_all_user_badges(uuid);
--   ALTER FUNCTION public.get_all_user_badges_core(uuid) RENAME TO get_all_user_badges;
--   DROP FUNCTION public.check_genre_badges(uuid), public.genre_book_counts(uuid),
--                 public.badge_genre_group(text), public.genre_badge_group(text);

-- 1) genre de l'app -> groupe de badge
CREATE OR REPLACE FUNCTION public.genre_badge_group(p_genre text)
RETURNS text LANGUAGE sql IMMUTABLE SET search_path TO 'public' AS $$
  SELECT CASE p_genre
    WHEN 'Thriller' THEN 'polar'
    WHEN 'Policier' THEN 'polar'
    WHEN 'Science-Fiction' THEN 'sf'
    WHEN 'Fantasy' THEN 'fantasy'
    WHEN 'Romance' THEN 'romance'
    WHEN 'Horreur' THEN 'horreur'
    WHEN 'Biographie' THEN 'bio'
    WHEN 'Histoire' THEN 'histoire'
    WHEN 'Développement personnel' THEN 'devperso'
    ELSE NULL
  END
$$;

-- 2) id de badge -> groupe (NULL si ce n'est pas un badge de compteur par genre)
CREATE OR REPLACE FUNCTION public.badge_genre_group(p_badge_id text)
RETURNS text LANGUAGE sql IMMUTABLE SET search_path TO 'public' AS $$
  SELECT CASE
    WHEN p_badge_id ~ '^genre_(polar|sf|horreur|bio|histoire|devperso|romance)_(apprenti|adepte|maitre|legende)$'
      THEN substring(p_badge_id from '^genre_([a-z]+)_')
    WHEN p_badge_id = 'genre_master_thriller' THEN 'polar'
    WHEN p_badge_id = 'genre_master_romance'  THEN 'romance'
    WHEN p_badge_id = 'genre_master_sf'       THEN 'sf'
    WHEN p_badge_id = 'genre_master_fantasy'  THEN 'fantasy'
    ELSE NULL
  END
$$;

-- 3) livres termines par groupe (memes filtres que check_and_award_badges :
--    status finished, hors fins auto Kindle)
CREATE OR REPLACE FUNCTION public.genre_book_counts(p_user_id uuid)
RETURNS TABLE(grp text, n integer)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public' AS $$
  SELECT genre_badge_group(b.genre) AS grp, COUNT(*)::integer AS n
  FROM user_books ub
  JOIN books b ON b.id = ub.book_id
  WHERE ub.user_id = p_user_id
    AND ub.status = 'finished'
    AND COALESCE(ub.kindle_auto_finished, false) = false
    AND genre_badge_group(b.genre) IS NOT NULL
  GROUP BY 1
$$;

-- 4) attribution
CREATE OR REPLACE FUNCTION public.check_genre_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
BEGIN
  RETURN QUERY
  WITH counts AS (
    SELECT g.grp, g.n FROM genre_book_counts(p_user_id) g
  ), due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset
    FROM badges b
    JOIN counts c ON c.grp = badge_genre_group(b.id)
    WHERE b.category = 'genres'
      AND c.n >= b.requirement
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

-- 5) wrapper check_and_award_badges
ALTER FUNCTION public.check_and_award_badges(uuid) RENAME TO check_and_award_badges_core;

CREATE FUNCTION public.check_and_award_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  RETURN QUERY SELECT * FROM check_and_award_badges_core(p_user_id);
  RETURN QUERY SELECT * FROM check_genre_badges(p_user_id);
END;
$$;

-- 6) wrapper get_all_user_badges : progression reelle pour les badges de genre
ALTER FUNCTION public.get_all_user_badges(uuid) RENAME TO get_all_user_badges_core;

CREATE FUNCTION public.get_all_user_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, name text, description text, icon text, category text,
              requirement integer, color text, is_premium boolean, is_secret boolean,
              is_animated boolean, progress_unit text, lottie_asset text, sort_order integer,
              tier text, unlocked_at timestamptz, progress integer, is_unlocked boolean)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
BEGIN
  RETURN QUERY
  WITH g AS (SELECT gc.grp, gc.n FROM genre_book_counts(p_user_id) gc)
  SELECT c.badge_id, c.name, c.description, c.icon, c.category, c.requirement, c.color,
         c.is_premium, c.is_secret, c.is_animated, c.progress_unit, c.lottie_asset,
         c.sort_order, c.tier, c.unlocked_at,
         CASE WHEN c.category = 'genres' AND badge_genre_group(c.badge_id) IS NOT NULL
              THEN LEAST(COALESCE(g.n, 0), c.requirement)
              ELSE c.progress END,
         c.is_unlocked
  FROM get_all_user_badges_core(p_user_id) c
  LEFT JOIN g ON g.grp = badge_genre_group(c.badge_id)
  ORDER BY c.category, c.sort_order, c.requirement;
END;
$$;

-- 7) droits : memes que les fonctions d'origine ; les briques internes ne sont pas exposees
REVOKE ALL ON FUNCTION public.check_and_award_badges(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.check_and_award_badges(uuid) TO authenticated, service_role;
REVOKE ALL ON FUNCTION public.get_all_user_badges(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_all_user_badges(uuid) TO authenticated, service_role;

REVOKE ALL ON FUNCTION public.check_and_award_badges_core(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.get_all_user_badges_core(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.check_genre_badges(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.genre_book_counts(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.check_and_award_badges_core(uuid), public.get_all_user_badges_core(uuid),
  public.check_genre_badges(uuid), public.genre_book_counts(uuid) TO service_role;
GRANT EXECUTE ON FUNCTION public.badge_genre_group(text), public.genre_badge_group(text)
  TO authenticated, service_role;
