#!/usr/bin/env bash
# Stage only git-tracked site files into public/ and deploy to Firebase Hosting.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf public && mkdir public
# Allowlist: only the site's own files and media folders are published.
git ls-files -z -- index.html manifest.webmanifest styles.css app.js lessons-data.js assets pdf video \
  | rsync -a --from0 --files-from=- . public/
firebase deploy --only hosting "$@"
