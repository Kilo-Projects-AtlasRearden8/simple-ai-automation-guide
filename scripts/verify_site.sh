#!/usr/bin/env bash
# verify_site.sh — Reproducible verification for the Simple AI Automation Guide site.
# Validates HTML tag balance and checks that every internal link resolves to an
# existing file. Exits non-zero on any failure.
set -euo pipefail

cd "$(dirname "$0")/.."

SITE_DIR="site"
HTML_FILES=( "$SITE_DIR"/*.html )
FAIL=0

# Void (self-closing) HTML elements per the HTML spec.
VOID="area base br col embed hr img input link meta param source track wbr"

echo "==> Validating HTML tag balance for ${#HTML_FILES[@]} pages"
for f in "${HTML_FILES[@]}"; do
  python3 - "$f" "$VOID" <<'PY'
import sys, re
from html.parser import HTMLParser

path, void_str = sys.argv[1], sys.argv[2]
void = set(void_str.split())
html = open(path, encoding="utf-8").read()

class Checker(HTMLParser):
    def __init__(self):
        super().__init__()
        self.stack = []
        self.errors = []
    def handle_starttag(self, tag, attrs):
        if tag not in void:
            self.stack.append(tag)
    def handle_startendtag(self, tag, attrs):
        pass
    def handle_endtag(self, tag):
        if tag in void:
            return
        if self.stack and self.stack[-1] == tag:
            self.stack.pop()
        else:
            self.errors.append((tag, list(self.stack)))

c = Checker()
c.feed(html)
unclosed = c.stack
if c.errors or unclosed:
    print(f"FAIL {path}: errors={c.errors[:5]} unclosed={unclosed}")
    sys.exit(1)
else:
    print(f"OK   {path}")
PY
  if [ $? -ne 0 ]; then FAIL=1; fi
done

echo "==> Checking internal links resolve to existing files"
for f in "${HTML_FILES[@]}"; do
  python3 - "$f" "$SITE_DIR" <<'PY'
import sys, re, os
from urllib.parse import urlparse

path, site_dir = sys.argv[1], sys.argv[2]
html = open(path, encoding="utf-8").read()
base_dir = os.path.dirname(path)
failures = []
for m in re.finditer(r'href="([^"]+)"', html):
    href = m.group(1)
    if href.startswith("#") or href.startswith("http://") or href.startswith("https://") or href.startswith("mailto:"):
        continue
    # Strip fragment/query
    href_clean = href.split("#", 1)[0].split("?", 1)[0]
    if not href_clean:
        continue
    if href_clean.startswith("../"):
        candidate = os.path.normpath(os.path.join(site_dir, "..", href_clean[3:]))
    else:
        candidate = os.path.normpath(os.path.join(base_dir, href_clean))
    if not os.path.exists(candidate):
        failures.append((href, candidate))
if failures:
    print(f"FAIL {path}:")
    for href, cand in failures:
        print(f"       {href} -> {cand} (missing)")
    sys.exit(1)
else:
    print(f"OK   {path}")
PY
  if [ $? -ne 0 ]; then FAIL=1; fi
done

echo "==> Confirming LICENSE copyright line"
LICENSE="LICENSE"
expected="Copyright (c) 2026 Asdale Dynamics, LLC"
if ! grep -Fxq "$expected" "$LICENSE"; then
  echo "FAIL $LICENSE: expected line '$expected' not found"
  FAIL=1
else
  echo "OK   $LICENSE"
fi

echo "==> Confirming README credits Asdale Dynamics, LLC"
README="README.md"
if ! grep -qi "Asdale Dynamics, LLC" "$README"; then
  echo "FAIL $README: does not credit Asdale Dynamics, LLC"
  FAIL=1
else
  echo "OK   $README"
fi

if [ "$FAIL" -ne 0 ]; then
  echo "VERIFICATION FAILED"
  exit 1
fi

echo "ALL CHECKS PASSED"
exit 0
