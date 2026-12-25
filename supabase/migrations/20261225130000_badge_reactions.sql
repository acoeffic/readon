-- Réactions sur les badges du feed.
--
-- La table activity_reactions accepte déjà n'importe quelle activité, badges
-- compris : rien à créer. Il manquait :
--   1. l'identifiant de l'activité dans get_feed_bundle.badge_unlocks (badges
--      de la communauté), sans quoi l'app n'a rien à quoi rattacher la réaction ;
--   2. le badge dans le payload des notifications, pour afficher « a réagi à
--      ton badge » et ouvrir la vignette ;
--   3. un texte de push dédié (sinon : « a aimé ta session »).
--
-- Corps repris à l'identique de la prod (vérifié par md5 le 25/12/2026), plus
-- ces ajouts. Mêmes signatures : les GRANT existants sont conservés.

CREATE OR REPLACE FUNCTION public.get_feed_bundle(
  p_feed_limit integer DEFAULT 20,
  p_feed_cursor timestamptz DEFAULT NULL,
  p_trending_limit integer DEFAULT 5,
  p_sessions_limit integer DEFAULT 10,
  p_readers_limit integer DEFAULT 10,
  p_badges_limit integer DEFAULT 8,
  p_prizes_limit integer DEFAULT 10,
  p_curated_ids integer[] DEFAULT '{}'::integer[]
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_uid          UUID := auth.uid();
  v_friend_count INT;
  v_result       JSONB;
BEGIN
  SELECT COUNT(*) INTO v_friend_count
  FROM friends
  WHERE (requester_id = v_uid OR addressee_id = v_uid)
    AND status = 'accepted';

  SELECT jsonb_build_object(
    'friend_count', v_friend_count,

    'feed', COALESCE((
      SELECT jsonb_agg(row_to_json(fi.*) ORDER BY fi.created_at DESC)
      FROM (
        SELECT fi2.id, fi2.activity_id, fi2.type, fi2.payload,
               fi2.author_id, fi2.author_name, fi2.author_avatar,
               fi2.created_at
        FROM feed_items fi2
        WHERE fi2.owner_id = v_uid
          AND (p_feed_cursor IS NULL OR fi2.created_at < p_feed_cursor::timestamptz)
          AND NOT EXISTS (
            SELECT 1 FROM user_blocks ub
            WHERE (ub.blocker_id = v_uid AND ub.blocked_id = fi2.author_id)
               OR (ub.blocker_id = fi2.author_id AND ub.blocked_id = v_uid)
          )
        ORDER BY fi2.created_at DESC
        LIMIT p_feed_limit
      ) fi
    ), '[]'::jsonb),

    'trending_books', COALESCE((
      SELECT jsonb_agg(row_to_json(tb.*))
      FROM (
        SELECT mv.book_id, mv.book_title, mv.book_author,
               mv.book_cover,
               mv.session_count, mv.reader_count
        FROM mv_trending_books mv
        ORDER BY mv.session_count DESC
        LIMIT p_trending_limit
      ) tb
    ), '[]'::jsonb),

    'community_sessions', COALESCE((
      SELECT jsonb_agg(row_to_json(cs.*))
      FROM (
        SELECT mv.session_id, mv.start_page, mv.end_page,
               mv.start_time, mv.end_time, mv.session_created_at,
               mv.display_name, mv.avatar_url, mv.user_id,
               mv.book_title, mv.book_author, mv.book_cover
        FROM mv_community_sessions mv
        WHERE mv.user_id != v_uid
          AND NOT EXISTS (
            SELECT 1 FROM user_blocks ub
            WHERE (ub.blocker_id = v_uid AND ub.blocked_id = mv.user_id)
               OR (ub.blocker_id = mv.user_id AND ub.blocked_id = v_uid)
          )
        ORDER BY mv.session_created_at DESC
        LIMIT p_sessions_limit
      ) cs
    ), '[]'::jsonb),

    'active_readers', COALESCE((
      SELECT jsonb_agg(row_to_json(ar.*))
      FROM (
        SELECT rs.id AS session_id, p.id AS user_id,
               p.display_name, p.avatar_url,
               rs.book_id, b.title AS book_title,
               b.author AS book_author, b.cover_url AS book_cover,
               rs.start_time, rs.start_page
        FROM reading_sessions rs
        JOIN profiles p ON p.id = rs.user_id
        JOIN books b ON b.id::text = rs.book_id
        WHERE rs.end_time IS NULL
          AND COALESCE(p.is_profile_private, FALSE) = FALSE
          AND rs.user_id != v_uid
          AND NOT EXISTS (
            SELECT 1 FROM user_blocks ub
            WHERE (ub.blocker_id = v_uid AND ub.blocked_id = rs.user_id)
               OR (ub.blocker_id = rs.user_id AND ub.blocked_id = v_uid)
          )
        ORDER BY rs.start_time DESC
        LIMIT p_readers_limit
      ) ar
    ), '[]'::jsonb),

    'badge_unlocks', COALESCE((
      SELECT jsonb_agg(row_to_json(bu.*))
      FROM (
        SELECT p.id AS user_id, p.display_name, p.avatar_url,
               b.id AS badge_id, b.name AS badge_name,
               b.icon AS badge_icon, b.color AS badge_color,
               b.category AS badge_category,
               ub.unlocked_at AS unlocked_at,
               (SELECT MAX(a.id) FROM activities a
                WHERE a.author_id = ub.user_id
                  AND a.type = 'badge_unlocked'
                  AND a.payload->>'badge_id' = ub.badge_id) AS activity_id
        FROM user_badges ub
        JOIN badges b ON b.id = ub.badge_id
        JOIN profiles p ON p.id = ub.user_id
        WHERE COALESCE(p.is_profile_private, FALSE) = FALSE
          AND ub.user_id != v_uid
          AND ub.unlocked_at > NOW() - INTERVAL '7 days'
          AND COALESCE(b.is_secret, FALSE) = FALSE
          AND NOT EXISTS (
            SELECT 1 FROM user_blocks blk
            WHERE (blk.blocker_id = v_uid AND blk.blocked_id = ub.user_id)
               OR (blk.blocker_id = ub.user_id AND blk.blocked_id = v_uid)
          )
        ORDER BY ub.unlocked_at DESC
        LIMIT p_badges_limit
      ) bu
    ), '[]'::jsonb),

    'prize_lists', COALESCE((
      SELECT jsonb_agg(row_to_json(pl.*))
      FROM (
        SELECT *
        FROM prize_lists
        WHERE is_active = TRUE
          AND list_type = 'prize_year'
        ORDER BY year DESC
        LIMIT p_prizes_limit
      ) pl
    ), '[]'::jsonb),

    'saved_curated_ids', COALESCE((
      SELECT jsonb_agg(list_id)
      FROM user_saved_curated_lists
      WHERE user_id = v_uid
    ), '[]'::jsonb),

    'curated_reader_counts', COALESCE((
      SELECT jsonb_object_agg(list_id::text, cnt)
      FROM (
        SELECT list_id, COUNT(*) AS cnt
        FROM user_saved_curated_lists
        WHERE list_id = ANY(p_curated_ids)
        GROUP BY list_id
      ) rc
    ), '{}'::jsonb)

  ) INTO v_result;

  RETURN v_result;
END;
$function$;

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
  ORDER BY n.created_at DESC
  LIMIT p_limit
  OFFSET p_offset;
END;
$function$;

CREATE OR REPLACE FUNCTION public._push_text(
  p_kind text,
  p_locale text,
  p_who text DEFAULT NULL,
  p_minutes integer DEFAULT NULL,
  p_days integer DEFAULT NULL
)
RETURNS TABLE(title text, body text)
LANGUAGE plpgsql
IMMUTABLE
AS $function$
DECLARE
  v_lang text := public._push_lang(p_locale);
  v_dict constant jsonb := $j$
  {
   "comment": {
    "fr": ["Nouveau commentaire", "{who} a commenté ta session"],
    "en": ["New comment", "{who} commented on your session"],
    "es": ["Nuevo comentario", "{who} comentó tu sesión"],
    "de": ["Neuer Kommentar", "{who} hat deine Session kommentiert"],
    "it": ["Nuovo commento", "{who} ha commentato la tua sessione"],
    "pt": ["Novo comentário", "{who} comentou sua sessão"]},
   "comment_reply": {
    "fr": ["Nouvelle réponse", "{who} a répondu à ton commentaire"],
    "en": ["New reply", "{who} replied to your comment"],
    "es": ["Nueva respuesta", "{who} respondió a tu comentario"],
    "de": ["Neue Antwort", "{who} hat auf deinen Kommentar geantwortet"],
    "it": ["Nuova risposta", "{who} ha risposto al tuo commento"],
    "pt": ["Nova resposta", "{who} respondeu ao seu comentário"]},
   "like": {
    "fr": ["Session appréciée", "{who} a aimé ta session"],
    "en": ["Session liked", "{who} liked your session"],
    "es": ["Sesión con me gusta", "A {who} le gustó tu sesión"],
    "de": ["Session gefällt", "{who} gefällt deine Session"],
    "it": ["Sessione apprezzata", "{who} ha messo mi piace alla tua sessione"],
    "pt": ["Sessão curtida", "{who} curtiu sua sessão"]},
   "badge_like": {
    "fr": ["Badge apprécié", "{who} a réagi à ton badge"],
    "en": ["Badge reaction", "{who} reacted to your badge"],
    "es": ["Reacción a tu insignia", "{who} reaccionó a tu insignia"],
    "de": ["Reaktion auf dein Badge", "{who} hat auf dein Badge reagiert"],
    "it": ["Reazione al tuo badge", "{who} ha reagito al tuo badge"],
    "pt": ["Reação ao seu badge", "{who} reagiu ao seu badge"]},
   "friend_request": {
    "fr": ["Nouvelle demande d'ami", "{who} veut être ton ami"],
    "en": ["New friend request", "{who} wants to be your friend"],
    "es": ["Nueva solicitud de amistad", "{who} quiere ser tu amigo"],
    "de": ["Neue Freundschaftsanfrage", "{who} möchte mit dir befreundet sein"],
    "it": ["Nuova richiesta di amicizia", "{who} vuole essere tuo amico"],
    "pt": ["Novo pedido de amizade", "{who} quer ser seu amigo"]},
   "challenge_invite": {
    "fr": ["Un défi pour toi", "{who} te défie : {minutes} min de lecture par jour pendant {days} jours"],
    "en": ["A challenge for you", "{who} challenges you: {minutes} min of reading a day for {days} days"],
    "es": ["Un desafío para ti", "{who} te reta: {minutes} min de lectura al día durante {days} días"],
    "de": ["Eine Challenge für dich", "{who} fordert dich heraus: {minutes} Min. Lesen pro Tag an {days} Tagen"],
    "it": ["Una sfida per te", "{who} ti sfida: {minutes} min di lettura al giorno per {days} giorni"],
    "pt": ["Um desafio para você", "{who} desafia você: {minutes} min de leitura por dia durante {days} dias"]},
   "challenge_accepted": {
    "fr": ["Défi accepté", "{who} relève ton défi de lecture !"],
    "en": ["Challenge accepted", "{who} accepted your reading challenge!"],
    "es": ["Desafío aceptado", "¡{who} aceptó tu desafío de lectura!"],
    "de": ["Challenge angenommen", "{who} hat deine Lese-Challenge angenommen!"],
    "it": ["Sfida accettata", "{who} ha accettato la tua sfida di lettura!"],
    "pt": ["Desafio aceito", "{who} aceitou seu desafio de leitura!"]},
   "anon": {
    "fr": ["Quelqu'un", ""], "en": ["Someone", ""], "es": ["Alguien", ""],
    "de": ["Jemand", ""], "it": ["Qualcuno", ""], "pt": ["Alguém", ""]},
   "anon_friend": {
    "fr": ["Un ami", ""], "en": ["A friend", ""], "es": ["Un amigo", ""],
    "de": ["Ein Freund", ""], "it": ["Un amico", ""], "pt": ["Um amigo", ""]}
  }
  $j$::jsonb;
  v_entry jsonb := v_dict -> p_kind -> v_lang;
  v_title text;
  v_body  text;
BEGIN
  IF v_entry IS NULL THEN
    RETURN;
  END IF;
  v_title := v_entry ->> 0;
  v_body  := replace(replace(replace(v_entry ->> 1,
               '{who}', coalesce(p_who, '')),
               '{minutes}', coalesce(p_minutes::text, '')),
               '{days}', coalesce(p_days::text, ''));
  RETURN QUERY SELECT v_title, v_body;
END;
$function$;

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

  SELECT t.title, t.body INTO v_title, v_body
  FROM public._push_text(v_kind, v_locale, v_from_name) t;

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
