-- =====================================================================
-- Migration : mode solo (30/11/2026)
--
-- « Je lis pour moi » : profil privé, introuvable, et rien n'est publié
-- dans le feed des amis. Réglage disponible dans Réglages > Confidentialité,
-- jamais proposé de façon proactive.
--
-- Choix de conception
-- -------------------
-- * On n'utilise PAS is_hidden pour « cacher par défaut » : is_hidden exclut
--   aussi les sessions de la flamme du propriétaire (flow_service) et les
--   livres terminés de ses propres stats (statistics_service). Un solo y
--   perdrait sa flamme et ses stats.
-- * Le feed passe déjà par un point de contrôle unique à l'insertion des
--   activités (block_hidden_content_activities, 31/07/2026) : on y ajoute
--   « auteur en mode solo » → aucune activité, donc rien à fan-out.
-- * Solo force is_profile_private = TRUE (trigger) : exclusion des
--   suggestions d'amis et des vues du feed communautaire, déjà en place.
-- * Limite connue : les amis DÉJÀ acceptés gardent l'accès aux stats d'un
--   profil privé (RPC get_friend_*). À fermer dans une étape suivante si
--   « solo » doit aussi cacher aux amis existants.
-- =====================================================================

ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS solo_mode boolean NOT NULL DEFAULT false;

-- Grant par colonne (cf. 20260814_lock_profiles_privileged_columns).
GRANT UPDATE (solo_mode) ON public.profiles TO authenticated;

-- 1. Solo ⇒ profil privé, y compris si le client tente de le repasser public.
CREATE OR REPLACE FUNCTION public.profiles_solo_forces_private()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.is_profile_private := TRUE;
  RETURN NEW;
END;
$$;
REVOKE ALL ON FUNCTION public.profiles_solo_forces_private() FROM PUBLIC, anon, authenticated;

DROP TRIGGER IF EXISTS trg_profiles_solo_forces_private ON public.profiles;
CREATE TRIGGER trg_profiles_solo_forces_private
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW
  WHEN (NEW.solo_mode)
  EXECUTE FUNCTION public.profiles_solo_forces_private();

-- 2. Introuvable dans la recherche par nom.
CREATE OR REPLACE FUNCTION public.search_users_by_name(p_term text, p_limit integer DEFAULT 20)
 RETURNS TABLE(id uuid, display_name text)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_pattern TEXT;
BEGIN
  IF p_term IS NULL OR length(trim(p_term)) < 2 THEN
    RETURN;
  END IF;

  -- Échapper les wildcards LIKE de l'input, puis wrapper avec %...%
  v_pattern := '%' || replace(replace(unaccent(lower(trim(p_term))), '%', '\%'), '_', '\_') || '%';

  RETURN QUERY
  SELECT p.id, p.display_name
  FROM profiles p
  WHERE unaccent(lower(p.display_name)) LIKE v_pattern
    AND NOT COALESCE(p.solo_mode, FALSE)
  LIMIT p_limit;
END;
$function$;

-- 3. Aucune activité de feed pour un auteur en mode solo.
CREATE OR REPLACE FUNCTION public.block_hidden_content_activities()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  v_book_id    TEXT := NEW.payload->>'book_id';
  v_session_id TEXT := NEW.payload->>'session_id';
BEGIN
  IF EXISTS (
    SELECT 1 FROM profiles p
    WHERE p.id = NEW.author_id
      AND COALESCE(p.solo_mode, FALSE)
  ) THEN
    RETURN NULL;
  END IF;

  IF v_book_id IS NOT NULL AND EXISTS (
    SELECT 1 FROM user_books ub
    WHERE ub.user_id = NEW.author_id
      AND ub.book_id::text = v_book_id
      AND COALESCE(ub.is_hidden, FALSE)
  ) THEN
    RETURN NULL;
  END IF;

  IF v_session_id IS NOT NULL AND EXISTS (
    SELECT 1 FROM reading_sessions rs
    WHERE rs.id::text = v_session_id
      AND rs.user_id = NEW.author_id
      AND COALESCE(rs.is_hidden, FALSE)
  ) THEN
    RETURN NULL;
  END IF;

  RETURN NEW;
END;
$function$;
