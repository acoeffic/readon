-- 23/11/2026 — Durcissement sécurité (suite de l'audit du 09/10/2026, §A)
--
-- 1. profiles : un utilisateur connecté ne peut plus lire les colonnes
--    sensibles de TOUS les profils (jeton Notion, téléphone, hash, meta).
--    `email` et `fcm_token` restent lisibles : le client les lit encore
--    (friend_requests_page, groups_service, vues feed_*) → chantier suivant.
-- 2. Fonctions internes retirées aux rôles API.
-- 3. RPC à `p_user_id` libre : un utilisateur ne peut lire que ses données.
-- 4. streak_freezes : plus d'INSERT direct (passe par use_streak_freeze).
--
-- Toute NOUVELLE colonne de profiles que le client doit lire exige un
-- GRANT SELECT (colonne) explicite.

-- ── 1. profiles ─────────────────────────────────────────────────────────
REVOKE SELECT ON public.profiles FROM authenticated;
GRANT SELECT (
  avatar_moderated_at, avatar_moderation_status, avatar_rejected_reason,
  avatar_url, created_at, display_name, display_name_moderated_at,
  display_name_moderation_status, display_name_rejected_reason, email,
  email_friend_requests, fcm_token, has_completed_first_session,
  has_seen_contacts_prompt, hide_reading_hours, id, is_premium,
  is_profile_private, notification_days, notification_reminder_time,
  notifications_enabled, notify_comments_email, notify_friend_requests,
  notify_friend_requests_email, notion_connected_at, notion_workspace_name,
  onboarding_completed, premium_until, reading_habit, referral_code,
  timezone, updated_at
) ON public.profiles TO authenticated;
-- Retirés : email_confirmed_at, email_hash, last_sign_in_at,
-- notion_access_token, notion_database_id, notion_workspace_id, phone,
-- phone_hash, raw_user_meta_data, reengagement_last_bucket,
-- reengagement_last_sent_at (lus uniquement via service_role / SECURITY DEFINER).

-- ── 2. Fonctions internes ───────────────────────────────────────────────
-- Appelées uniquement par des fonctions SECURITY DEFINER, jamais par l'app.
REVOKE EXECUTE ON FUNCTION public.hmac_hash(text) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.write_audit_log(text, jsonb, uuid) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.refresh_feed_materialized_views() FROM PUBLIC, anon, authenticated;
-- Ancien get_feed (offset, invoker, jamais supprimé) : plus d'accès anonyme.
REVOKE EXECUTE ON FUNCTION public.get_feed(uuid, integer, integer) FROM PUBLIC, anon;

-- ── 3. RPC à p_user_id libre ────────────────────────────────────────────
-- auth.uid() NULL = contexte serveur (service_role, cron) : autorisé.

CREATE OR REPLACE FUNCTION public.count_unread_notifications(p_user_id uuid)
RETURNS bigint LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN (SELECT COUNT(*) FROM notifications WHERE user_id = p_user_id AND is_read = false);
END;
$$;

CREATE OR REPLACE FUNCTION public.get_group_invitations(p_user_id uuid)
RETURNS TABLE(id uuid, group_id uuid, group_name text, inviter_id uuid, inviter_name text, status text, created_at timestamp with time zone)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  SELECT gi.id, gi.group_id, rg.name AS group_name, gi.inviter_id,
         p.display_name AS inviter_name, gi.status, gi.created_at
  FROM group_invitations gi
  INNER JOIN reading_groups rg ON gi.group_id = rg.id
  LEFT JOIN profiles p ON gi.inviter_id = p.id
  WHERE gi.invitee_id = p_user_id AND gi.status = 'pending'
  ORDER BY gi.created_at DESC;
END;
$$;

CREATE OR REPLACE FUNCTION public.get_user_groups(p_user_id uuid)
RETURNS TABLE(id uuid, name text, description text, cover_url text, is_private boolean, creator_id uuid, created_at timestamp with time zone, member_count bigint, user_role text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY
  SELECT rg.id, rg.name, rg.description, rg.cover_url, rg.is_private,
         rg.creator_id, rg.created_at, COUNT(gm.id) AS member_count, user_gm.role AS user_role
  FROM reading_groups rg
  INNER JOIN group_members user_gm ON rg.id = user_gm.group_id AND user_gm.user_id = p_user_id
  LEFT JOIN group_members gm ON rg.id = gm.group_id
  GROUP BY rg.id, rg.name, rg.description, rg.cover_url, rg.is_private, rg.creator_id, rg.created_at, user_gm.role
  ORDER BY rg.created_at DESC;
END;
$$;

-- Gros corps de fonction : on le garde tel quel sous un autre nom (non appelable
-- par l'API) et on expose un garde-fou de même signature.
ALTER FUNCTION public.get_user_notifications(uuid, integer, integer)
  RENAME TO _get_user_notifications_impl;
ALTER FUNCTION public.check_and_award_badges(uuid)
  RENAME TO _check_and_award_badges_impl;
REVOKE EXECUTE ON FUNCTION public._get_user_notifications_impl(uuid, integer, integer) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public._check_and_award_badges_impl(uuid) FROM PUBLIC, anon, authenticated;

CREATE FUNCTION public.get_user_notifications(p_user_id uuid, p_limit integer DEFAULT 20, p_offset integer DEFAULT 0)
RETURNS TABLE(id uuid, type text, activity_id bigint, from_user_id uuid, from_user_name text, from_user_avatar text, activity_payload jsonb, comment_content text, is_read boolean, created_at timestamp with time zone)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY SELECT * FROM public._get_user_notifications_impl(p_user_id, p_limit, p_offset);
END;
$$;

CREATE FUNCTION public.check_and_award_badges(p_user_id uuid)
RETURNS TABLE(badge_id text, badge_name text, badge_icon text, badge_color text, badge_category text, badge_is_premium boolean, badge_is_secret boolean, badge_is_animated boolean, badge_lottie_asset text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'forbidden' USING ERRCODE = '42501';
  END IF;
  RETURN QUERY SELECT * FROM public._check_and_award_badges_impl(p_user_id);
END;
$$;

-- CREATE FUNCTION redonne EXECUTE à PUBLIC : on resserre.
REVOKE EXECUTE ON FUNCTION public.get_user_notifications(uuid, integer, integer) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.check_and_award_badges(uuid) FROM PUBLIC, anon;
GRANT  EXECUTE ON FUNCTION public.get_user_notifications(uuid, integer, integer) TO authenticated, service_role;
GRANT  EXECUTE ON FUNCTION public.check_and_award_badges(uuid) TO authenticated, service_role;

-- ── 4. streak_freezes ───────────────────────────────────────────────────
-- Écriture via use_streak_freeze / _auto_freeze_for_user (SECURITY DEFINER).
DROP POLICY IF EXISTS "Users can insert own freezes" ON public.streak_freezes;
