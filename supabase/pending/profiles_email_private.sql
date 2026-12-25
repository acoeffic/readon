-- NE PAS APPLIQUER avant que la version de l'app qui contient ce fichier soit
-- adoptée. Les versions plus anciennes lisent encore profiles.email et
-- profiles.fcm_token : demandes d'amis, membres de club et enregistrement du
-- jeton push y échoueraient. Ce dossier n'est pas lu par `supabase db push`.
--
-- Ferme la lecture de l'e-mail et du jeton push des autres comptes.

-- 1. Colonnes.
REVOKE SELECT (email, fcm_token) ON public.profiles FROM authenticated;

-- 2. Vues exécutées avec les droits de l'appelant : même forme, sans e-mail.
CREATE OR REPLACE VIEW public.feed_view WITH (security_invoker = on) AS
SELECT a.id, a.author_id, a.type, a.payload, a.created_at,
       NULL::text AS author_email,
       up.display_name AS author_name, up.avatar_url AS author_avatar
FROM activities a
LEFT JOIN profiles up ON a.author_id = up.id
ORDER BY a.created_at DESC;

CREATE OR REPLACE VIEW public.comments_with_user WITH (security_invoker = on) AS
SELECT c.id, c.activity_id, c.author_id, c.parent_id, c.content, c.status,
       c.created_at, c.updated_at,
       p.display_name AS author_name, NULL::text AS author_email,
       p.avatar_url AS author_avatar
FROM comments c
JOIN profiles p ON p.id = c.author_id;

CREATE OR REPLACE VIEW public.friend_activity_view WITH (security_invoker = on) AS
SELECT a.id, a.type, a.payload, a.author_id, a.created_at,
       p.display_name AS author_name, NULL::text AS author_email,
       p.avatar_url AS author_avatar
FROM activities a
JOIN profiles p ON p.id = a.author_id
WHERE EXISTS (
  SELECT 1 FROM friends f
  WHERE f.status = 'accepted'
    AND ((f.requester_id = auth.uid() AND f.addressee_id = a.author_id)
      OR (f.addressee_id = auth.uid() AND f.requester_id = a.author_id))
);

-- 3. Fonctions qui renvoyaient l'e-mail d'autres comptes : champ conservé,
-- valeur vide. Pour les contacts, l'e-mail n'est renvoyé que si l'appelant
-- l'avait déjà fourni. Remplacement ciblé, vérifié : échoue si le corps a changé.
DO $migration$
DECLARE
  r record;
  v_def text;
  v_new text;
BEGIN
  FOR r IN SELECT * FROM (VALUES
    ('public.get_feed(uuid,integer,timestamptz)', 'p.email AS author_email', 'NULL::text AS author_email'),
    ('public.get_activity_comments(bigint)', 'p.email AS author_email', 'NULL::text AS author_email'),
    ('public.get_user_search_data(uuid)', '''email'', p.email,', '''email'', NULL,'),
    ('public.find_contacts_matches(text[])', '''email'', p.email,',
      '''email'', CASE WHEN p.email_hash = ANY(p_hashes) THEN p.email END,'),
    ('public.find_contacts_matches_v2(text[],text[])', '''email'', p.email,',
      '''email'', CASE WHEN p.email_hash = ANY(v_email_hashes) THEN p.email END,'),
    ('public.get_friends(uuid)', 'u2.email::VARCHAR(255)', 'NULL::VARCHAR(255)'),
    ('public.get_friends(uuid)', 'u1.email::VARCHAR(255)', 'NULL::VARCHAR(255)')
  ) AS t(sig, old_text, new_text)
  LOOP
    v_def := pg_get_functiondef(r.sig::regprocedure);
    v_new := replace(v_def, r.old_text, r.new_text);
    IF v_new = v_def THEN
      RAISE EXCEPTION 'remplacement introuvable dans % : %', r.sig, r.old_text;
    END IF;
    EXECUTE v_new;
  END LOOP;
END;
$migration$;
