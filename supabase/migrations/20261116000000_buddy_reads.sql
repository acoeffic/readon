-- « Lire ensemble » : lecture partagée d'un même livre entre deux amis.
--
-- Un lecteur invite un ami acceptant sur un livre ; l'ami accepte ou refuse.
-- Une fois actif, chacun voit la progression de l'autre (page courante +
-- minutes lues sur 7 jours) dans une carte du feed.
--
-- Écritures UNIQUEMENT via RPC SECURITY DEFINER (aucun INSERT/UPDATE direct).
-- Règles RLS hardening 22/07 : GRANT EXECUTE authenticated explicite, rien
-- pour anon.

CREATE TABLE IF NOT EXISTS public.buddy_reads (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  book_id      bigint NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  inviter_id   uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  invitee_id   uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  status       text NOT NULL DEFAULT 'pending'
               CHECK (status IN ('pending', 'active', 'declined', 'ended')),
  created_at   timestamptz NOT NULL DEFAULT now(),
  responded_at timestamptz,
  CHECK (inviter_id <> invitee_id)
);

-- Un seul « lire ensemble » ouvert par paire d'amis et par livre.
CREATE UNIQUE INDEX IF NOT EXISTS buddy_reads_open_pair_book_idx
  ON public.buddy_reads (book_id, LEAST(inviter_id, invitee_id), GREATEST(inviter_id, invitee_id))
  WHERE status IN ('pending', 'active');

CREATE INDEX IF NOT EXISTS buddy_reads_inviter_idx ON public.buddy_reads (inviter_id);
CREATE INDEX IF NOT EXISTS buddy_reads_invitee_idx ON public.buddy_reads (invitee_id);

ALTER TABLE public.buddy_reads ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.buddy_reads FROM anon, authenticated;
GRANT SELECT ON TABLE public.buddy_reads TO authenticated;

DROP POLICY IF EXISTS buddy_reads_select_participants ON public.buddy_reads;
CREATE POLICY buddy_reads_select_participants ON public.buddy_reads
  FOR SELECT TO authenticated
  USING (auth.uid() IN (inviter_id, invitee_id));

-- ---------------------------------------------------------------------------
-- Inviter un ami
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.invite_buddy_read(p_friend_id uuid, p_book_id bigint)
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

  IF NOT EXISTS (SELECT 1 FROM books WHERE id = p_book_id) THEN
    RAISE EXCEPTION 'Unknown book';
  END IF;

  -- Déjà ouvert pour cette paire et ce livre : on renvoie l'existant
  SELECT id INTO v_id
  FROM buddy_reads
  WHERE book_id = p_book_id
    AND status IN ('pending', 'active')
    AND LEAST(inviter_id, invitee_id) = LEAST(v_me, p_friend_id)
    AND GREATEST(inviter_id, invitee_id) = GREATEST(v_me, p_friend_id)
  LIMIT 1;
  IF v_id IS NOT NULL THEN
    RETURN v_id;
  END IF;

  INSERT INTO buddy_reads (book_id, inviter_id, invitee_id)
  VALUES (p_book_id, v_me, p_friend_id)
  RETURNING id INTO v_id;

  RETURN v_id;
END;
$$;

-- ---------------------------------------------------------------------------
-- Répondre à une invitation (invité uniquement)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.respond_buddy_read(p_id uuid, p_accept boolean)
RETURNS text
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
  v_new text := CASE WHEN p_accept THEN 'active' ELSE 'declined' END;
BEGIN
  IF v_me IS NULL THEN
    RAISE EXCEPTION 'Not authenticated';
  END IF;

  UPDATE buddy_reads
  SET status = v_new, responded_at = now()
  WHERE id = p_id
    AND invitee_id = v_me
    AND status = 'pending';

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Invitation not found';
  END IF;

  RETURN v_new;
END;
$$;

-- ---------------------------------------------------------------------------
-- Terminer / annuler (l'un ou l'autre participant)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.end_buddy_read(p_id uuid)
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

  UPDATE buddy_reads
  SET status = 'ended', responded_at = now()
  WHERE id = p_id
    AND v_me IN (inviter_id, invitee_id)
    AND status IN ('pending', 'active');
END;
$$;

-- ---------------------------------------------------------------------------
-- Mes « lire ensemble » ouverts, avec la progression des deux lecteurs
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_my_buddy_reads()
RETURNS json
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_me uuid := auth.uid();
BEGIN
  IF v_me IS NULL THEN
    RETURN '[]'::json;
  END IF;

  RETURN COALESCE((
    SELECT json_agg(row_to_json(t) ORDER BY t.created_at DESC)
    FROM (
      SELECT
        br.id,
        br.status,
        br.created_at,
        (br.inviter_id = v_me) AS is_inviter,
        json_build_object(
          'id', b.id,
          'title', b.title,
          'author', b.author,
          'cover_url', b.cover_url,
          'page_count', b.page_count
        ) AS book,
        json_build_object(
          'id', p.id,
          'display_name', p.display_name,
          'avatar_url', p.avatar_url
        ) AS partner,
        -- Progression : uniquement une fois l'invitation acceptée
        CASE WHEN br.status = 'active' THEN (
          SELECT ub.current_page FROM user_books ub
          WHERE ub.user_id = v_me AND ub.book_id = br.book_id
          ORDER BY ub.updated_at DESC LIMIT 1
        ) END AS my_page,
        CASE WHEN br.status = 'active' THEN (
          SELECT ub.current_page FROM user_books ub
          WHERE ub.user_id = p.id AND ub.book_id = br.book_id
          ORDER BY ub.updated_at DESC LIMIT 1
        ) END AS partner_page,
        CASE WHEN br.status = 'active' THEN (
          SELECT ROUND(COALESCE(SUM(EXTRACT(EPOCH FROM (rs.end_time - rs.start_time)) / 60), 0))::int
          FROM reading_sessions rs
          WHERE rs.user_id = v_me
            AND rs.book_id = br.book_id::text
            AND rs.end_time IS NOT NULL
            AND rs.start_time >= now() - interval '7 days'
            AND COALESCE(rs.is_hidden, FALSE) = FALSE
        ) END AS my_minutes_7d,
        -- Respect de hide_reading_hours chez l'autre lecteur
        CASE WHEN br.status = 'active' AND NOT COALESCE(p.hide_reading_hours, FALSE) THEN (
          SELECT ROUND(COALESCE(SUM(EXTRACT(EPOCH FROM (rs.end_time - rs.start_time)) / 60), 0))::int
          FROM reading_sessions rs
          WHERE rs.user_id = p.id
            AND rs.book_id = br.book_id::text
            AND rs.end_time IS NOT NULL
            AND rs.start_time >= now() - interval '7 days'
            AND COALESCE(rs.is_hidden, FALSE) = FALSE
        ) END AS partner_minutes_7d
      FROM buddy_reads br
      JOIN books b ON b.id = br.book_id
      JOIN profiles p ON p.id = CASE WHEN br.inviter_id = v_me THEN br.invitee_id ELSE br.inviter_id END
      WHERE v_me IN (br.inviter_id, br.invitee_id)
        AND br.status IN ('pending', 'active')
        -- Pas de carte pour un lecteur bloqué (dans un sens ou dans l'autre)
        AND NOT EXISTS (
          SELECT 1 FROM user_blocks ub2
          WHERE (ub2.blocker_id = v_me AND ub2.blocked_id = p.id)
             OR (ub2.blocker_id = p.id AND ub2.blocked_id = v_me)
        )
    ) t
  ), '[]'::json);
END;
$$;

REVOKE ALL ON FUNCTION public.invite_buddy_read(uuid, bigint) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.respond_buddy_read(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.end_buddy_read(uuid) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.get_my_buddy_reads() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.invite_buddy_read(uuid, bigint) TO authenticated;
GRANT EXECUTE ON FUNCTION public.respond_buddy_read(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.end_buddy_read(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_buddy_reads() TO authenticated;
