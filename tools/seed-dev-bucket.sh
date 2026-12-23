#!/usr/bin/env bash
# Copies the published list from the production bucket into cookbook-dev,
# then uploads the Hallpass smoke rules from dev/fixtures/.
#
#   tools/seed-dev-bucket.sh
#
# Needs `npx wrangler login`. Does not deploy the Worker.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${COOKBOOK_SRC_BUCKET:-cookbook}"
DST="${COOKBOOK_BUCKET:-cookbook-dev}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

copy() {
  local key="$1"
  mkdir -p "$TMP/$(dirname "$key")"
  npx wrangler r2 object get "$SRC/$key" --file "$TMP/$key" --remote
  npx wrangler r2 object put "$DST/$key" --file "$TMP/$key" --remote
}

for key in \
  attribution.txt \
  index.html \
  list.txt \
  list.txt.sha256 \
  removed.txt \
  stats.json \
  sources/blp-phishing.txt \
  sources/blp-ransomware.txt \
  sources/blp-scam.txt \
  sources/cert-pl.txt \
  sources/spamhaus-drop.txt
do
  echo "copy $SRC/$key -> $DST/$key"
  copy "$key"
done

echo "put $DST/rules.json"
npx wrangler r2 object put "$DST/rules.json" --file "$ROOT/dev/fixtures/rules.json" --remote
echo "put $DST/rules.json.sha256"
npx wrangler r2 object put "$DST/rules.json.sha256" --file "$ROOT/dev/fixtures/rules.json.sha256" --remote

echo "seeded r2://$DST"
