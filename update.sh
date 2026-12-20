#!/usr/bin/env bash
# Rebuild the review page from the attendance repo's docs and copy it into public/.
# Usage: ./update.sh   (then commit and push public/index.html)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="${ATTENDANCE_DIR:-$HERE/../attendance}/docs/email-platform/templates-src"
( cd "$SRC" && python3 build.py && python3 build_share.py )
# Keep search engines out in case the Pages site is reachable without login.
python3 - "$SRC/../share/index.html" "$HERE/public/index.html" <<'PY'
import sys
s = open(sys.argv[1], encoding='utf-8').read()
tag = '<meta name="robots" content="noindex, nofollow">'
if tag not in s:
    s = s.replace('</title>', '</title>\n' + tag, 1)
open(sys.argv[2], 'w', encoding='utf-8').write(s)
PY
echo "Updated public/index.html ($(du -h "$HERE/public/index.html" | cut -f1))"
