-- Clubs de lecture : lecture du moment, discussions par livre, invitations.
--
-- 1. reading_groups.current_book_id : la « lecture du moment », choisie par un
--    admin (la carte existait dans l'app, mais toujours vide).
-- 2. group_messages : une discussion par livre dans chaque club. Aucun accès
--    direct à la table, tout passe par des RPC SECURITY DEFINER.
--      - écrire : membres du club ;
--      - lire : membres, et tout compte connecté si le club est public (même
--        règle que les défis) ;
--      - un message peut porter une page : il est signalé comme spoiler à qui
--        n'a pas encore atteint cette page.
-- 3. Notifications : group_message, group_reply, group_invitation. Les
--    invitations de club ne prévenaient personne.
--
-- DÉPLOIEMENT : déployer d'abord l'Edge Function moderate-comment (elle
-- apprend la table group_messages). Sinon les messages restent « en attente »
-- et seul leur auteur les voit.

-- ---------------------------------------------------------------------------
-- Schéma
-- ---------------------------------------------------------------------------
ALTER TABLE public.reading_groups
  ADD COLUMN IF NOT EXISTS current_book_id bigint
    REFERENCES public.books(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS current_book_set_at timestamptz;

CREATE TABLE IF NOT EXISTS public.group_messages (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id   uuid NOT NULL REFERENCES public.reading_groups(id) ON DELETE CASCADE,
  book_id    bigint NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  author_id  uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  -- SET NULL : supprimer un message ne supprime pas les réponses des autres.
  parent_id  uuid REFERENCES public.group_messages(id) ON DELETE SET NULL,
  content    text NOT NULL
             CHECK (char_length(trim(content)) >= 1 AND char_length(content) <= 1000),
  page       integer CHECK (page IS NULL OR page BETWEEN 1 AND 20000),
  status     text NOT NULL DEFAULT 'pending'
             CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS group_messages_thread_idx
  ON public.group_messages (group_id, book_id, created_at DESC);
CREATE INDEX IF NOT EXISTS group_messages_author_idx
  ON public.group_messages (author_id, created_at DESC);

ALTER TABLE public.group_messages ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.group_messages FROM anon, authenticated;
GRANT ALL ON TABLE public.group_messages TO service_role;

ALTER TABLE public.notifications
  ADD COLUMN IF NOT EXISTS group_id uuid
    REFERENCES public.reading_groups(id) ON DELETE CASCADE,
  ADD COLUMN IF NOT EXISTS book_id bigint
    REFERENCES public.books(id) ON DELETE CASCADE;

ALTER TABLE public.content_reports
  DROP CONSTRAINT IF EXISTS content_reports_target_type_check;
ALTER TABLE public.content_reports
  ADD CONSTRAINT content_reports_target_type_check CHECK (target_type IN
    ('user', 'profile', 'comment', 'activity', 'reading_session', 'review',
     'group_message'));

-- ---------------------------------------------------------------------------
-- Aides internes (aucun GRANT : appelées seulement par les RPC)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._can_read_group(p_group_id uuid)
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $$
  SELECT auth.uid() IS NOT NULL AND EXISTS (
    SELECT 1 FROM reading_groups g
    WHERE g.id = p_group_id
      AND (g.is_private = false OR is_group_member(g.id, auth.uid()))
  );
$$;

-- Page atteinte par l'appelant dans un livre (NULL = pas commencé ou inconnu).
-- Regroupe les éditions du même titre et du même auteur : les membres d'un
-- club ont rarement tous la même fiche livre.
CREATE OR REPLACE FUNCTION public._my_book_progress(
  p_book_id bigint, OUT my_page integer, OUT is_finished boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $$
  WITH same AS (
    SELECT b2.id, b2.page_count
    FROM books b
    JOIN books b2 ON b2.id = b.id
      OR (lower(b2.title) = lower(b.title)
          AND lower(coalesce(b2.author, '')) = lower(coalesce(b.author, '')))
    WHERE b.id = p_book_id
  ), ub AS (
    SELECT u.status, u.current_page, u.kindle_percent, s.page_count
    FROM user_books u JOIN same s ON s.id = u.book_id
    WHERE u.user_id = auth.uid()
  )
  SELECT
    NULLIF(GREATEST(
      (SELECT max(rs.end_page) FROM reading_sessions rs
        WHERE rs.user_id = auth.uid()
          AND rs.book_id IN (SELECT id::text FROM same)),
      (SELECT max(current_page) FROM ub),
      (SELECT max(kindle_percent * page_count / 100) FROM ub)
    ), 0)::integer,
    EXISTS (SELECT 1 FROM ub WHERE status = 'finished');
$$;

REVOKE ALL ON FUNCTION public._can_read_group(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._my_book_progress(bigint) FROM PUBLIC, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Lecture du moment (admins du club). NULL = retirer.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.set_group_current_book(p_group_id uuid, p_book_id bigint)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL OR NOT is_group_admin(p_group_id, auth.uid()) THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  UPDATE reading_groups
  SET current_book_id = p_book_id,
      current_book_set_at = CASE WHEN p_book_id IS NULL THEN NULL ELSE now() END
  WHERE id = p_group_id;
END;
$$;

-- ---------------------------------------------------------------------------
-- Livres discutés dans un club, lecture du moment en tête
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_group_discussions(p_group_id uuid)
RETURNS TABLE(
  book_id bigint, title text, author text, cover_url text, page_count integer,
  is_current boolean, message_count bigint, last_message_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  IF NOT _can_read_group(p_group_id) THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  WITH cur AS (
    SELECT g.current_book_id AS id FROM reading_groups g WHERE g.id = p_group_id
  ), msgs AS (
    SELECT m.book_id AS id, count(*) AS n, max(m.created_at) AS last_at
    FROM group_messages m
    WHERE m.group_id = p_group_id
      AND (m.status = 'approved' OR (m.status = 'pending' AND m.author_id = auth.uid()))
      AND NOT is_blocked(m.author_id)
    GROUP BY m.book_id
  )
  SELECT b.id, b.title, b.author, b.cover_url, b.page_count,
         b.id IS NOT DISTINCT FROM (SELECT cur.id FROM cur),
         COALESCE(msgs.n, 0), msgs.last_at
  FROM books b
  LEFT JOIN msgs ON msgs.id = b.id
  WHERE msgs.id IS NOT NULL OR b.id = (SELECT cur.id FROM cur)
  ORDER BY 6 DESC, msgs.last_at DESC NULLS LAST;
END;
$$;

-- ---------------------------------------------------------------------------
-- Messages d'une discussion : les p_limit plus récents, du plus récent au
-- plus ancien. p_before : pagination vers le passé.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_group_messages(
  p_group_id uuid, p_book_id bigint,
  p_limit integer DEFAULT 50, p_before timestamptz DEFAULT NULL)
RETURNS TABLE(
  id uuid, author_id uuid, author_name text, author_avatar text,
  parent_id uuid, content text, page integer, status text,
  is_spoiler boolean, created_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public
AS $$
DECLARE
  v_page integer;
  v_done boolean;
BEGIN
  IF NOT _can_read_group(p_group_id) THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  SELECT pr.my_page, pr.is_finished INTO v_page, v_done
  FROM _my_book_progress(p_book_id) pr;

  RETURN QUERY
  SELECT m.id, m.author_id, p.display_name::text, p.avatar_url::text,
         m.parent_id, m.content, m.page, m.status,
         (m.page IS NOT NULL AND m.author_id <> auth.uid()
           AND NOT COALESCE(v_done, false) AND COALESCE(v_page, 0) < m.page),
         m.created_at
  FROM group_messages m
  LEFT JOIN profiles p ON p.id = m.author_id
  WHERE m.group_id = p_group_id
    AND m.book_id = p_book_id
    AND (m.status = 'approved' OR m.author_id = auth.uid())
    AND NOT is_blocked(m.author_id)
    AND (p_before IS NULL OR m.created_at < p_before)
  ORDER BY m.created_at DESC
  LIMIT LEAST(GREATEST(p_limit, 1), 100);
END;
$$;

-- Ma page dans le livre, proposée quand je signale un spoiler.
CREATE OR REPLACE FUNCTION public.get_my_book_page(p_book_id bigint)
RETURNS integer
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $$ SELECT my_page FROM _my_book_progress(p_book_id); $$;

CREATE OR REPLACE FUNCTION public.post_group_message(
  p_group_id uuid, p_book_id bigint, p_content text,
  p_page integer DEFAULT NULL, p_parent_id uuid DEFAULT NULL)
RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
  v_id uuid;
BEGIN
  IF v_me IS NULL OR NOT is_group_member(p_group_id, v_me) THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  IF p_parent_id IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM group_messages m
    WHERE m.id = p_parent_id AND m.group_id = p_group_id
      AND m.book_id = p_book_id AND m.status = 'approved'
      AND NOT is_blocked(m.author_id)
  ) THEN
    RAISE EXCEPTION 'unknown_parent';
  END IF;
  IF (SELECT count(*) FROM group_messages m
      WHERE m.author_id = v_me AND m.created_at > now() - interval '1 minute') >= 10 THEN
    RAISE EXCEPTION 'rate_limited';
  END IF;

  INSERT INTO group_messages (group_id, book_id, author_id, parent_id, content, page)
  VALUES (p_group_id, p_book_id, v_me, p_parent_id, trim(p_content), p_page)
  RETURNING group_messages.id INTO v_id;
  RETURN v_id;
END;
$$;

-- L'auteur, ou un admin du club.
CREATE OR REPLACE FUNCTION public.delete_group_message(p_message_id uuid)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  DELETE FROM group_messages m
  WHERE m.id = p_message_id
    AND auth.uid() IS NOT NULL
    AND (m.author_id = auth.uid() OR is_group_admin(m.group_id, auth.uid()));
  IF NOT FOUND THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
END;
$$;

-- ---------------------------------------------------------------------------
-- Modération : même Edge Function que les commentaires
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.trigger_moderate_group_message()
RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public, vault
AS $$
DECLARE
  v_key text;
BEGIN
  SELECT decrypted_secret INTO v_key
  FROM vault.decrypted_secrets WHERE name = 'service_role_key';
  IF v_key IS NULL THEN
    RAISE WARNING 'trigger_moderate_group_message: vault secret "service_role_key" missing';
    RETURN NEW;
  END IF;
  PERFORM net.http_post(
    url := 'https://nzbhmshkcwudzydeahrq.supabase.co/functions/v1/moderate-comment',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || v_key),
    body := jsonb_build_object(
      'comment_id', NEW.id, 'content', NEW.content, 'target', 'group_message'));
  RETURN NEW;
EXCEPTION
  WHEN OTHERS THEN
    RAISE WARNING 'trigger_moderate_group_message failed for %: %', NEW.id, SQLERRM;
    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_moderate_group_message
  AFTER INSERT ON public.group_messages
  FOR EACH ROW WHEN (NEW.status = 'pending')
  EXECUTE FUNCTION public.trigger_moderate_group_message();

-- ---------------------------------------------------------------------------
-- Notifications, une fois le message approuvé. Au plus une notification non
-- lue par discussion et par membre : un échange animé ne fait pas dix push.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.notify_group_message()
RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $$
DECLARE
  v_parent uuid;
BEGIN
  SELECT m.author_id INTO v_parent FROM group_messages m WHERE m.id = NEW.parent_id;

  INSERT INTO notifications (user_id, from_user_id, type, group_id, book_id, is_read, created_at)
  SELECT gm.user_id, NEW.author_id,
         CASE WHEN gm.user_id = v_parent THEN 'group_reply' ELSE 'group_message' END,
         NEW.group_id, NEW.book_id, false, now()
  FROM group_members gm
  WHERE gm.group_id = NEW.group_id
    AND gm.user_id <> NEW.author_id
    AND NOT EXISTS (
      SELECT 1 FROM user_blocks ub
      WHERE (ub.blocker_id = gm.user_id AND ub.blocked_id = NEW.author_id)
         OR (ub.blocker_id = NEW.author_id AND ub.blocked_id = gm.user_id))
    AND (gm.user_id IS NOT DISTINCT FROM v_parent OR NOT EXISTS (
      SELECT 1 FROM notifications n
      WHERE n.user_id = gm.user_id AND n.is_read = false
        AND n.type IN ('group_message', 'group_reply')
        AND n.group_id = NEW.group_id AND n.book_id = NEW.book_id));
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_notify_group_message
  AFTER UPDATE OF status ON public.group_messages
  FOR EACH ROW WHEN (OLD.status = 'pending' AND NEW.status = 'approved')
  EXECUTE FUNCTION public.notify_group_message();

CREATE OR REPLACE FUNCTION public.notify_group_invitation()
RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM user_blocks ub
    WHERE (ub.blocker_id = NEW.invitee_id AND ub.blocked_id = NEW.inviter_id)
       OR (ub.blocker_id = NEW.inviter_id AND ub.blocked_id = NEW.invitee_id)
  ) THEN
    INSERT INTO notifications (user_id, from_user_id, type, group_id, is_read, created_at)
    VALUES (NEW.invitee_id, NEW.inviter_id, 'group_invitation', NEW.group_id, false, now());
  END IF;
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_notify_group_invitation
  AFTER INSERT ON public.group_invitations
  FOR EACH ROW WHEN (NEW.status = 'pending')
  EXECUTE FUNCTION public.notify_group_invitation();

-- Invitations en attente : sans celles d'un club déjà rejoint autrement, ni
-- celles d'un compte bloqué. Même signature, GRANT conservés.
CREATE OR REPLACE FUNCTION public.get_group_invitations(p_user_id uuid)
RETURNS TABLE(id uuid, group_id uuid, group_name text, inviter_id uuid, inviter_name text, status text, created_at timestamptz)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public
AS $function$
BEGIN
  -- garde: appelant
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  SELECT gi.id, gi.group_id, rg.name AS group_name, gi.inviter_id,
         p.display_name AS inviter_name, gi.status, gi.created_at
  FROM group_invitations gi
  INNER JOIN reading_groups rg ON gi.group_id = rg.id
  LEFT JOIN profiles p ON gi.inviter_id = p.id
  WHERE gi.invitee_id = p_user_id
    AND gi.status = 'pending'
    AND NOT is_group_member(gi.group_id, p_user_id)
    AND NOT is_blocked(gi.inviter_id)
  ORDER BY gi.created_at DESC;
END;
$function$;

-- ---------------------------------------------------------------------------
-- Liste des notifications
--
-- Les versions déjà installées affichent tout type inconnu comme « a aimé ta
-- lecture ». get_user_notifications leur cache donc les types de club ; la
-- nouvelle version de l'app appelle get_user_notifications_v2.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_user_notifications(
  p_user_id uuid,
  p_limit integer DEFAULT 20,
  p_offset integer DEFAULT 0
)
RETURNS TABLE(
  id uuid, type text, activity_id bigint, from_user_id uuid,
  from_user_name text, from_user_avatar text, activity_payload jsonb,
  comment_content text, is_read boolean, created_at timestamptz
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
BEGIN
  -- garde: appelant
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  SELECT
    n.id,
    n.type,
    n.activity_id,
    n.from_user_id,
    COALESCE(p.display_name, 'Un utilisateur')::TEXT AS from_user_name,
    p.avatar_url::TEXT AS from_user_avatar,
    CASE
      WHEN n.type IN ('like', 'comment', 'comment_reply') AND a.id IS NOT NULL THEN
        jsonb_build_object(
          'book_title',      COALESCE(a.payload->>'book_title', b.title),
          'book_id',         COALESCE((a.payload->>'book_id')::TEXT, b.id::TEXT),
          'book_author',     COALESCE(a.payload->>'book_author', b.author),
          'book_cover_url',  COALESCE(a.payload->>'book_cover_url', b.cover_url),
          'session_id',      a.payload->>'session_id',
          'start_page',      ROUND((a.payload->>'start_page')::NUMERIC)::INT,
          'end_page',        ROUND((a.payload->>'end_page')::NUMERIC)::INT,
          'duration_minutes',ROUND((a.payload->>'duration_minutes')::NUMERIC)::INT,
          'author_id',       a.author_id,
          'badge_id',        a.payload->>'badge_id',
          'badge_name',      a.payload->>'badge_name',
          'badge_icon',      a.payload->>'badge_icon',
          'badge_color',     a.payload->>'badge_color',
          'badge_category',  a.payload->>'badge_category'
        )
      WHEN n.type = 'group_join_request' THEN
        (
          SELECT jsonb_build_object(
            'group_id', gjr.group_id,
            'group_name', rg.name,
            'request_id', gjr.id,
            'request_status', gjr.status
          )
          FROM group_join_requests gjr
          JOIN reading_groups rg ON rg.id = gjr.group_id
          WHERE gjr.user_id = n.from_user_id
          AND EXISTS (
            SELECT 1 FROM group_members gm
            WHERE gm.group_id = gjr.group_id AND gm.user_id = n.user_id AND gm.role = 'admin'
          )
          AND gjr.status = 'pending'
          ORDER BY gjr.created_at DESC
          LIMIT 1
        )
      ELSE NULL
    END AS activity_payload,
    c.content AS comment_content,
    n.is_read,
    n.created_at
  FROM notifications n
  LEFT JOIN profiles p ON p.id = n.from_user_id
  LEFT JOIN activities a ON a.id = n.activity_id AND n.type IN ('like', 'comment', 'comment_reply')
  LEFT JOIN books b ON b.id = (a.payload->>'book_id')::BIGINT
    AND n.type IN ('like', 'comment', 'comment_reply')
    AND a.id IS NOT NULL
  LEFT JOIN LATERAL (
    SELECT c2.content
    FROM comments c2
    WHERE c2.activity_id = n.activity_id
      AND c2.author_id = n.from_user_id
      AND c2.created_at <= n.created_at
    ORDER BY c2.created_at DESC
    LIMIT 1
  ) c ON n.type IN ('comment', 'comment_reply')
  WHERE n.user_id = p_user_id
    AND n.type NOT IN ('group_message', 'group_reply', 'group_invitation')
  ORDER BY n.created_at DESC
  LIMIT p_limit
  OFFSET p_offset;
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_user_notifications_v2(
  p_limit integer DEFAULT 20, p_offset integer DEFAULT 0)
RETURNS TABLE(id uuid, type text, activity_id bigint, from_user_id uuid, from_user_name text, from_user_avatar text, activity_payload jsonb, comment_content text, is_read boolean, created_at timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  SELECT u.* FROM (
    SELECT * FROM get_user_notifications(auth.uid(), p_limit + p_offset, 0)
    UNION ALL
    SELECT n.id, n.type, n.activity_id, n.from_user_id,
           COALESCE(p.display_name, 'Un utilisateur')::text,
           p.avatar_url::text,
           jsonb_build_object(
             'group_id', n.group_id,
             'group_name', g.name,
             'book_id', n.book_id,
             'book_title', b.title,
             'book_author', b.author,
             'book_cover_url', b.cover_url,
             'invitation_id', gi.id),
           NULL::text, n.is_read, n.created_at
    FROM notifications n
    JOIN reading_groups g ON g.id = n.group_id
    LEFT JOIN profiles p ON p.id = n.from_user_id
    LEFT JOIN books b ON b.id = n.book_id
    LEFT JOIN LATERAL (
      SELECT i.id FROM group_invitations i
      WHERE n.type = 'group_invitation' AND i.group_id = n.group_id
        AND i.invitee_id = n.user_id AND i.status = 'pending'
      ORDER BY i.created_at DESC LIMIT 1
    ) gi ON true
    WHERE n.user_id = auth.uid()
      AND n.type IN ('group_message', 'group_reply', 'group_invitation')
  ) u
  ORDER BY u.created_at DESC
  LIMIT p_limit OFFSET p_offset;
END;
$$;

-- ---------------------------------------------------------------------------
-- Push. Aucun extrait du message : il pourrait contenir un spoiler.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._club_push_text(
  p_kind text, p_locale text, p_who text, p_club text, p_book text)
RETURNS TABLE(title text, body text)
LANGUAGE plpgsql IMMUTABLE SET search_path = public
AS $$
DECLARE
  v_entry jsonb := $j$
  {
   "group_message": {
    "fr": "{who} parle de « {book} »",
    "en": "{who} is talking about “{book}”",
    "es": "{who} habla de «{book}»",
    "de": "{who} spricht über „{book}“",
    "it": "{who} parla di «{book}»",
    "pt": "{who} está falando de “{book}”"},
   "group_reply": {
    "fr": "{who} t'a répondu à propos de « {book} »",
    "en": "{who} replied to you about “{book}”",
    "es": "{who} te respondió sobre «{book}»",
    "de": "{who} hat dir zu „{book}“ geantwortet",
    "it": "{who} ti ha risposto su «{book}»",
    "pt": "{who} respondeu a você sobre “{book}”"},
   "group_invitation": {
    "fr": "{who} t'invite dans son club de lecture",
    "en": "{who} invited you to their reading club",
    "es": "{who} te invita a su club de lectura",
    "de": "{who} lädt dich in einen Leseclub ein",
    "it": "{who} ti invita nel suo club di lettura",
    "pt": "{who} convidou você para um clube de leitura"}
  }
  $j$::jsonb -> p_kind;
BEGIN
  RETURN QUERY SELECT p_club,
    replace(replace(v_entry ->> public._push_lang(p_locale),
      '{who}', coalesce(p_who, '')), '{book}', coalesce(p_book, ''));
END;
$$;
REVOKE ALL ON FUNCTION public._club_push_text(text, text, text, text, text) FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public.send_push_on_notification()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'vault'
AS $function$
DECLARE
  v_supabase_url      CONSTANT text := 'https://nzbhmshkcwudzydeahrq.supabase.co';
  v_service_role_key  text;
  v_fcm_token         text;
  v_enabled           boolean;
  v_locale            text;
  v_from_name         text;
  v_title             text;
  v_body              text;
  v_data              jsonb;
  v_kind              text := NEW.type;
BEGIN
  CASE NEW.type
    WHEN 'comment', 'comment_reply', 'like' THEN
      v_data := jsonb_build_object(
        'type', NEW.type,
        'activityId', COALESCE(NEW.activity_id::text, '')
      );
    WHEN 'friend_request' THEN
      v_data := jsonb_build_object(
        'type', 'friend_request',
        'fromUserId', NEW.from_user_id::text
      );
    WHEN 'group_message', 'group_reply', 'group_invitation' THEN
      v_data := jsonb_build_object(
        'type', NEW.type,
        'groupId', COALESCE(NEW.group_id::text, ''),
        'bookId', COALESCE(NEW.book_id::text, '')
      );
    ELSE
      RETURN NEW;
  END CASE;

  SELECT fcm_token, notifications_enabled, locale INTO v_fcm_token, v_enabled, v_locale
  FROM profiles WHERE id = NEW.user_id;

  IF v_fcm_token IS NULL OR v_fcm_token = '' OR v_enabled IS FALSE THEN
    RETURN NEW;
  END IF;

  SELECT decrypted_secret INTO v_service_role_key
  FROM vault.decrypted_secrets
  WHERE name = 'service_role_key';

  IF v_service_role_key IS NULL THEN
    RAISE WARNING 'send_push_on_notification: vault secret "service_role_key" missing';
    RETURN NEW;
  END IF;

  SELECT COALESCE(NULLIF(trim(display_name), ''),
                  (SELECT t.title FROM public._push_text('anon', v_locale) t))
    INTO v_from_name
  FROM profiles WHERE id = NEW.from_user_id;

  -- Une réaction à un badge n'est pas « a aimé ta session ».
  IF NEW.type = 'like' AND EXISTS (
    SELECT 1 FROM activities a
    WHERE a.id = NEW.activity_id AND a.type = 'badge_unlocked'
  ) THEN
    v_kind := 'badge_like';
  END IF;

  IF NEW.type IN ('group_message', 'group_reply', 'group_invitation') THEN
    SELECT t.title, t.body INTO v_title, v_body
    FROM public._club_push_text(
      NEW.type, v_locale, v_from_name,
      (SELECT rg.name FROM reading_groups rg WHERE rg.id = NEW.group_id),
      (SELECT bk.title FROM books bk WHERE bk.id = NEW.book_id)
    ) t;
  ELSE
    SELECT t.title, t.body INTO v_title, v_body
    FROM public._push_text(v_kind, v_locale, v_from_name) t;
  END IF;

  PERFORM net.http_post(
    url := v_supabase_url || '/functions/v1/send-push-notification',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || v_service_role_key
    ),
    body := jsonb_build_object(
      'token', v_fcm_token,
      'title', v_title,
      'body', v_body,
      'data', v_data
    )
  );

  RETURN NEW;
EXCEPTION
  WHEN OTHERS THEN
    RAISE WARNING 'Push notification failed: %', SQLERRM;
    RETURN NEW;
END;
$function$;

-- ---------------------------------------------------------------------------
-- Droits
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION
  public.set_group_current_book(uuid, bigint),
  public.get_group_discussions(uuid),
  public.get_group_messages(uuid, bigint, integer, timestamptz),
  public.get_my_book_page(bigint),
  public.post_group_message(uuid, bigint, text, integer, uuid),
  public.delete_group_message(uuid),
  public.get_user_notifications_v2(integer, integer)
FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION
  public.set_group_current_book(uuid, bigint),
  public.get_group_discussions(uuid),
  public.get_group_messages(uuid, bigint, integer, timestamptz),
  public.get_my_book_page(bigint),
  public.post_group_message(uuid, bigint, text, integer, uuid),
  public.delete_group_message(uuid),
  public.get_user_notifications_v2(integer, integer)
TO authenticated;
