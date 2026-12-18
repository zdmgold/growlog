#!/usr/bin/env bash
# (helpers reused from the seeded run)

# the app database, then Home, Schedule, Garden (Plants, Rooms, Wishlist), four Plant Pages, Settings, Connect AI (no key) and
# Paul's chat (no key) are checked in 10 languages. Count-dependent strings are checked EXACTLY (an ICU evaluator that follows
# Dart's plural rules) so Arabic few/many and Hebrew dual forms are seen on screen.
set -u
PKG=com.zdmgold.growlog
OUT=/tmp/emu; mkdir -p "$OUT"
APK=build/app/outputs/flutter-apk/app-debug.apk
LOG="$OUT/steps.txt"; : > "$LOG"
PASSES=0; FAILS=0; NOTFOUND=0
SC=.github/scripts/screens_check.py
say(){ echo "$*" | tee -a "$LOG"; }
adb install -r -g "$APK" >/dev/null 2>&1
adb shell settings put global hide_error_dialogs 1
adb logcat -c
shot(){ adb exec-out screencap -p > "$OUT/$1.png"; }
_dump_raw(){ local t; for t in 1 2 3 4 5 6; do adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb pull /sdcard/ui.xml "$OUT/$1.xml" >/dev/null 2>&1; [ "$(grep -o "<node" "$OUT/$1.xml" 2>/dev/null | wc -l)" -ge 5 ] && break; sleep 2; done; }
dump(){ _dump_raw "$@"; guard_ad "${1:-cur}"; }
# An interstitial can appear after the first 4 minutes (any tab switch). Close it wherever it shows up.
guard_ad(){ local f="$OUT/${1:-cur}.xml" xy n
  [ -f "$f" ] || f="$OUT/cur.xml"
  for n in 1 2 3; do
    xy=$(python3 .github/scripts/ad_guard.py "$f") || return 0
    echo "  (interstitial showing: closing it)" >> "${LOG:-/dev/null}"
    if [ "$n" -lt 3 ]; then adb shell input tap $xy >/dev/null 2>&1; else adb shell input keyevent 4 >/dev/null 2>&1; fi
    sleep 4; _dump_raw "${1:-cur}"
    f="$OUT/${1:-cur}.xml"; [ -f "$f" ] || f="$OUT/cur.xml"
  done; return 0; }
closed(){ adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null 2>&1; }
focused(){ adb shell dumpsys window 2>/dev/null | grep -E "mCurrentFocus" | head -1; }
infront(){ focused | grep -q "$PKG"; }
launch(){ adb shell am start -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep "${1:-18}"; closed; sleep 1; }
ensure_app(){ infront && return 0; say "  (app not in front -> relaunching)"; launch 12; infront; }
allow_dialog(){ dump cur; if grep -q "take pictures" "$OUT/cur.xml" 2>/dev/null; then XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "While using the app") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 2; say "  (camera permission dialog: tapped While using the app)"; }; dump cur; fi; if grep -q "send you notifications" "$OUT/cur.xml" 2>/dev/null; then XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Allow") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 2; say "  (notification dialog: tapped Allow)"; }; fi; }
tap(){ ensure_app; allow_dialog; dump cur; local XY; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$@") || { say "  NOT FOUND: $*"; NOTFOUND=$((NOTFOUND+1)); return 1; }; set -- $XY; adb shell input tap "$1" "$2"; sleep 2; return 0; }
scrolldn(){ adb shell input swipe 540 1700 540 600 300; sleep 1; }
key(){ python3 $SC key "$1" "$2"; }
overflow(){ adb logcat -d -s flutter | grep -c "overflowed"; }
LAST_OV=0
capture(){ ensure_app; allow_dialog; dump "$1_a"; shot "$1_a"; local ov; ov=$(overflow); if [ "$ov" -gt "$LAST_OV" ]; then say "  OVERFLOW appeared by screen: $1 (count $LAST_OV -> $ov)"; fi; LAST_OV=$ov; }
capture_scroll(){ capture "$1"; scrolldn; dump "$1_b"; shot "$1_b"; scrolldn; dump "$1_c"; shot "$1_c"; }
verify(){ local name=$1 l=$2 r=$3; shift 3; local xs=""; for s in a b c; do [ -f "$OUT/${name}_$s.xml" ] && xs="$xs,$OUT/${name}_$s.xml"; done; xs=${xs#,}
  local R; R=$(python3 $SC check "$l" "$r" "$xs" "$@"); echo "$R" | sed 's/^/  /' >> "$LOG"
  if echo "$R" | grep -q "RESULT PASS"; then say "PASS: $name"; PASSES=$((PASSES+1)); else say "FAIL: $name"; FAILS=$((FAILS+1)); echo "$R" | grep -E "MISSING|LEAK|found" | head -8 | sed 's/^/     /' | tee -a "$LOG" >/dev/null; fi; }
openplant(){ # lang name
  tap "$(key $1 navGarden)"; sleep 2; tap "$(key $1 plantsTab)"; sleep 1
  local PC; PC=$(key $1 openPlantLabel | sed "s/{name}/$2/")
  for t in 1 2 3 4 5 6 7 8; do tap "$PC" "$2" && break; scrolldn; done; sleep 3; }


# Offline model in every language: one real model download (English), then each language identifies a different real plant photo
# chosen from the gallery, checks the result screen, saves it to the garden and looks for the entry in the Scans list.
pick_first_thumb(){ python3 - "$1" <<'PYX'
import re, sys
import xml.etree.ElementTree as ET
best = None
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    rid = n.get("resource-id", ""); desc = (n.get("content-desc") or "")
    if "icon_thumbnail" in rid or desc.lower().startswith("photo taken"):
        b = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", n.get("bounds", ""))
        if b:
            l, t, r, bt = map(int, b.groups())
            if r > l and bt > t and (best is None or (t, l) < best[0]): best = ((t, l), ((l + r) // 2, (t + bt) // 2))
if best: print(best[1][0], best[1][1])
else: sys.exit(1)
PYX
}
has(){ python3 $SC check "$L" 0.01 "$OUT/cur.xml" "$1" >/dev/null 2>&1; }
leave_ad(){ local t; for t in 1 2 3 4; do dump cur; if { focused | grep -q "AdActivity"; } || { grep -q "Close" "$OUT/cur.xml" 2>/dev/null && ! grep -q "GrowLog" "$OUT/cur.xml" 2>/dev/null; }; then say "  (interstitial showing: closing it)"; python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Close" >/dev/null 2>&1 && { XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Close"); set -- $XY; adb shell input tap "$1" "$2"; } || adb shell input keyevent 4; sleep 3; else break; fi; done; }


# ---- Keyed run: Groq key connected through the Connect AI screen, then cloud scans from the gallery in 10 languages,
# save to garden, Scans entry, and Doctor on a saved plant. The key comes from the GROQ_TEST_KEY secret and is never printed.
PROVIDER_TILE="${PROVIDER_TILE:-Groq}"
if [ "$PROVIDER_TILE" = "Google Gemini" ]; then KEYV="${GEMINI_TEST_KEY:-}"; else KEYV="${GROQ_TEST_KEY:-}"; fi
[ -z "$KEYV" ] && { say "NO KEY IN ENV"; exit 1; }
say "provider under test: $PROVIDER_TILE"
screentext(){ python3 - "$1" <<'PYX'
import re,sys,html
v=[html.unescape(x).replace("\n"," | ") for x in re.findall(r'(?:text|content-desc)="([^"]+)"',open(sys.argv[1],encoding="utf8").read()) if x.strip()]
print(" || ".join(dict.fromkeys(v)))
PYX
}
script_ratio(){ python3 - "$1" "$2" <<'PYX'
import re,sys
l=sys.argv[1]; t=open(sys.argv[2],encoding="utf8").read()
rng={"ar":r"[\u0600-\u06FF]","he":r"[\u0590-\u05FF]","hi":r"[\u0900-\u097F]","ja":r"[\u3040-\u30FF\u4E00-\u9FFF]","ko":r"[\uAC00-\uD7AF]","zh":r"[\u4E00-\u9FFF]"}
if l in rng:
    a=len(re.findall(rng[l],t)); b=len(re.findall(r"[A-Za-z]",t)); print(f"target-script chars={a} latin chars={b}")
else:
    w=re.findall(r"[a-z]+",t.lower()); en={"the","and","with","your","leaves","water","plant","light","soil","every","this","for","of","to","is"}
    print(f"english stopword share={sum(1 for x in w if x in en)}/{len(w)}")
PYX
}
wait_result(){ # prints ok|notplant|error|timeout
  local k; for k in $(seq 1 45); do sleep 4; dump cur
    if has saveToGarden || has aiMayBeWrong; then echo ok; return; fi
    if has notAPlantTitle; then echo notplant; return; fi
    if has scanDidNotFinish || has scanFailedGeneric || has checkMyApiKey; then echo error; return; fi
  done; echo timeout; }
strip_push(){ python3 - "$1" "/tmp/noexif_$2.jpg" <<'PYX'
import sys
d = open(sys.argv[1], "rb").read(); out = bytearray(d[:2]); i = 2
while i < len(d) - 4:
    if d[i] != 0xFF: break
    m = d[i + 1]; ln = int.from_bytes(d[i + 2:i + 4], "big")
    if m == 0xDA: break
    seg = d[i:i + 2 + ln]
    if not (m == 0xE1 and seg[4:10] == b"Exif\x00\x00"): out += seg
    i += 2 + ln
out += d[i:]; open(sys.argv[2], "wb").write(bytes(out))
PYX
  adb push "/tmp/noexif_$2.jpg" "/sdcard/Pictures/$2.jpg" >/dev/null 2>&1
  adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d "file:///sdcard/Pictures/$2.jpg" >/dev/null 2>&1; sleep 3; }

say "===== connect Groq through the Connect AI screen (English) ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
for p in POST_NOTIFICATIONS CAMERA RECORD_AUDIO; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
launch 24; shot 01_home_nokey
tap "Set up plant identification" || say "  home card not found"; sleep 3; shot 02a_choice_sheet
tap "Use my own AI key" || say "  own-key choice not found"
sleep 3; shot 02_connect_list
tap "$PROVIDER_TILE" || say "  provider tile not found"; sleep 2
dump cur
XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    d=(n.get("content-desc") or n.get("text") or "")
    if d.strip()=="Show key":
        l,t,r,b=map(int,re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]",n.get("bounds")).groups()); print(max(l-260,60),(t+b)//2); break
PYX
) || true
if [ -n "$XY" ]; then set -- $XY; adb shell input tap "$1" "$2"; say "  tapped the key field at ($1,$2)"; else say "  key field position not found"; fi
type_key(){ # types the key in small chunks and checks how many characters the field really holds
  local n=${#KEYV} t i got k
  for t in 1 2 3 4; do
    adb shell input keyevent KEYCODE_MOVE_END
    for k in $(seq 1 70); do echo "input keyevent 67"; done | adb shell >/dev/null 2>&1
    i=0; while [ $i -lt $n ]; do adb shell input text "${KEYV:$i:6}"; sleep 0.6; i=$((i+6)); done
    sleep 1; dump cur
    got=$(python3 -c "import re,sys;t=open(sys.argv[1],encoding='utf8').read();m=re.findall('\u2022+',t);print(max((len(x) for x in m),default=0))" "$OUT/cur.xml")
    say "  key typed: $got of $n characters (attempt $t)"
    [ "$got" = "$n" ] && return 0
  done; return 1; }
sleep 1; type_key || say "  WARNING: the field never held the whole key"
shot 03_key_typed
adb shell input keyevent 66; sleep 3   # Enter submits the field, which runs Connect
for ATTEMPT in 1 2 3; do
  CONN=timeout
  for k in $(seq 1 40); do sleep 5; dump cur
    if grep -qE "Connected|Remove key|Disconnect" "$OUT/cur.xml" 2>/dev/null; then CONN=connected; break; fi
    if grep -qiE "not accepted|went wrong|could not|chat only|cannot read|no model|empty answer|no usable" "$OUT/cur.xml" 2>/dev/null; then CONN=problem; break; fi
  done
  [ "$CONN" = connected ] && break
  if grep -q "Could not reach the AI service" "$OUT/cur.xml" 2>/dev/null && [ $ATTEMPT -lt 3 ]; then
    say "  connect attempt $ATTEMPT: could not reach the AI service, waiting 45 s and pressing Connect again"
    shot 04_attempt_$ATTEMPT; sleep 45; adb shell input keyevent 66; sleep 3
  else break; fi
done
adb logcat -d -s flutter | grep -E "AI network error|AI error" | sed 's/^.*AI /AI /' | cut -c1-300 | while read -r l; do say "  log: $l"; done
adb logcat -d -s flutter | grep -E "Scan answer mixes|Second answer mixed|Second scan call" | sed 's/^.*flutter *: *//' | cut -c1-200 | while read -r l; do say "  mixed-language log: $l"; done
shot 04_after_connect; say "connect result: $CONN"; say "  connect screen text: $(screentext "$OUT/cur.xml" | cut -c1-700)"
adb shell input keyevent 4; sleep 2; shot 05_home_connected
[ "$CONN" = connected ] || { say "ABORT: the key did not connect, so no cloud scan can run"; say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"; exit 0; }

mapfile -t PH < <(ls /tmp/photos/*.jpg 2>/dev/null | sort); NP=${#PH[@]}; say "photos available: $NP"
printf "lang\tphoto\tresult\tseconds\n" > "$OUT/keyed_results.txt"
IDX=0
for entry in ${KEYED_LANGS:-ar:ar he:he ko:ko zh:zh-CN ja:ja de:de hi:hi fr:fr es:es pt:pt}; do
  L=${entry%%:*}; TAG=${entry#*:}
  say "===== $L ($TAG) ====="
  f=${PH[$((IDX % NP))]}; base=$(basename "$f" .jpg); IDX=$((IDX+1)); new="gk_${L}_$base"
  strip_push "$f" "$new"
  adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales "$TAG" >/dev/null 2>&1
  launch 18; OV0=$(overflow)
  capture ${L}_home; verify ${L}_home $L 1.0 navHome navGarden gallery
  tap "$(key $L gallery)" || { say "  gallery not found"; continue; }
  sleep 5; dump cur
  XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"; say "  picked thumbnail ($base)"
  T2=$(date +%s); RES=$(wait_result)
  if [ "$RES" = error ]; then say "  scan error (maybe rate limit): $(screentext "$OUT/cur.xml" | cut -c1-300)"; sleep 45
    if tap "$(key $L tryAgain)"; then RES=$(wait_result); say "  after retry: $RES"; fi; fi
  SECS=$(( $(date +%s) - T2 )); say "  $L: $base -> $RES after ${SECS}s"
  printf "%s\t%s\t%s\t%s\n" "$L" "$base" "$RES" "$SECS" >> "$OUT/keyed_results.txt"
  capture_scroll ${L}_result
  if [ "$RES" = ok ]; then
    verify ${L}_result $L 0.6 saveToGarden suggestedCare keepHealthy aiMayBeWrong
    for s in a b c; do screentext "$OUT/${L}_result_$s.xml" ; done > "$OUT/${L}_result_text.txt"
    say "  result text: $(head -c 1500 "$OUT/${L}_result_text.txt")"
    say "  AI text language: $(script_ratio $L "$OUT/${L}_result_text.txt")"
    for k in 1 2 3 4 5 6; do dump cur; python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$(key $L saveToGarden)" >/dev/null 2>&1 && break; adb shell input swipe 540 1900 540 700 500; sleep 1; done
    if tap "$(key $L saveToGarden)"; then sleep 9; leave_ad; capture ${L}_saved; verify ${L}_saved $L 0.5 inYourGardenOpen; fi
    adb shell input keyevent 4; sleep 3; leave_ad; ensure_app
    tap "$(key $L scansTab)"; sleep 2; capture ${L}_scans; verify ${L}_scans $L 0.6 scansTab
  else adb shell input keyevent 4; sleep 2; fi
  say "  overflow lines in $L: $(( $(overflow) - OV0 ))"
  sleep 20   # pacing for the free tier
done

# ---- Repeat scan: the same photo again in Portuguese, at 200% text size ----
# The answer should come from the saved answer (no new request, a few seconds), and the result
# screen is checked for overflow at the largest text size.
say "===== repeat scan: same photo, pt, font scale 2.0 ====="
USAGE0=$(adb logcat -d -s flutter | grep -c "AI usage")
HIT0=$(adb logcat -d -s flutter | grep -c "saved answer (no request)")
f=${PH[$(( (IDX-1) % NP ))]}; base=$(basename "$f" .jpg); strip_push "$f" "gk_repeat_$base"
adb shell settings put system font_scale 2.0
adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales pt >/dev/null 2>&1
launch 18; OV0=$(overflow); L=pt
if tap "$(key pt gallery)"; then
  sleep 5; dump cur
  XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"
  T2=$(date +%s); RES=$(wait_result); SECS=$(( $(date +%s) - T2 ))
  say "  repeat scan ($base) -> $RES after ${SECS}s"
  capture_scroll pt_repeat_large
  USAGE1=$(adb logcat -d -s flutter | grep -c "AI usage"); HIT1=$(adb logcat -d -s flutter | grep -c "saved answer (no request)")
  say "  AI calls made by the repeat scan: $((USAGE1-USAGE0))"; say "  saved-answer hits: $((HIT1-HIT0))"
  if [ "$RES" = ok ] && [ $((USAGE1-USAGE0)) -eq 0 ] && [ $((HIT1-HIT0)) -ge 1 ]; then say "PASS: repeat scan answered from the saved answer"; PASSES=$((PASSES+1)); else say "FAIL: repeat scan was not answered from the saved answer"; FAILS=$((FAILS+1)); fi
  say "  result text at 200%: $(for x in a b c; do screentext "$OUT/pt_repeat_large_$x.xml"; done | head -c 900)"
  OVN=$(( $(overflow) - OV0 )); say "  overflow lines at 200% text: $OVN"
  if [ "$OVN" -eq 0 ]; then say "PASS: scan result at 200% text has no overflow"; PASSES=$((PASSES+1)); else say "FAIL: overflow on the scan result at 200% text"; FAILS=$((FAILS+1)); fi
  adb logcat -d -s flutter | grep "Confidence check" | sed 's/^.*flutter *: *//' | cut -c1-200 | while read -r l; do say "  $l"; done
else say "  gallery not found for the repeat scan"; fi
adb shell input keyevent 4; sleep 2
adb shell settings put system font_scale 1.0

# ---- Doctor on a saved plant (English and Arabic) ----
for entry in en:en ar:ar; do
  L=${entry%%:*}; TAG=${entry#*:}; say "===== Doctor ($L) ====="
  f=${PH[$((IDX % NP))]}; base=$(basename "$f" .jpg); IDX=$((IDX+1)); new="gd_${L}_$base"; strip_push "$f" "$new"
  adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales "$TAG" >/dev/null 2>&1; launch 18
  tap "$(key $L navGarden)"; sleep 2; tap "$(key $L plantsTab)"; sleep 2
  PIECE=$(python3 - "$(key $L openPlantLabel)" <<'PYX'
import sys; p=[x.strip(" ,.:،") for x in sys.argv[1].split("{name}")]; print(max(p,key=len))
PYX
)
  tap "$PIECE" || { say "  no plant card found"; continue; }; sleep 3; shot ${L}_d1_plant
  for k in 1 2 3 4 5 6; do dump cur; python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$(key $L checkHealth)" >/dev/null 2>&1 && break; adb shell input swipe 540 1900 540 700 500; sleep 1; done
  tap "$(key $L checkHealth)" || { say "  Check health button not found"; continue; }; sleep 4; shot ${L}_d2_camera
  tap "$(key $L chooseFromGallery)" || say "  gallery button on camera not found"; sleep 5; dump cur
  XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"
  T2=$(date +%s); RES=$(wait_result); say "  Doctor $L: $base -> $RES after $(( $(date +%s) - T2 ))s"
  capture_scroll ${L}_d3_result
  if [ "$RES" = ok ]; then
    for s in a b c; do screentext "$OUT/${L}_d3_result_$s.xml"; done > "$OUT/${L}_d3_text.txt"
    say "  Doctor result text: $(head -c 1500 "$OUT/${L}_d3_text.txt")"; say "  AI text language: $(script_ratio $L "$OUT/${L}_d3_text.txt")"
    verify ${L}_d3_result $L 0.6 suggestedCare keepHealthy aiMayBeWrong
  fi
  adb shell input keyevent 4; sleep 3; leave_ad; ensure_app; capture_scroll ${L}_d4_plant_after; verify ${L}_d4_plant_after $L 0.4 doctorTitle checkHealth
  sleep 20
done
adb logcat -d -s flutter | grep "AI usage" | sed 's/^.*AI usage/AI usage/' > "$OUT/ai_usage.txt"
say "AI usage lines (one per model call): $(grep -c . "$OUT/ai_usage.txt")"
python3 - "$OUT/ai_usage.txt" <<'PYX' | while read -r l; do say "  $l"; done
import re,sys
rows=[dict(re.findall(r"(\w+)=(\S+)",l)) for l in open(sys.argv[1],encoding="utf8",errors="replace")]
def num(v):
    try: return int(v)
    except: return None
if not rows: print("no usage lines found")
else:
    th=[num(r.get("thoughts")) for r in rows if num(r.get("thoughts")) is not None]
    out=[num(r.get("output")) for r in rows if num(r.get("output")) is not None]
    fin={}
    for r in rows: fin[r.get("finish","?")]=fin.get(r.get("finish","?"),0)+1
    print("calls=%d finish reasons=%s"%(len(rows),fin))
    if out: print("output tokens: min=%d max=%d"%(min(out),max(out)))
    if th: print("thinking tokens: min=%d max=%d avg=%d"%(min(th),max(th),sum(th)//len(th)))
PYX
adb logcat -d -s flutter | grep -i -B2 -A40 "overflowed by" | cut -c1-220 > "$OUT/overflow.txt"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1
say "overflow lines total: $(overflow)"; say "error lines: $(grep -c . "$OUT/errors.txt")"; say "GrowLog-related error lines: $(grep -ciE 'growlog|flutter' "$OUT/errors.txt")"
say "key leaked into report files: $(grep -l "$KEYV" "$OUT"/* 2>/dev/null | wc -l)"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
