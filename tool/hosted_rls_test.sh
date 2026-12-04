#!/usr/bin/env bash
# Runs supabase/tests against the linked (hosted) project (docs/09 M6.0).
# The CLI's temporary login role has no USAGE on `extensions`, where hosted
# pgTAP lives, so each copy switches to `postgres` and puts `extensions` on
# the path — both `set local`, undone by the tests' own rollback. A test's
# `reset role` would drop back to that login role, so each one re-enters
# `postgres` (M22.1: 0015–0017 failed on that, not on the schema). Nothing is
# written to the hosted database.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="supabase/tests/_hosted"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp"
for f in supabase/tests/0*.sql; do
  perl -0pe 's/^begin;\n/begin;\nset local role postgres;\nset local search_path = "\$user", public, extensions;\n/m' \
    "$f" \
    | perl -pe 's/^reset role;$/reset role;\nset local role postgres;/' >"$tmp/$(basename "$f")"
done
supabase test db --linked "$tmp" </dev/null
