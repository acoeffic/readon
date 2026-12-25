-- 23/12/2026 — Push sociaux (like, comment, comment_reply, friend_request) jamais envoyés.
-- send_push_on_notification lisait app.settings.supabase_url / service_role_key,
-- absents en prod : erreur avalée en WARNING. La clé vient désormais du vault,
-- comme dans notify_friend_challenge_push, et notifications_enabled est respecté.
CREATE OR REPLACE FUNCTION public.send_push_on_notification()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, vault
AS $$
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

  SELECT t.title, t.body INTO v_title, v_body
  FROM public._push_text(NEW.type, v_locale, v_from_name) t;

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
$$;
