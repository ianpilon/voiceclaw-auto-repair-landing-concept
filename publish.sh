#!/bin/sh
# Publishes this page to both addresses: https://autoshop.voiceclaw.ca (Cloudflare) and the older GitHub address.
# Run after committing. Uses the laptop's Cloudflare login (npx wrangler whoami refreshes it).
set -e
cd "$(dirname "$0")"
git push -q origin HEAD
npx --yes wrangler@latest deploy 2>&1 | grep -E "Uploaded|Current Version|rror" || true
echo "live: https://autoshop.voiceclaw.ca/"
