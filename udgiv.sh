#!/usr/bin/env bash
# Lægger nye eller ændrede klip på GitHub. Køres af d9-streetball/deploy.sh; uden ændringer sker der intet.
set -euo pipefail
cd "$(dirname "$0")"
git add -A
if ! git diff --cached --quiet; then git commit -q -m "Opdatér videoklip ($(date +%Y-%m-%d))" -m "Co-Authored-By: ${D9_COAUTHOR:-Claude <noreply@anthropic.com>}"; fi
if [ -n "$(git rev-list '@{u}..HEAD' 2>/dev/null)" ]; then git push -q; echo "d9-video: klip lagt op"; fi
