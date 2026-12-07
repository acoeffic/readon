-- Badges « Challenge » mensuels : attribution serveur.
--
-- Regle (decision 06/12/2026) : lire au moins 10 h (600 min) dans un mois calendaire
-- -> badge monthly_<mois> (jan..dec). Les 12 obtenus -> monthly_collector.
--
-- Contexte : ces 13 badges existaient au catalogue mais aucun code ne les attribuait
-- (check_and_award_badges excluait la categorie 'monthly', et l'« objectif mensuel »
-- n'existait nulle part).
--
-- Details :
--  * minutes = memes sessions que le reste du systeme de badges (terminees, hors is_too_fast) ;
--  * le mois est celui de start_time dans le fuseau du profil (defaut Europe/Paris) ;
--  * un badge n'est attribue qu'une fois par mois-de-l'annee (monthly_jan = 1er janvier reussi) ;
--  * unlocked_at = fin de la session qui a fait franchir les 600 min (donc exact en rattrapage) ;
--  * premium : le serveur ne connait pas l'abonnement ; comme le reste de check_and_award_badges,
--    aucune restriction ici (les badges sont is_premium=true au catalogue).
--
-- ROLLBACK :
--   DELETE FROM user_badges WHERE badge_id LIKE 'monthly\_%';
--   recreer le wrapper check_and_award_badges de 20261206100000_entry_badges.sql (sans monthly) ;
--   DROP FUNCTION public.check_monthly_badges(uuid);

CREATE OR REPLACE FUNCTION public.check_monthly_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text,
              badge_category text, badge_is_premium boolean, badge_is_secret boolean,
              badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
#variable_conflict use_column
DECLARE
  v_tz     text;
  v_months text[] := ARRAY['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'];
BEGIN
  SELECT COALESCE(NULLIF(p.timezone, ''), 'Europe/Paris') INTO v_tz
  FROM profiles p WHERE p.id = p_user_id;
  v_tz := COALESCE(v_tz, 'Europe/Paris');
  BEGIN
    PERFORM now() AT TIME ZONE v_tz;
  EXCEPTION WHEN OTHERS THEN
    v_tz := 'Europe/Paris';
  END;

  -- 1) un badge par mois atteint
  RETURN QUERY
  WITH s AS (
    SELECT date_trunc('month', rs.start_time AT TIME ZONE v_tz) AS m,
           rs.end_time,
           SUM(EXTRACT(EPOCH FROM (rs.end_time - rs.start_time)) / 60.0) OVER (
             PARTITION BY date_trunc('month', rs.start_time AT TIME ZONE v_tz)
             ORDER BY rs.end_time ROWS UNBOUNDED PRECEDING
           ) AS cum
    FROM reading_sessions rs
    WHERE rs.user_id = p_user_id
      AND rs.end_time IS NOT NULL
      AND (rs.is_too_fast IS NOT TRUE)
  ), hit AS (
    SELECT DISTINCT ON (EXTRACT(MONTH FROM s.m)::int)
           'monthly_' || v_months[EXTRACT(MONTH FROM s.m)::int] AS bid,
           s.end_time AS reached_at
    FROM s
    WHERE s.cum >= 600
    ORDER BY EXTRACT(MONTH FROM s.m)::int, s.end_time
  ), due AS (
    SELECT b.id, b.name, b.icon, b.color, b.category, b.is_premium, b.is_secret,
           b.is_animated, b.lottie_asset, h.reached_at
    FROM hit h
    JOIN badges b ON b.id = h.bid
    WHERE NOT EXISTS (
      SELECT 1 FROM user_badges ub
      WHERE ub.user_id = p_user_id AND ub.badge_id = b.id
    )
  ), ins AS (
    INSERT INTO user_badges (user_id, badge_id, unlocked_at)
    SELECT p_user_id, d.id, d.reached_at FROM due d
    ON CONFLICT (user_id, badge_id) DO NOTHING
    RETURNING user_badges.badge_id AS inserted_id
  )
  SELECT d.id, d.name, d.icon, d.color, d.category,
         COALESCE(d.is_premium, false), COALESCE(d.is_secret, false),
         COALESCE(d.is_animated, false), d.lottie_asset
  FROM due d JOIN ins ON ins.inserted_id = d.id;

  -- 2) Collectionneur : les 12 mois obtenus
  IF (SELECT COUNT(*) FROM user_badges ub
      WHERE ub.user_id = p_user_id
        AND ub.badge_id = ANY (SELECT 'monthly_' || x FROM unnest(v_months) x)) = 12
     AND NOT EXISTS (
       SELECT 1 FROM user_badges ub
       WHERE ub.user_id = p_user_id AND ub.badge_id = 'monthly_collector'
     ) THEN
    RETURN QUERY
    WITH ins AS (
      INSERT INTO user_badges (user_id, badge_id, unlocked_at)
      SELECT p_user_id, 'monthly_collector',
             (SELECT MAX(ub.unlocked_at) FROM user_badges ub
              WHERE ub.user_id = p_user_id
                AND ub.badge_id = ANY (SELECT 'monthly_' || x FROM unnest(v_months) x))
      ON CONFLICT (user_id, badge_id) DO NOTHING
      RETURNING user_badges.badge_id AS inserted_id
    )
    SELECT b.id, b.name, b.icon, b.color, b.category,
           COALESCE(b.is_premium, false), COALESCE(b.is_secret, false),
           COALESCE(b.is_animated, false), b.lottie_asset
    FROM badges b JOIN ins ON ins.inserted_id = b.id;
  END IF;
END;
$$;

REVOKE ALL ON FUNCTION public.check_monthly_badges(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.check_monthly_badges(uuid) TO service_role;

-- Descriptions explicites : l'utilisateur doit connaitre la regle.
UPDATE badges SET description = CASE id
  WHEN 'monthly_jan' THEN 'Lire 10 h en janvier'
  WHEN 'monthly_feb' THEN 'Lire 10 h en février'
  WHEN 'monthly_mar' THEN 'Lire 10 h en mars'
  WHEN 'monthly_apr' THEN 'Lire 10 h en avril'
  WHEN 'monthly_may' THEN 'Lire 10 h en mai'
  WHEN 'monthly_jun' THEN 'Lire 10 h en juin'
  WHEN 'monthly_jul' THEN 'Lire 10 h en juillet'
  WHEN 'monthly_aug' THEN 'Lire 10 h en août'
  WHEN 'monthly_sep' THEN 'Lire 10 h en septembre'
  WHEN 'monthly_oct' THEN 'Lire 10 h en octobre'
  WHEN 'monthly_nov' THEN 'Lire 10 h en novembre'
  WHEN 'monthly_dec' THEN 'Lire 10 h en décembre'
  WHEN 'monthly_collector' THEN 'Réussir les 12 challenges mensuels'
END
WHERE category = 'monthly';

-- Wrapper : on ajoute monthly (meme signature, memes droits)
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
END;
$$;

-- Rattrapage unique : mois deja reussis dans le passe.
SELECT count(*) FROM profiles p, LATERAL check_monthly_badges(p.id);
