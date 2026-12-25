-- « Où j'en étais ? » : rappel sans spoiler jusqu'à la page du lecteur.

-- Déroulé daté d'un livre, partagé entre lecteurs. Il contient la fin de
-- l'histoire : seule l'Edge Function story-recall (service role) y accède.
CREATE TABLE IF NOT EXISTS public.book_story_maps (
  book_id    bigint NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  lang       text   NOT NULL,
  status     text   NOT NULL CHECK (status IN ('ready', 'unknown')),
  map        jsonb,
  model      text,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (book_id, lang)
);
ALTER TABLE public.book_story_maps ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.book_story_maps FROM anon, authenticated;
GRANT ALL ON public.book_story_maps TO service_role;

-- Rappels obtenus. Une ligne par page : rouvrir le même rappel ne décompte
-- rien. Le lecteur lit ses lignes (rappels offerts restants), le serveur écrit.
CREATE TABLE IF NOT EXISTS public.story_recalls (
  user_id    uuid    NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  book_id    bigint  NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  page       integer NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, book_id, page)
);
ALTER TABLE public.story_recalls ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.story_recalls FROM anon, authenticated;
GRANT SELECT ON public.story_recalls TO authenticated;
GRANT ALL ON public.story_recalls TO service_role;

DROP POLICY IF EXISTS story_recalls_owner_select ON public.story_recalls;
CREATE POLICY story_recalls_owner_select ON public.story_recalls
  FOR SELECT TO authenticated USING (user_id = (SELECT auth.uid()));
