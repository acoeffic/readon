-- Recherche dans les livres déjà connus de LexDay, avant tout appel à Google
-- Books (quota : 1 000 requêtes par jour pour toute l'app).
--
-- Tous les mots cherchés doivent être dans le titre ou l'auteur, sans tenir
-- compte des accents, des majuscules ni de la ponctuation. Les saisies à la
-- main (source 'manual') et les livres sans identifiant Google sont exclus :
-- titres approximatifs, ou rattachement impossible à l'ajout.
--
-- SECURITY INVOKER : les règles de lecture de `books` s'appliquent.

CREATE OR REPLACE FUNCTION public.search_books_catalog(
  p_query text,
  p_limit integer DEFAULT 20
)
RETURNS SETOF public.books
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = public
AS $$
  WITH q AS (
    SELECT trim(regexp_replace(unaccent(lower(left(p_query, 200))), '[^a-z0-9]+', ' ', 'g')) AS t
  ),
  -- MATERIALIZED : sans lui, le texte est renormalisé pour chaque mot cherché
  -- (400 ms au lieu de 17 ms sur 2 700 livres).
  plain AS MATERIALIZED (
    SELECT b.id,
           unaccent(lower(b.title)) AS title,
           unaccent(lower(b.title || ' ' || coalesce(b.author, ''))) AS full_text
    FROM public.books b
    WHERE b.source IS DISTINCT FROM 'manual'
      AND b.google_id IS NOT NULL
      AND b.google_id !~ '^(none|cached|ol)-[0-9Xx-]{10,}$'
  ),
  hits AS MATERIALIZED (
    SELECT p.id,
           q.t,
           trim(regexp_replace(p.title, '[^a-z0-9]+', ' ', 'g')) AS nt
    FROM plain p
    CROSS JOIN q
    WHERE length(q.t) >= 2
      AND (
        SELECT bool_and(position(w IN p.full_text) > 0)
        FROM unnest(string_to_array(q.t, ' ')) AS w
      )
  )
  SELECT b.*
  FROM hits h
  JOIN public.books b ON b.id = h.id
  ORDER BY (h.nt = h.t) DESC,
           starts_with(h.nt, h.t) DESC,
           (b.cover_url IS NOT NULL AND coalesce(b.page_count, 0) > 0) DESC,
           b.id
  LIMIT least(greatest(coalesce(p_limit, 20), 1), 50);
$$;

REVOKE ALL ON FUNCTION public.search_books_catalog(text, integer) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.search_books_catalog(text, integer) TO anon, authenticated;
