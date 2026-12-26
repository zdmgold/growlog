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
scrollup(){ adb shell input swipe 540 700 540 1800 300; sleep 1; }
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


# ---- Multi-provider switching: connect Groq, then Gemini; Saved marker, Use this without a request, restart, both Remove key paths ----
GROQ_K="${GROQ_TEST_KEY:-}"; GEM_K="${GEMINI_TEST_KEY:-}"; KEYV=""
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
chk(){ # name condition-exit-code
  if [ "$2" = 0 ]; then say "PASS: $1"; PASSES=$((PASSES+1)); else say "FAIL: $1"; FAILS=$((FAILS+1)); fi; }
txt(){ dump cur; screentext "$OUT/cur.xml"; }
tapkeyfield(){ dump cur
  XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    d=(n.get("content-desc") or n.get("text") or "")
    if d.strip()=="Show key":
        l,t,r,b=map(int,re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]",n.get("bounds")).groups()); print(max(l-260,60),(t+b)//2); break
PYX
) || true
  if [ -n "$XY" ]; then set -- $XY; adb shell input tap "$1" "$2"; sleep 1; return 0; fi; return 1; }
connect_tile(){ # tile-label key expected-text
  KEYV=$2; tap "$1" || { say "  tile not found: $1"; return 1; }; sleep 2
  tapkeyfield || say "  key field not found"
  type_key || say "  WARNING: the field never held the whole key"
  adb shell input keyevent 66; sleep 3
  local k t
  for k in $(seq 1 40); do sleep 5; t=$(txt)
    echo "$t" | grep -q "$3" && return 0
    echo "$t" | grep -qiE "not accepted|went wrong|could not|limit|empty answer|no usable|busy" && { say "  connect problem for $1: $(echo "$t" | cut -c1-300)"; return 1; }
  done; return 1; }


L=en
adtext(){ dump cur; screentext "$OUT/cur.xml"; }
lc(){ tr 'A-Z' 'a-z'; }
notif_dialog(){ dump cur; grep -qi "send you notifications\|allow notifications" "$OUT/cur.xml"; }
has_t(){ adtext | lc | grep -q "$(echo "$1" | lc)"; }

say "===== fresh install, nothing granted ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
adb shell pm revoke $PKG android.permission.POST_NOTIFICATIONS >/dev/null 2>&1
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
launch 24
notif_dialog; [ $? -ne 0 ]; chk "no notification question at launch" $?
shot p01_launch
has_t "Scan a plant"; chk "the Home screen is the first thing shown" $?

say "===== notification question at the first reminder, refused twice, then the hint ====="
add_plant(){ # name
  tap "Garden"; tap "Plants"; tap "Add plant" "Add Plant" "Add new plant"; sleep 2
  scrollup; scrollup; scrollup; scrollup
  dump cur; XY=$(python3 .github/scripts/ui_edit.py "$OUT/cur.xml" 0) && { set -- $XY; adb shell input tap "$1" "$2"; sleep 1; }
  adb shell input keyevent KEYCODE_MOVE_END; for k in $(seq 1 30); do echo "input keyevent 67"; done | adb shell >/dev/null 2>&1
  adb shell input text "Fern"; sleep 1; adb shell input keyevent 4; sleep 1
  tap "Maidenhair fern"; sleep 1; scrolldn; scrolldn; scrolldn
  for t in 1 2 3; do tap "Save Plant" && break; scrolldn; sleep 2; done; }
deny(){ # taps Don't allow on the system dialog
  local k XY
  for k in 1 2 3 4 5 6; do dump cur; XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    if "permission_deny" in n.get("resource-id",""):
        l,t,r,b=map(int,re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]",n.get("bounds")).groups()); print((l+r)//2,(t+b)//2); break
PYX
); [ -n "$XY" ] && { set -- $XY; adb shell input tap "$1" "$2"; sleep 2; return 0; }; sleep 2; done; return 1; }
hint(){ # check name, screenshot
  local H=1 k
  for k in 1 2 3 4 5 6; do dump cur; grep -q "Reminders are off" "$OUT/cur.xml" && { H=0; break; }; sleep 1; done
  XY=""; [ $H = 0 ] && XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Open settings")
  shot "$2"; [ -n "$XY" ] && { set -- "$1" $XY; adb shell input tap "$2" "$3"; }
  chk "$1" $H; }
add_plant; sleep 3; shot n1_first_save
deny; chk "first reminder: the question appears (refused)" $?
hint "first refusal: the 'Reminders are off' line appears" n2_hint
sleep 4; shot n3_settings; F=$(adb shell dumpsys activity activities | grep -m1 -iE "ResumedActivity"); say "  focused after Open settings: $F"
echo "$F" | grep -qi "settings"; chk "'Open settings' opens the phone's settings" $?
adb shell input keyevent 4; sleep 2; launch 6; sleep 8
add_plant; sleep 3
deny; chk "second reminder: the question appears again (refused)" $?
sleep 4
adb shell am force-stop $PKG; sleep 2; launch 15
add_plant; sleep 1
hint "after two refusals and a restart: the line appears again" n4_hint
adb shell input keyevent 4; sleep 2; launch 6

adb shell am force-stop $PKG; sleep 2; launch 18
say "===== Paul with no key ====="
tap "Ask Paul" || say "  Ask Paul not found"; sleep 4
shot p02_paul
T=$(adtext | lc); say "  paul: $(echo "$T" | cut -c1-300)"
echo "$T" | grep -q "works offline"; chk "under Paul's name it says 'Works offline'" $?
echo "$T" | grep -q "not connected"; [ $? -ne 0 ]; chk "no 'Not connected'" $?
echo "$T" | grep -q "chat needs an ai connection"; [ $? -ne 0 ]; chk "no 'Chat needs an AI connection' banner" $?
echo "$T" | grep -q "connect ai to chat"; [ $? -ne 0 ]; chk "no greyed 'Connect AI to chat' field" $?
echo "$T" | grep -q "use my own ai key"; chk "the 'Use my own AI key' button is there" $?
echo "$T" | grep -q "check a plant problem"; chk "the 'Check a plant problem' button is there" $?
echo "$T" | grep -q "choose a plant"; chk "the 'Choose a plant' chip is there" $?
for q in "How often should I water it" "How often should I feed it" "Does it need more light" "Why are the leaves turning yellow" "When should I repot it"; do echo "$T" | grep -q "$(echo "$q" | lc)"; chk "question chip: $q" $?; done

say "===== answers ====="
tap "How often should I water it" || say "  water chip not found"; sleep 2
has_t "Choose a plant first and I will use its care guide"; chk "water with no plant asks for a plant" $?
tap "Choose a plant" ; sleep 2
dump cur; XY=$(python3 .github/scripts/ui_edit.py "$OUT/cur.xml" 0) && { set -- $XY; adb shell input tap "$1" "$2"; sleep 1; }
adb shell input text "monstera"; sleep 2; shot p03_picker
tap "Swiss cheese plant" || tap "Monstera deliciosa" || say "  search result not found"; sleep 3
has_t "water about every 7 days"; WA=$?; [ $WA -eq 0 ] || { has_t "water about every"; WA=$?; }
shot p04_after_pick
tap "How often should I water it" || say "  water chip not found (2)"; sleep 2
adtext | lc | grep -q "water about every [0-9]* days to start with"; chk "water answer uses the care guide interval" $?
tap "How often should I feed it" || say "  feed chip not found"; sleep 2
adtext | lc | grep -q "feed about every [0-9]* days to start with"; chk "feed answer uses the care guide interval" $?
tap "Does it need more light" || say "  light chip not found"; sleep 2
adtext | lc | grep -q "does best in"; chk "light answer names the light level" $?
adtext | lc | grep -q "too little light"; chk "light answer offers the 'Too little light' card" $?
shot p05_light
tap "When should I repot it" || say "  repot chip not found"; sleep 2
adtext | lc | grep -q "roots circle the pot"; chk "repot answer explains root-bound" $?
shot p06_repot
T=$(adtext | lc); echo "$T" | grep -q "root-bound\|root bound\|rootbound"; chk "repot answer offers the Root-bound card" $?
tap "Root-bound" || tap "Root bound" || say "  root-bound button not found"; sleep 3
shot p07_rootbound_card
adtext | lc | grep -q "what to do\|check first\|prevent"; chk "the Root-bound card opens with its guidance" $?
adb shell input keyevent 4; sleep 2
tap "Why are the leaves turning yellow" || say "  yellow chip not found"; sleep 2
tap "Open the symptom checker" || say "  open checker not found"; sleep 3
shot p08_checker
adtext | lc | grep -q "symptom\|where"; chk "the symptom checker opens from Paul" $?
adb shell input keyevent 4; sleep 2; adb shell input keyevent 4; sleep 2

say "===== Paul in the other languages ====="
paul_swipe(){ adb shell input swipe 540 1350 540 500 300; sleep 1; }
paul_lang(){ # lang tag name
  adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales "$2" >/dev/null 2>&1; launch 18
  local A XY k; A=$(key $1 askPaul)
  for k in 1 2 3 4 5 6; do dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$A") && break; XY=""; scrolldn; done
  [ -n "$XY" ] && { set -- $1 $2 $3 $XY; adb shell input tap "$4" "$5"; } || say "  NOT FOUND: $A"; sleep 4
  capture "$3"; paul_swipe; dump "$3_b"; shot "$3_b"; paul_swipe; dump "$3_c"; shot "$3_c"
  verify "$3" "$1" 0.99 paulWorksOffline offUseKey offUseKeySub paulCheckProblem paulPickPlant paulStarter1 paulStarter2 paulStarter3 paulStarter4 paulStarter5
  for k in 1 2 3; do adb shell input swipe 540 700 540 1500 300; sleep 1; done
  tap "$(key $1 paulStarter1)"; sleep 2; dump "${3}_ans_a"; shot "${3}_ans"
  paul_swipe; dump "${3}_ans_b"; paul_swipe; dump "${3}_ans_c"
  verify "${3}_ans" "$1" 0.99 paulAnsNeedPlant; }
for l in es fr de pt ar hi ja ko zh he; do tag=$l; [ $l = zh ] && tag=zh-CN; paul_lang $l $tag "paul_$l"; done
say "===== 200% text ====="
adb shell settings put system font_scale 2.0
for l in de pt hi; do paul_lang $l $l "big_$l"; done
adb shell settings put system font_scale 1.0

adb logcat -d -s flutter | grep -i -B2 -A40 "overflowed by" | cut -c1-220 > "$OUT/overflow.txt"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1
say "overflow lines total: $(overflow)"; say "GrowLog-related error lines: $(grep -ciE 'growlog|flutter' "$OUT/errors.txt")"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
