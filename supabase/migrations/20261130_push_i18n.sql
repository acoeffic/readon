-- 30/11/2026 — Langue par utilisateur + textes de push localisés (fr/en/es/de/it/pt).
--
-- 1) profiles.locale : code langue de l'app (écrit par le client avec le token FCM).
--    Les Edge Functions et les triggers de push s'en servent pour choisir la langue ;
--    NULL ou langue inconnue => français (comportement historique).
-- 2) _push_lang / _push_text : dictionnaire des textes de push composés en SQL.
-- 3) Les deux triggers qui composent un push (send_push_on_notification et
--    notify_friend_challenge_push) sont redéfinis à l'identique, sauf les textes.
--
-- ⚠️ Corps de fonctions repris des migrations 20260720_comment_replies.sql et
-- 20261128000000_friend_challenges.sql : vérifier qu'ils correspondent à la prod
-- avant d'appliquer.

-- ── 1. Colonne + grant ───────────────────────────────────────────────────────
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS locale text;
ALTER TABLE public.profiles DROP CONSTRAINT IF EXISTS profiles_locale_len;
ALTER TABLE public.profiles
  ADD CONSTRAINT profiles_locale_len CHECK (locale IS NULL OR char_length(locale) <= 10);

-- Le client écrit locale (upsert du token FCM) : colonne ajoutée au GRANT UPDATE.
GRANT UPDATE (locale) ON public.profiles TO authenticated;

-- ── 2. Dictionnaire des push ─────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public._push_lang(p_locale text)
RETURNS text
LANGUAGE sql IMMUTABLE
AS $$
  SELECT CASE
    WHEN lower(left(coalesce(p_locale, ''), 2)) IN ('fr','en','es','de','it','pt')
      THEN lower(left(p_locale, 2))
    ELSE 'fr'
  END;
$$;

-- p_kind : comment | comment_reply | like | friend_request | challenge_invite
--          | challenge_accepted | anon | anon_friend
-- Retourne (title, body) ; pour anon/anon_friend, le libellé est dans title.
CREATE OR REPLACE FUNCTION public._push_text(
  p_kind    text,
  p_locale  text,
  p_who     text DEFAULT NULL,
  p_minutes int  DEFAULT NULL,
  p_days    int  DEFAULT NULL
)
RETURNS TABLE (title text, body text)
LANGUAGE plpgsql IMMUTABLE
AS $fn$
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
$fn$;

-- ── 3a. send_push_on_notification (comment, comment_reply, like, friend_request) ──
CREATE OR REPLACE FUNCTION send_push_on_notification()
RETURNS TRIGGER AS $$
DECLARE
  v_fcm_token TEXT;
  v_locale TEXT;
  v_from_name TEXT;
  v_title TEXT;
  v_body TEXT;
  v_data JSONB;
  v_kind TEXT;
BEGIN
  SELECT fcm_token, locale INTO v_fcm_token, v_locale
  FROM profiles
  WHERE id = NEW.user_id;

  IF v_fcm_token IS NULL OR v_fcm_token = '' THEN
    RETURN NEW;
  END IF;

  SELECT COALESCE(display_name, (SELECT t.title FROM public._push_text('anon', v_locale) t))
    INTO v_from_name
  FROM profiles
  WHERE id = NEW.from_user_id;

  CASE NEW.type
    WHEN 'comment' THEN
      v_kind := 'comment';
      v_data := jsonb_build_object(
        'type', 'comment',
        'activityId', COALESCE(NEW.activity_id::TEXT, '')
      );
    WHEN 'comment_reply' THEN
      v_kind := 'comment_reply';
      v_data := jsonb_build_object(
        'type', 'comment_reply',
        'activityId', COALESCE(NEW.activity_id::TEXT, '')
      );
    WHEN 'like' THEN
      v_kind := 'like';
      v_data := jsonb_build_object(
        'type', 'like',
        'activityId', COALESCE(NEW.activity_id::TEXT, '')
      );
    WHEN 'friend_request' THEN
      v_kind := 'friend_request';
      v_data := jsonb_build_object(
        'type', 'friend_request',
        'fromUserId', NEW.from_user_id::TEXT
      );
    ELSE
      RETURN NEW;
  END CASE;

  SELECT t.title, t.body INTO v_title, v_body
  FROM public._push_text(v_kind, v_locale, v_from_name) t;

  PERFORM net.http_post(
    url := current_setting('app.settings.supabase_url') || '/functions/v1/send-push-notification',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || current_setting('app.settings.service_role_key')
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
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ── 3b. notify_friend_challenge_push ─────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.notify_friend_challenge_push()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, vault
AS $$
DECLARE
  v_supabase_url      CONSTANT text := 'https://nzbhmshkcwudzydeahrq.supabase.co';
  v_service_role_key  text;
  v_target            uuid;
  v_actor             uuid;
  v_fcm_token         text;
  v_enabled           boolean;
  v_locale            text;
  v_actor_name        text;
  v_title             text;
  v_body              text;
BEGIN
  IF TG_OP = 'INSERT' AND NEW.status = 'pending' THEN
    v_target := NEW.invitee_id;
    v_actor := NEW.inviter_id;
  ELSIF TG_OP = 'UPDATE' AND OLD.status = 'pending' AND NEW.status = 'active' THEN
    v_target := NEW.inviter_id;
    v_actor := NEW.invitee_id;
  ELSE
    RETURN NEW;
  END IF;

  SELECT fcm_token, notifications_enabled, locale INTO v_fcm_token, v_enabled, v_locale
  FROM profiles WHERE id = v_target;

  IF v_fcm_token IS NULL OR v_fcm_token = '' OR v_enabled IS FALSE THEN
    RETURN NEW;
  END IF;

  SELECT decrypted_secret INTO v_service_role_key
  FROM vault.decrypted_secrets
  WHERE name = 'service_role_key';

  IF v_service_role_key IS NULL THEN
    RAISE WARNING 'notify_friend_challenge_push: vault secret "service_role_key" missing';
    RETURN NEW;
  END IF;

  SELECT COALESCE(NULLIF(trim(display_name), ''),
                  (SELECT t.title FROM public._push_text('anon_friend', v_locale) t))
    INTO v_actor_name
  FROM profiles WHERE id = v_actor;

  IF TG_OP = 'INSERT' THEN
    SELECT t.title, t.body INTO v_title, v_body
    FROM public._push_text('challenge_invite', v_locale, v_actor_name,
                           NEW.minutes_per_day, NEW.days) t;
  ELSE
    SELECT t.title, t.body INTO v_title, v_body
    FROM public._push_text('challenge_accepted', v_locale, v_actor_name) t;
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
      'data', jsonb_build_object(
        'type', 'friend_challenge',
        'fromUserId', v_actor::text
      )
    )
  );

  RETURN NEW;
EXCEPTION
  WHEN OTHERS THEN
    RAISE WARNING 'notify_friend_challenge_push failed for %: %', NEW.id, SQLERRM;
    RETURN NEW;
END;
$$;
