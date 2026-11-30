-- Séries et tomes : regrouper des livres en série (ordre, « prochain tome »).
--
-- Entité PERSONNELLE : une série appartient à un lecteur (ses tomes, son
-- ordre). Indépendant des listes perso (user_custom_lists) : un livre peut
-- être dans une série ET dans plusieurs listes.
--
-- Un livre ne peut appartenir qu'à UNE série par lecteur
-- (UNIQUE user_id, book_id) ; user_id est dénormalisé sur series_books pour
-- porter cette contrainte et simplifier la RLS.
--
-- Écritures directes autorisées au propriétaire (policies strictes
-- auth.uid() = user_id), pas d'accès anon (règles RLS hardening 22/07).

CREATE TABLE IF NOT EXISTS public.series (
  id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id       uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name          text NOT NULL CHECK (char_length(btrim(name)) BETWEEN 1 AND 120),
  author        text CHECK (author IS NULL OR char_length(author) <= 200),
  -- Nombre total de tomes si le lecteur le connaît (permet d'afficher les
  -- tomes manquants au-delà du dernier possédé).
  total_volumes int CHECK (total_volumes IS NULL OR total_volumes BETWEEN 1 AND 500),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS series_user_idx ON public.series (user_id);

CREATE TABLE IF NOT EXISTS public.series_books (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  series_id  bigint NOT NULL REFERENCES public.series(id) ON DELETE CASCADE,
  user_id    uuid   NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  book_id    bigint NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  -- Numéro de tome. numeric pour les hors-séries / « tome 2.5 ».
  volume     numeric(6,1) NOT NULL CHECK (volume >= 0 AND volume <= 9999),
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (series_id, book_id),
  UNIQUE (user_id, book_id)
);

CREATE INDEX IF NOT EXISTS series_books_series_idx ON public.series_books (series_id);

ALTER TABLE public.series ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.series_books ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.series, public.series_books FROM anon, authenticated;
GRANT SELECT, INSERT, DELETE ON TABLE public.series, public.series_books TO authenticated;
GRANT UPDATE (name, author, total_volumes, updated_at) ON TABLE public.series TO authenticated;
GRANT UPDATE (volume) ON TABLE public.series_books TO authenticated;

DROP POLICY IF EXISTS series_owner_select ON public.series;
CREATE POLICY series_owner_select ON public.series
  FOR SELECT TO authenticated USING (auth.uid() = user_id);
DROP POLICY IF EXISTS series_owner_insert ON public.series;
CREATE POLICY series_owner_insert ON public.series
  FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS series_owner_update ON public.series;
CREATE POLICY series_owner_update ON public.series
  FOR UPDATE TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS series_owner_delete ON public.series;
CREATE POLICY series_owner_delete ON public.series
  FOR DELETE TO authenticated USING (auth.uid() = user_id);

DROP POLICY IF EXISTS series_books_owner_select ON public.series_books;
CREATE POLICY series_books_owner_select ON public.series_books
  FOR SELECT TO authenticated USING (auth.uid() = user_id);
-- On n'insère un tome que dans SA série.
DROP POLICY IF EXISTS series_books_owner_insert ON public.series_books;
CREATE POLICY series_books_owner_insert ON public.series_books
  FOR INSERT TO authenticated
  WITH CHECK (
    auth.uid() = user_id
    AND EXISTS (SELECT 1 FROM public.series s WHERE s.id = series_id AND s.user_id = auth.uid())
  );
DROP POLICY IF EXISTS series_books_owner_update ON public.series_books;
CREATE POLICY series_books_owner_update ON public.series_books
  FOR UPDATE TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS series_books_owner_delete ON public.series_books;
CREATE POLICY series_books_owner_delete ON public.series_books
  FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- updated_at automatique sur series (set_timestamp() existe déjà).
DROP TRIGGER IF EXISTS set_timestamp_series ON public.series;
CREATE TRIGGER set_timestamp_series BEFORE UPDATE ON public.series
  FOR EACH ROW EXECUTE FUNCTION set_timestamp();
