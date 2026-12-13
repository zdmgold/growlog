#!/usr/bin/env bash
# Compares the live GrowLog website with website/ in this repo. Report: /tmp/site/report.txt
BASE=https://growlog.zdmgold.workers.dev
OUT=/tmp/site; mkdir -p $OUT; R=$OUT/report.txt; : > $R
say(){ echo "$*" | tee -a $R; }
say "site check $(date -u +%FT%TZ) base=$BASE repo=$(git rev-parse --short HEAD)"
chk(){ # url-path repo-file
  local p=$1 f=$2 code ct size body="$OUT/$(echo "$p" | tr '/.' '__').body"
  code=$(curl -s -L -o "$body" -w "%{http_code}|%{content_type}|%{size_download}" --max-time 40 "$BASE$p")
  local c=${code%%|*}; local rest=${code#*|}
  local same="n/a"
  if [ -n "$f" ] && [ -f "$f" ]; then
    if cmp -s <(tr -d '\r' < "$body") <(tr -d '\r' < "$f"); then same="identical-to-repo"; else same="DIFFERS-from-repo"; fi
  fi
  say "$p -> HTTP $c | $rest | $same"
}
chk "/" website/index.html
chk "/privacy" website/privacy.html
chk "/support" website/support.html
chk "/terms" website/terms.html
chk "/contact" website/contact.html
chk "/privacy.html" website/privacy.html
chk "/style.css" website/style.css
chk "/fonts/Fraunces-700.ttf" website/fonts/Fraunces-700.ttf
chk "/images/logo.png" website/images/logo.png
chk "/images/favicon.png" website/images/favicon.png
chk "/images/apple-touch-icon.png" website/images/apple-touch-icon.png
chk "/badges/google-play.png" website/badges/google-play.png
chk "/badges/app-store.png" website/badges/app-store.png
say "--- content checks on the live pages"
P=$OUT/_privacy.body
grep -qi "Ads and your choices" $P && say "privacy: has 'Ads and your choices'" || say "privacy: MISSING 'Ads and your choices'"
for pg in _ _privacy _support _terms _contact; do
  b=$OUT/${pg}.body; [ -f $b ] || continue
  grep -qi "fill in before submission" $b && say "$pg: placeholder text PRESENT" || say "$pg: no placeholder text"
  n=$(grep -c "stmakarios" $b); say "$pg: email written out $n time(s)"
done
grep -qi "never leave\|never uploaded\|never sent" $P && say "privacy: still says data never leaves the device (check wording)" || say "privacy: no 'never leaves the device' claim found"
grep -qi "your own AI key\|AI provider" $P && say "privacy: mentions the AI provider/key" || say "privacy: does not mention the AI provider/key"
