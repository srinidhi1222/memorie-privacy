#!/bin/bash
#
# Build and publish the site to Cloudflare Pages.
#
# The only step that isn't a copy is cache-busting. A stylesheet or a
# screenshot served under a fixed name and a long Cache-Control is the one way
# a static site can be correct on the server and wrong in the browser: the HTML
# revalidates every request, the asset does not, so a visitor gets new markup
# styled by last week's CSS. Every reference gains ?v=<content hash>, so a
# changed file is a changed URL and nothing can be held past its edit.
#
# Run from anywhere:  ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT

cp index.html _headers _redirects "$STAGE"/
cp -R assets "$STAGE"/assets
cp -R memorie "$STAGE"/memorie

python3 - "$STAGE" <<'PY'
import hashlib, re, sys
from pathlib import Path

stage = Path(sys.argv[1])
digests = {}

def digest(path: Path) -> str:
    key = str(path)
    if key not in digests:
        digests[key] = hashlib.md5(path.read_bytes()).hexdigest()[:8]
    return digests[key]

# href/src pointing at a local .css or .jpg, resolved against the page's folder.
reference = re.compile(r'(?P<attr>href|src)="(?P<url>[^":]+\.(?:css|jpg))"')
stamped = 0

for page in stage.rglob("*.html"):
    text = page.read_text()

    def rewrite(match):
        global stamped
        target = (page.parent / match["url"]).resolve()
        if not target.is_file():
            return match[0]
        stamped += 1
        return f'{match["attr"]}="{match["url"]}?v={digest(target)}"'

    new = reference.sub(rewrite, text)
    if new != text:
        page.write_text(new)

print(f"stamped {stamped} asset references")
PY

npx --yes wrangler@4.128.0 pages deploy "$STAGE" \
  --project-name=memorie --branch=main --commit-dirty=true
