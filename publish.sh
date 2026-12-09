#!/usr/bin/env bash
# Copy the freshly rendered brief into the repo and push it. Coolify rebuilds
# on the push, so the public page follows the nightly render without anyone
# logging in anywhere.
set -eu
SHARE="${CALL_EXTRACT_DATA:-$HOME/.local/share/call-extract}"
REPO="$(cd "$(dirname "$0")" && pwd)"
cp "$SHARE/brief-card-phone.html" "$REPO/public/index.html"
cp "$SHARE/brief-card.png" "$REPO/public/card.png"
cp "$SHARE/brief-card-summary.txt" "$REPO/public/summary.txt"
cp "$SHARE/cloud-state.json" "$REPO/public/state.json"
cp "$SHARE/ichimoku-BTC.svg" "$SHARE/ichimoku-BTC-W.svg" "$SHARE/ichimoku-ETH.svg" "$REPO/public/charts/"
cd "$REPO"
git add -A public
if git diff --cached --quiet; then
  echo "daily-brief: nothing changed"
  exit 0
fi
GIT_SSH_COMMAND="ssh -i $HOME/.ssh/daily_brief_deploy -o IdentitiesOnly=yes" \
  git commit -q -m "Publish the brief of $(date -u +%F)"
GIT_SSH_COMMAND="ssh -i $HOME/.ssh/daily_brief_deploy -o IdentitiesOnly=yes" \
  git push -q origin main
echo "daily-brief: pushed"
