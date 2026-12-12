#!/usr/bin/env bash
# Push TraNote to a NEW GitHub repository named "TraNote".
#
# Usage:
#   1. Create the empty repo first (GitHub web UI, or: gh repo create TraNote --public)
#   2. Run:  ./push-to-github.sh <your-github-username>
#
# Example:
#   ./push-to-github.sh johndoe
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <your-github-username>"
  exit 1
fi

USERNAME="$1"
REMOTE_URL="https://github.com/${USERNAME}/TraNote.git"

echo "==> Setting remote 'origin' to ${REMOTE_URL}"
git remote remove origin 2>/dev/null || true
git remote add origin "${REMOTE_URL}"

echo "==> Pushing 'main' branch to GitHub..."
git push -u origin main

echo "==> Done! Your repository is live at: https://github.com/${USERNAME}/TraNote"
