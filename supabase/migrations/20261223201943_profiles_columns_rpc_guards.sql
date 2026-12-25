-- 23/12/2026 : fermeture des accès aux données des autres comptes (audit de décembre).
--
-- Remplace, en production, les parties équivalentes de 20261009000000,
-- 20261010000000 et 20261123, qui n'y ont jamais été appliquées et dont la
-- liste de colonnes oubliait solo_mode et locale.
--
-- `email` et `fcm_token` restent lisibles : l'app publiée les lit encore
-- (friend_requests_page, groups_service, monthly_notification_service).
-- Toute NOUVELLE colonne de profiles lue par l'app exige un GRANT SELECT.

-- 1. profiles : colonnes privées que l'app ne lit pas.
REVOKE SELECT ON public.profiles FROM authenticated;
GRANT SELECT (
  avatar_moderated_at, avatar_moderation_status, avatar_rejected_reason,
  avatar_url, created_at, display_name, display_name_moderated_at,
  display_name_moderation_status, display_name_rejected_reason, email,
  email_friend_requests, fcm_token, has_completed_first_session,
  has_seen_contacts_prompt, hide_reading_hours, id, is_premium,
  is_profile_private, locale, notification_days, notification_reminder_time,
  notifications_enabled, notify_comments_email, notify_friend_requests,
  notify_friend_requests_email, notion_connected_at, notion_workspace_name,
  onboarding_completed, premium_until, reading_habit, referral_code,
  solo_mode, timezone, updated_at
) ON public.profiles TO authenticated;

-- 2. Fonctions internes : jamais appelées par l'app.
REVOKE EXECUTE ON FUNCTION public.hmac_hash(text) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.write_audit_log(text, jsonb, uuid) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.refresh_feed_materialized_views() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.rerun_avatar_moderation(uuid) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.get_feed(uuid, integer, integer) FROM PUBLIC, anon;

-- 3. RPC à identifiant libre : l'appelant doit être la personne concernée.
-- auth.uid() NULL = contexte serveur (service_role, cron), autorisé. Le
-- contrôle est inséré en tête du corps existant, sans recopier celui-ci.
-- get_all_user_badges n'est pas concernée : l'app affiche les badges des amis.
DO $migration$
DECLARE
  r record;
  v_def text;
  v_new text;
BEGIN
  FOR r IN SELECT * FROM (VALUES
    ('public.get_user_notifications(uuid,integer,integer)', 'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.count_unread_notifications(uuid)',             'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.get_user_groups(uuid)',                        'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.get_group_invitations(uuid)',                  'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.get_friends_popular_books(uuid,integer)',      'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.check_and_award_badges(uuid)',                 'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.get_feed(uuid,integer,timestamptz)',           'p_user_id IS DISTINCT FROM auth.uid()'),
    ('public.get_friends(uuid)',                            'uid IS DISTINCT FROM auth.uid()'),
    ('public.remove_friend(uuid,uuid)',                     '(auth.uid() IN (uid, fid)) IS NOT TRUE')
  ) AS t(sig, cond)
  LOOP
    v_def := pg_get_functiondef(r.sig::regprocedure);
    CONTINUE WHEN v_def LIKE '%-- garde: appelant%';
    v_new := regexp_replace(
      v_def,
      E'(AS \\$function\\$\\s*BEGIN\\s*\\n)',
      E'\\1  -- garde: appelant\n  IF auth.uid() IS NOT NULL AND ' || r.cond || E' THEN\n'
        || E'    RAISE EXCEPTION ''forbidden'' USING ERRCODE = ''42501'';\n  END IF;\n'
    );
    IF v_new = v_def THEN
      RAISE EXCEPTION 'garde non insérée dans %', r.sig;
    END IF;
    EXECUTE v_new;
  END LOOP;
END;
$migration$;

-- 4. Parrainage : trace du versement au parrain, pour pouvoir le retenter une
-- seule fois (grant-referral-reward).
ALTER TABLE public.referrals ADD COLUMN IF NOT EXISTS referrer_granted_at timestamptz;
