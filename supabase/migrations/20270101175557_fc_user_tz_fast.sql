-- _fc_user_tz : fuseau de l'utilisateur pour les défis entre amis.
--
-- L'ancienne version joignait pg_timezone_names, une vue qui relit les
-- ~1 200 fuseaux sur disque à chaque appel (57 ms mesurés le 01/01/2027).
-- get_my_friend_challenges l'appelle 1 + 2 fois par défi actif, et deux
-- appels sont tombés en statement timeout (500) le 31/12/2026 à 23:51 UTC.
--
-- APPLIQUÉE EN PROD le 01/01/2027 (accord d'Adrien), version 20270101175557.
--
-- Même résultat (vérifié sur les 581 profils : 0 différence), en ~0,1 ms :
-- on lit profiles.timezone et on laisse Postgres valider le nom ; un fuseau
-- vide, absent ou invalide retombe sur Europe/Paris, comme avant.
CREATE OR REPLACE FUNCTION public._fc_user_tz(p_user uuid)
 RETURNS text
 LANGUAGE plpgsql
 STABLE
 SET search_path TO 'public'
AS $function$
DECLARE
  v_tz text;
BEGIN
  SELECT p.timezone INTO v_tz FROM profiles p WHERE p.id = p_user;
  IF v_tz IS NULL OR v_tz = '' THEN
    RETURN 'Europe/Paris';
  END IF;
  PERFORM now() AT TIME ZONE v_tz;
  RETURN v_tz;
EXCEPTION WHEN invalid_parameter_value THEN
  RETURN 'Europe/Paris';
END;
$function$;
