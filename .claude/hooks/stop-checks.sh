#!/usr/bin/env bash
# Stop: when this branch changes the site, check that every local file and #anchor the page uses
# exists. Exit 2 sends Claude back to fix it.
set -u

command -v jq >/dev/null 2>&1 || { echo "stop checks skipped: install jq (brew install jq)" >&2; exit 0; }
[ "$(jq -r '.stop_hook_active // false' 2>/dev/null)" = "true" ] && exit 0

cd "${CLAUDE_PROJECT_DIR:-$(dirname "$0")/../..}" || exit 0

# Diffing against HEAD alone would skip a change committed before Stop.
if ! base=$(git merge-base HEAD origin/main 2>/dev/null); then
  base=HEAD
  echo "stop checks: no origin/main merge base, checking uncommitted changes only" >&2
fi
# Changed files that still exist, committed or not, whose path matches the pattern.
changed() {
  { git diff --name-only "$base"; git ls-files --others --exclude-standard; } 2>/dev/null |
    grep -E "$1" | sort -u | while IFS= read -r f; do [ -f "$f" ] && printf '%s\n' "$f"; done
}
fail() { { echo "Stop check failed: $1. Last 40 lines:"; printf '%s\n' "$2" | tail -n 40; } >&2; exit 2; }

if [ -n "$(changed '\.(html|css|svg|png)$')$(git diff --name-only --diff-filter=D "$base" 2>/dev/null)" ]; then
  out=$(python3 - 2>&1 <<'PY'
import re, sys
from html.parser import HTMLParser
from pathlib import Path

SITE = "https://michaelportale.com/"
refs, ids = [], set()

class Page(HTMLParser):
    def handle_starttag(self, tag, attrs):
        for name, value in attrs:
            if name == "id":
                ids.add(value)
            elif name in ("href", "src") or (name == "content" and (value or "").startswith(SITE)):
                refs.append(value or "")

Page().feed(Path("index.html").read_text(encoding="utf-8"))
bad = []
for ref in refs:
    ref = ref.removeprefix(SITE) if ref.startswith(SITE) else ref
    if ref.startswith("#"):
        if ref[1:] not in ids: bad.append(f"index.html: no element with id {ref[1:]!r}")
    elif ref and not re.match(r"[a-z]+:|//", ref) and not Path(re.split(r"[?#]", ref)[0]).exists():
        bad.append(f"index.html: missing file {ref}")
for css in Path("css").glob("*.css"):
    for ref in re.findall(r"url\(\s*['\"]?([^'\")]+)", css.read_text(encoding="utf-8")):
        if not re.match(r"[a-z]+:|//|#", ref) and not (css.parent / re.split(r"[?#]", ref)[0]).exists():
            bad.append(f"{css}: missing file {ref}")
print("\n".join(bad))
sys.exit(bool(bad))
PY
  ) || fail "local links" "$out"
fi
exit 0
