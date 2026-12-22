#!/usr/bin/env bash
# Runs before every deploy. Any failure stops the deploy and the live site stays as it is.
set -u
fail() { echo "CHECK FAILED: $1"; exit 1; }
for f in public/index.html public/legal.html; do
  [ -s "$f" ] || fail "$f is missing or empty"
  grep -q '</html>' "$f" || fail "$f is cut off (no closing html tag)"
done
if grep -rn 'calendly.com/ej--33/ai-powered-workflows-automation' public; then
  fail "the deleted Calendly link is back"
fi
grep -q 'calendly.com/ej--33/nonprofit-intake' public/index.html || fail "the booking link is missing from index.html"
echo "CHECK PASSED"
