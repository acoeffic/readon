-- 25/12/2026 : les notifications ne sont plus créées que par la base.
--
-- Avant, tout compte connecté pouvait insérer une notification chez quelqu'un
-- en se faisant passer pour un tiers (from_user_id libre), push compris.
-- L'app n'insère jamais dans cette table : les triggers s'en chargent.

-- Seul trigger encore exécuté avec les droits de l'appelant.
ALTER FUNCTION public.create_like_notification() SECURITY DEFINER SET search_path = public;

DROP POLICY IF EXISTS "Users can create notifications for others" ON public.notifications;

-- Remplace la lecture de profiles.fcm_token par l'app (rappels de lecture).
CREATE OR REPLACE FUNCTION public.has_push_token()
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM profiles
    WHERE id = auth.uid() AND COALESCE(fcm_token, '') <> ''
  );
$$;
REVOKE EXECUTE ON FUNCTION public.has_push_token() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.has_push_token() TO authenticated;
