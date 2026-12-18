#!/usr/bin/env bash
# Stage only git-tracked files (the .gitignore allowlist) into public/ and deploy to Firebase Hosting.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf public && mkdir public
git ls-files | grep -vE '^(firebase\.json|deploy\.sh|\.firebaserc|.*\.md|\.gitignore|\.nojekyll)$' \
  | rsync -a --files-from=- . public/
firebase deploy --only hosting "$@"
