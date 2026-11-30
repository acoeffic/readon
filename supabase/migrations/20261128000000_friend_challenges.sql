-- Défi à deux : « N minutes de lecture par jour pendant D jours » entre amis.
--
-- Un lecteur défie un ami accepté (15 min × 7 jours par défaut) ; l'ami accepte
-- ou refuse. Une fois actif, chacun voit combien de jours l'autre a validés.
-- Un jour est validé quand le temps lu cumulé ce jour-là atteint l'objectif
-- (sessions terminées, non masquées, non « too_fast »), calculé côté serveur
-- depuis reading_sessions : rien à synchroniser côté app, aucun cron.
--
-- Pourquoi une table dédiée plutôt que group_challenges : celle-ci est liée à
-- un club (group_id NOT NULL, création réservée aux admins, RLS « membres »).
--
-- Écritures UNIQUEMENT via RPC SECURITY DEFINER (aucun INSERT/UPDATE direct).
-- Règles RLS hardening 22/07 : GRANT EXECUTE authenticated explicite, rien
-- pour anon.
--
-- Vie privée : accepter un défi vaut accord pour montrer à l'autre le NOMBRE
-- DE JOURS validés (jamais les minutes), même si hide_reading_hours est actif.

CREATE TABLE IF NOT EXISTS public.friend_challenges (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  inviter_id     uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  invitee_id     uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  minutes_per_day int NOT NULL DEFAULT 15 CHECK (minutes_per_day BETWEEN 5 AND 120),
  days           int NOT NULL DEFAULT 7 CHECK (days BETWEEN 3 AND 30),
  status         text NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'active', 'declined', 'ended')),
  created_at     timestamptz NOT NULL DEFAULT now(),
  responded_at   timestamptz,
  -- Renseignés à l'acceptation : le jour 1 est le jour de l'acceptation.
  starts_at      timestamptz,
  ends_at        timestamptz,
  CHECK (inviter_id <> invitee_id)
);

-- Un seul défi ouvert par paire d'amis.
CREATE UNIQUE INDEX IF NOT EXISTS friend_challenges_open_pair_idx
  ON public.friend_challenges (LEAST(inviter_id, invitee_id), GREATEST(inviter_id, invitee_id))
  WHERE status IN ('pending', 'active');

CREATE INDEX IF NOT EXISTS friend_challenges_inviter_idx ON public.friend_challenges (inviter_id);
CREATE INDEX IF NOT EXISTS friend_challenges_invitee_idx ON public.friend_challenges (invitee_id);

ALTER TABLE public.friend_challenges ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.friend_challenges FROM anon, authenticated;
GRANT SELECT ON TABLE public.friend_challenges TO authenticated;

DROP POLICY IF EXISTS friend_challenges_select_participants ON public.friend_challenges;
CREATE POLICY friend_challenges_select_participants ON public.friend_challenges
  FOR SELECT TO authenticated
  USING (auth.uid() IN (inviter_id, invitee_id));

-- ---------------------------------------------------------------------------
-- Helpers internes (pas de GRANT : appelés uniquement par les RPC ci-dessous)
-- ---------------------------------------------------------------------------

-- Fuseau d'un utilisateur, avec repli sur Europe/Paris si absent/invalide.
CREATE OR REPLACE FUNCTION public._fc_user_tz(p_user uuid)
RETURNS text
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT COALESCE(
    (SELECT n.name
       FROM profiles p
       JOIN pg_timezone_names n ON n.name = p.timezone
      WHERE p.id = p_user
      LIMIT 1),
    'Europe/Paris'
  );
$$;

-- Minutes lues par un utilisateur par jour local (sessions terminées, non
-- masquées, non too_fast) dans [p_from, p_to).
CREATE OR REPLACE FUNCTION public._fc_day_minutes(p_user uuid, p_from timestamptz, p_to timestamptz)
RETURNS TABLE (day date, minutes numeric)
LANGUAGE plpgsql
STABLE
SET search_path = public
AS $$
DECLARE
  v_tz text := public._fc_user_tz(p_user);
BEGIN
  RETURN QUERY
  SELECT (rs.start_time AT TIME ZONE v_tz)::date AS day,
         SUM(EXTRACT(EPOCH FROM (rs.end_time - rs.start_time)) / 60)::numeric AS minutes
  FROM reading_sessions rs
  WHERE rs.user_id = p_user
    AND rs.end_time IS NOT NULL
    AND rs.start_time >= p_from
    AND rs.start_time < p_to
    AND COALESCE(rs.is_hidden, FALSE) = FALSE
    AND COALESCE(rs.is_too_fast, FALSE) = FALSE
  GROUP BY 1;
END;
$$;

-- Nombre de jours validés (≥ p_minutes lues) dans la fenêtre du défi.
CREATE OR REPLACE FUNCTION public._fc_days_done(p_user uuid, p_from timestamptz, p_to timestamptz, p_minutes int)
RETURNS int
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT COUNT(*)::int FROM public._fc_day_minutes(p_user, p_from, p_to) d WHERE d.minutes >= p_minutes;
$$;

REVOKE ALL ON FUNCTION public._fc_user_tz(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._fc_day_minutes(uuid, timestamptz, timestamptz) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._fc_days_done(uuid, timestamptz, timestamptz, int) FROM PUBLIC, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Défier un ami
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.invite_friend_challenge(
  p_friend_id uuid,
  p_minutes int DEFAULT 15,
  p_days int DEFAULT 7
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
  v_id uuid;
BEGIN
  IF v_me IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;
  IF p_friend_id IS NULL OR p_friend_id = v_me THEN
    RAISE EXCEPTION 'Invalid friend';
  END IF;

  -- Amitié acceptée requise
  IF NOT EXISTS (
    SELECT 1 FROM friends
    WHERE status = 'accepted'
      AND ((requester_id = v_me AND addressee_id = p_friend_id)
        OR (addressee_id = v_me AND requester_id = p_friend_id))
  ) THEN
    RAISE EXCEPTION 'Not a friend';
  END IF;

  -- Blocage dans un sens ou dans l'autre
  IF EXISTS (
    SELECT 1 FROM user_blocks
    WHERE (blocker_id = v_me AND blocked_id = p_friend_id)
       OR (blocker_id = p_friend_id AND blocked_id = v_me)
  ) THEN
    RAISE EXCEPTION 'Blocked';
  END IF;

  -- Referme ce qui ne compte plus pour cette paire : invitation restée sans
  -- réponse depuis plus de 7 jours, défi actif dont la fenêtre est passée.
  UPDATE friend_challenges
  SET status = 'ended', responded_at = COALESCE(responded_at, now())
  WHERE LEAST(inviter_id, invitee_id) = LEAST(v_me, p_friend_id)
    AND GREATEST(inviter_id, invitee_id) = GREATEST(v_me, p_friend_id)
    AND (
      (status = 'pending' AND created_at < now() - interval '7 days')
      OR (status = 'active' AND ends_at < now())
    );

  -- Déjà ouvert pour cette paire : on renvoie l'existant
  SELECT id INTO v_id
  FROM friend_challenges
  WHERE status IN ('pending', 'active')
    AND LEAST(inviter_id, invitee_id) = LEAST(v_me, p_friend_id)
    AND GREATEST(inviter_id, invitee_id) = GREATEST(v_me, p_friend_id)
  LIMIT 1;
  IF v_id IS NOT NULL THEN
    RETURN v_id;
  END IF;

  -- Anti-spam : 5 invitations en attente maximum
  IF (SELECT COUNT(*) FROM friend_challenges
      WHERE inviter_id = v_me AND status = 'pending') >= 5 THEN
    RAISE EXCEPTION 'Too many pending challenges';
  END IF;

  INSERT INTO friend_challenges (inviter_id, invitee_id, minutes_per_day, days)
  VALUES (v_me, p_friend_id, p_minutes, p_days)
  RETURNING id INTO v_id;

  RETURN v_id;
END;
$$;

-- ---------------------------------------------------------------------------
-- Répondre à un défi (invité uniquement). Le jour 1 est le jour d'acceptation
-- (minuit Europe/Paris), pour pouvoir lire dès aujourd'hui.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.respond_friend_challenge(p_id uuid, p_accept boolean)
RETURNS text
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
  v_new text := CASE WHEN p_accept THEN 'active' ELSE 'declined' END;
  v_start timestamptz := date_trunc('day', now() AT TIME ZONE 'Europe/Paris') AT TIME ZONE 'Europe/Paris';
BEGIN
  IF v_me IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  UPDATE friend_challenges
  SET status = v_new,
      responded_at = now(),
      starts_at = CASE WHEN p_accept THEN v_start END,
      ends_at = CASE WHEN p_accept THEN v_start + make_interval(days => days) END
  WHERE id = p_id
    AND invitee_id = v_me
    AND status = 'pending'
    AND created_at > now() - interval '7 days';

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Invitation not found';
  END IF;

  RETURN v_new;
END;
$$;

-- ---------------------------------------------------------------------------
-- Annuler / abandonner (l'un ou l'autre participant)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.end_friend_challenge(p_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
BEGIN
  IF v_me IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  UPDATE friend_challenges
  SET status = 'ended', responded_at = now()
  WHERE id = p_id
    AND v_me IN (inviter_id, invitee_id)
    AND status IN ('pending', 'active');
END;
$$;

-- ---------------------------------------------------------------------------
-- Mes défis visibles : invitations en attente (< 7 j), défis en cours, et
-- défis terminés depuis moins de 3 jours (pour afficher le résultat).
--   phase = 'pending' | 'active' | 'finished'
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_my_friend_challenges()
RETURNS json
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
  v_my_tz text;
  v_today_start timestamptz;
BEGIN
  IF v_me IS NULL THEN
    RETURN '[]'::json;
  END IF;

  v_my_tz := public._fc_user_tz(v_me);
  v_today_start := date_trunc('day', now() AT TIME ZONE v_my_tz) AT TIME ZONE v_my_tz;

  RETURN COALESCE((
    SELECT json_agg(row_to_json(t) ORDER BY t.created_at DESC)
    FROM (
      SELECT
        fc.id,
        fc.created_at,
        fc.minutes_per_day,
        fc.days,
        fc.starts_at,
        fc.ends_at,
        (fc.inviter_id = v_me) AS is_inviter,
        CASE
          WHEN fc.status = 'pending' THEN 'pending'
          WHEN fc.ends_at < now() THEN 'finished'
          ELSE 'active'
        END AS phase,
        json_build_object(
          'id', p.id,
          'display_name', p.display_name,
          'avatar_url', p.avatar_url
        ) AS partner,
        -- Progression : uniquement une fois le défi accepté
        CASE WHEN fc.status = 'active' THEN
          public._fc_days_done(v_me, fc.starts_at, fc.ends_at, fc.minutes_per_day)
        END AS my_days,
        CASE WHEN fc.status = 'active' THEN
          public._fc_days_done(p.id, fc.starts_at, fc.ends_at, fc.minutes_per_day)
        END AS partner_days,
        -- Minutes que JE lis aujourd'hui (jamais celles de l'autre)
        CASE WHEN fc.status = 'active' AND fc.ends_at > now() THEN (
          SELECT ROUND(COALESCE(SUM(d.minutes), 0))::int
          FROM public._fc_day_minutes(v_me, v_today_start, v_today_start + interval '1 day') d
        ) END AS my_today_minutes
      FROM friend_challenges fc
      JOIN profiles p ON p.id = CASE WHEN fc.inviter_id = v_me THEN fc.invitee_id ELSE fc.inviter_id END
      WHERE v_me IN (fc.inviter_id, fc.invitee_id)
        AND (
          (fc.status = 'pending' AND fc.created_at > now() - interval '7 days')
          OR (fc.status = 'active' AND fc.ends_at > now() - interval '3 days')
        )
        -- Pas de carte pour un lecteur bloqué (dans un sens ou dans l'autre)
        AND NOT EXISTS (
          SELECT 1 FROM user_blocks ub
          WHERE (ub.blocker_id = v_me AND ub.blocked_id = p.id)
             OR (ub.blocker_id = p.id AND ub.blocked_id = v_me)
        )
    ) t
  ), '[]'::json);
END;
$$;

REVOKE ALL ON FUNCTION public.invite_friend_challenge(uuid, int, int) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.respond_friend_challenge(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.end_friend_challenge(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_friend_challenges() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.invite_friend_challenge(uuid, int, int) TO authenticated;
GRANT EXECUTE ON FUNCTION public.respond_friend_challenge(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.end_friend_challenge(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_friend_challenges() TO authenticated;

-- ---------------------------------------------------------------------------
-- Push : invitation reçue / défi accepté.
-- Même mécanisme que notify_feedback_email (clé service_role dans le Vault) :
-- les triggers send_push_on_notification s'appuient sur app.settings.*, qui
-- n'est pas défini en base, donc ne peuvent pas envoyer.
-- ---------------------------------------------------------------------------
CREATE EXTENSION IF NOT EXISTS pg_net;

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

  SELECT fcm_token, notifications_enabled INTO v_fcm_token, v_enabled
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

  SELECT COALESCE(NULLIF(trim(display_name), ''), 'Un ami') INTO v_actor_name
  FROM profiles WHERE id = v_actor;

  IF TG_OP = 'INSERT' THEN
    v_title := 'Un défi pour toi';
    v_body := v_actor_name || ' te défie : ' || NEW.minutes_per_day
              || ' min de lecture par jour pendant ' || NEW.days || ' jours';
  ELSE
    v_title := 'Défi accepté';
    v_body := v_actor_name || ' relève ton défi de lecture !';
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
    -- Ne jamais bloquer l'écriture du défi si le push échoue.
    RAISE WARNING 'notify_friend_challenge_push failed for %: %', NEW.id, SQLERRM;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_friend_challenge_push ON public.friend_challenges;
CREATE TRIGGER trg_friend_challenge_push
  AFTER INSERT OR UPDATE OF status ON public.friend_challenges
  FOR EACH ROW
  EXECUTE FUNCTION public.notify_friend_challenge_push();
