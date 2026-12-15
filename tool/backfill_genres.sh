#!/usr/bin/env bash
# Rattrape les genres / descriptions manquants de `books` via l'Edge Function
# enrich-book-genres. Usage :
#   SUPABASE_SERVICE_ROLE_KEY=... ./tool/backfill_genres.sh            # vrai passage
#   SUPABASE_SERVICE_ROLE_KEY=... DRY_RUN=true ./tool/backfill_genres.sh  # un seul lot, sans écrire
#   ... REFINE_ROMAN=true [DRY_RUN=true] ./tool/backfill_genres.sh          # affine les « Roman »
set -euo pipefail
URL="https://nzbhmshkcwudzydeahrq.supabase.co/functions/v1/enrich-book-genres"
: "${SUPABASE_SERVICE_ROLE_KEY:?clé service_role requise}"
DRY="${DRY_RUN:-false}"
REFINE="${REFINE_ROMAN:-false}"   # true = reclasse uniquement les livres « Roman » en sous-genres
AFTER=0
while :; do
  RES=$(curl -sS -X POST "$URL" \
    -H "Authorization: Bearer $SUPABASE_SERVICE_ROLE_KEY" \
    -H "Content-Type: application/json" \
    -d "{\"limit\":40,\"after_id\":$AFTER,\"dry_run\":$DRY,\"refine_roman\":$REFINE}")
  echo "$RES" | python3 -c 'import sys,json; d=json.load(sys.stdin); d.pop("sample",None) if False else None; print(json.dumps(d,ensure_ascii=False))'
  [ "$DRY" = "true" ] && break
  DONE=$(echo "$RES" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("done"))')
  AFTER=$(echo "$RES" | python3 -c 'import sys,json; print(json.load(sys.stdin)["next_after_id"])')
  [ "$DONE" = "True" ] && break
  sleep 1
done
