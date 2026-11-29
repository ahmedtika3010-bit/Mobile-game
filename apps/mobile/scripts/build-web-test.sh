#!/usr/bin/env sh
# Builds the web version for the hosted test and zips it for Cloudflare Pages.
# Usage: apps/mobile/scripts/build-web-test.sh https://<server>.onrender.com
set -e
SERVER_URL="$1"
if [ -z "$SERVER_URL" ]; then echo "usage: $0 <server url>"; exit 1; fi
cd "$(dirname "$0")/.."
flutter build web --release --base-href / --no-web-resources-cdn \
  --dart-define=SERVER_URL="$SERVER_URL" \
  --dart-define=TESTER_SIGN_IN=true
mkdir -p dist
rm -f dist/sahra-web.zip
(cd build/web && zip -qr ../../dist/sahra-web.zip .)
echo "Built dist/sahra-web.zip for $SERVER_URL"
