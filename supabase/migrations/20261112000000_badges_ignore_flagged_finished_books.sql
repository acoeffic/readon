-- Appliquée en prod le 12/11/2026 (via MCP Supabase).
-- Les livres « lus » importés sans lecture réelle (scan d'étagère, auto-finish
-- Kindle) portent user_books.kindle_auto_finished = true. Ils ne comptent plus
-- pour les badges de livres terminés / genres dans check_and_award_badges.
DO $$
DECLARE
  v_def text;
  v_new text;
BEGIN
  v_def := pg_get_functiondef('public.check_and_award_badges(uuid)'::regprocedure);

  v_new := replace(
    v_def,
    'FROM user_books WHERE user_id = p_user_id AND status = ''finished''',
    'FROM user_books WHERE user_id = p_user_id AND status = ''finished'' AND COALESCE(kindle_auto_finished, false) = false'
  );
  v_new := replace(
    v_new,
    'ub.status = ''finished''',
    'ub.status = ''finished'' AND COALESCE(ub.kindle_auto_finished, false) = false'
  );

  IF v_new = v_def OR v_new NOT LIKE '%FROM user_books WHERE user_id = p_user_id AND status = ''finished'' AND COALESCE(kindle_auto_finished%' THEN
    RAISE EXCEPTION 'check_and_award_badges: remplacement non appliqué';
  END IF;

  EXECUTE v_new;
END $$;
