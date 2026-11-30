-- 2026-11-20 — Muse : recommandations structurées + feedback lecteur.
-- ai-chat renvoie désormais des livres vérifiés (existence, pas déjà dans la
-- bibliothèque) ; chaque livre est tracé ici pour ne pas être reproposé et pour
-- capter le feedback (« déjà lu », « pas pour moi »). Migration additive.

ALTER TABLE public.ai_messages
  ADD COLUMN IF NOT EXISTS metadata jsonb;

CREATE TABLE IF NOT EXISTS public.muse_recommendations (
  id              bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id         uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  conversation_id bigint REFERENCES public.ai_conversations(id) ON DELETE CASCADE,
  message_id      bigint REFERENCES public.ai_messages(id) ON DELETE CASCADE,
  title           text NOT NULL CHECK (char_length(title) <= 300),
  author          text CHECK (char_length(author) <= 300),
  google_id       text,
  cover_url       text,
  reason          text CHECK (char_length(reason) <= 600),
  status          text NOT NULL DEFAULT 'shown'
                  CHECK (status IN ('shown', 'added', 'dismissed', 'already_read')),
  created_at      timestamptz NOT NULL DEFAULT now(),
  updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS muse_recommendations_user_idx
  ON public.muse_recommendations (user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS muse_recommendations_message_idx
  ON public.muse_recommendations (message_id);

ALTER TABLE public.muse_recommendations ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.muse_recommendations FROM anon, authenticated;
GRANT SELECT ON public.muse_recommendations TO authenticated;
GRANT UPDATE (status, updated_at) ON public.muse_recommendations TO authenticated;

DROP POLICY IF EXISTS muse_recommendations_select_own ON public.muse_recommendations;
CREATE POLICY muse_recommendations_select_own ON public.muse_recommendations
  FOR SELECT TO authenticated USING (user_id = auth.uid());

DROP POLICY IF EXISTS muse_recommendations_update_own ON public.muse_recommendations;
CREATE POLICY muse_recommendations_update_own ON public.muse_recommendations
  FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());
-- Insertion : service_role uniquement (Edge Function ai-chat).
