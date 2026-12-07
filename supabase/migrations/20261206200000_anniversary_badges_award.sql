-- Badges d'anniversaire : attribution cote serveur + rattrapage.
--
-- Bug : AnniversaryService inserait dans user_badges avec la colonne `earned_at`, qui
-- n'existe pas (la vraie colonne est `unlocked_at`). L'erreur PostgREST etait avalee par
-- le try/catch : aucun badge anniversaire n'a jamais ete attribue (meme cause que les
-- badges de flow, cf. 20260811_fix_streak_badges.sql).
--
-- Fix : RPC check_anniversary_badges() qui attribue TOUS les badges anniversaire dus
-- (annees revolues >= N), sans fenetre de grace : un utilisateur qui n'ouvre pas l'app
-- dans les 7 jours suivant la date anniversaire ne perd plus son badge. La fenetre de
-- 7 jours ne sert plus qu'a decider si l'animation est montree (cote client).
--
-- Premium : le serveur ne connait pas l'abonnement (RevenueCat, cote client). Comme avant,
-- le client passe p_include_premium ; les badges premium (4 et 5 ans) ne sont attribues que
-- s'il est vrai.
--
-- unlocked_at = date anniversaire reelle (created_at + N ans), pas NOW() : un rattrapage ne
-- remonte donc pas dans le fil « badges de la semaine » des amis.
--
-- ROLLBACK :
--   DROP FUNCTION public.check_anniversary_badges(boolean);
--   DELETE FROM user_badges WHERE badge_id LIKE 'anniversary\_%';

CREATE OR REPLACE FUNCTION public.check_anniversary_badges(p_include_premium boolean DEFAULT false)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
DECLARE
  v_uid     uuid := auth.uid();
  v_created timestamptz;
  v_years   integer;
BEGIN
  IF v_uid IS NULL THEN
    RETURN;
  END IF;

  SELECT u.created_at INTO v_created FROM auth.users u WHERE u.id = v_uid;
  IF v_created IS NULL THEN
    RETURN;
  END IF;

  v_years := date_part('year', age(now(), v_created))::integer;
  IF v_years < 1 THEN
    RETURN;
  END IF;

  RETURN QUERY
  WITH due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset,
           substring(b.id FROM '[0-9]+$')::integer AS yrs
    FROM badges b
    WHERE b.category = 'anniversary'
      AND substring(b.id FROM '[0-9]+$')::integer <= v_years
      AND (COALESCE(b.is_premium, false) = false OR p_include_premium)
      AND NOT EXISTS (
        SELECT 1 FROM user_badges ub
        WHERE ub.user_id = v_uid AND ub.badge_id = b.id
      )
  ), ins AS (
    INSERT INTO user_badges (user_id, badge_id, unlocked_at)
    SELECT v_uid, d.id, LEAST(now(), v_created + make_interval(years => d.yrs)) FROM due d
    ON CONFLICT (user_id, badge_id) DO NOTHING
    RETURNING user_badges.badge_id AS inserted_id
  )
  SELECT d.id, d.name, d.icon, d.color, d.category,
         COALESCE(d.is_premium, false), COALESCE(d.is_secret, false),
         COALESCE(d.is_animated, false), d.lottie_asset
  FROM due d JOIN ins ON ins.inserted_id = d.id;
END;
$$;

REVOKE ALL ON FUNCTION public.check_anniversary_badges(boolean) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.check_anniversary_badges(boolean) TO authenticated, service_role;

-- Rattrapage unique : comptes deja passes (badges gratuits uniquement).
INSERT INTO user_badges (user_id, badge_id, unlocked_at)
SELECT u.id, b.id, LEAST(now(), u.created_at + make_interval(years => substring(b.id FROM '[0-9]+$')::integer))
FROM auth.users u
JOIN badges b ON b.category = 'anniversary'
WHERE COALESCE(b.is_premium, false) = false
  AND substring(b.id FROM '[0-9]+$')::integer <= date_part('year', age(now(), u.created_at))::integer
ON CONFLICT (user_id, badge_id) DO NOTHING;
