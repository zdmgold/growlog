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
dump(){ local t; for t in 1 2 3 4 5 6; do adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb pull /sdcard/ui.xml "$OUT/$1.xml" >/dev/null 2>&1; [ "$(grep -o "<node" "$OUT/$1.xml" 2>/dev/null | wc -l)" -ge 5 ] && break; sleep 2; done; }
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
focused(){ adb shell dumpsys window 2>/dev/null | grep -E "mCurrentFocus" | head -1; }
# The ad runs inside the app's own process, so window focus cannot tell. Its Close button can.
in_ad(){ dump cur; grep -qE '(text|content-desc)="Close"' "$OUT/cur.xml" && ! grep -qi "ad-free" "$OUT/cur.xml"; }
adtext(){ dump cur; screentext "$OUT/cur.xml" | tr 'A-Z' 'a-z'; }
banner_visible(){ adtext | grep -q "test ad"; }
OFFER="watch 2 videos for half an hour ad-free"
secs(){ date +%s; }
# Close a full-screen ad: tap Close when it is on screen, otherwise Back, until the app is in front again.
close_ad(){ local t; for t in $(seq 1 16); do if ! in_ad; then return 0; fi; dump cur
  if python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Close" >/dev/null 2>&1; then XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Close"); set -- $XY; adb shell input tap "$1" "$2"; else adb shell input keyevent 4; fi; sleep 5; done; in_ad && return 1 || return 0; }

say "===== a rewarded video closed early ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
for p in POST_NOTIFICATIONS CAMERA RECORD_AUDIO; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
launch 30
H=$(adtext); echo "$H" | grep -q "$OFFER"; chk "Home shows the first offer card" $?
tap "Watch" || say "  Watch not found"; sleep 2
shot c1_video_start; dump cur; say "  video screen: $(screentext "$OUT/cur.xml" | cut -c1-300)"
! grep -q "$PKG:id\|Open camera" "$OUT/cur.xml"; chk "the video is on screen" $?
closeish(){ python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
ns=list(ET.parse(sys.argv[1]).getroot().iter("node"))
def lab(n): return (n.get("text") or n.get("content-desc") or "").strip().lower()
# the confirmation's button first, then any close control
for want in (lambda l: l in ("close video","close ad"), lambda l: l.startswith(("close","skip"))):
    for n in ns:
        if want(lab(n)):
            l,t,r,b=map(int,re.findall(r"\d+",n.get("bounds"))); print((l+r)//2,(t+b)//2); sys.exit(0)
sys.exit(1)
PYX
}
XY=$(closeish) && { set -- $XY; say "  tapping a close control at $1 $2"; adb shell input tap "$1" "$2"; } || { say "  no close control yet: Back"; adb shell input keyevent 4; }
sleep 2; shot c2_after_close_tap; dump cur; say "  then: $(screentext "$OUT/cur.xml" | cut -c1-300)"
XY=$(closeish) && { set -- $XY; adb shell input tap "$1" "$2"; sleep 3; }
shot c3_back_in_app; T=$(adtext); say "  app: $(echo "$T" | cut -c1-260)"
echo "$T" | grep -q "open camera"; chk "back in the app" $?
echo "$T" | grep -q "1 of 2 videos watched\|ad-free until"; [ $? -ne 0 ]; chk "a video closed early counts for nothing" $?
adb logcat -d -s flutter | grep -i -B2 -A40 "overflowed by" | cut -c1-220 > "$OUT/overflow.txt"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1
adb logcat -d -s flutter | grep -iE "Interstitial|Rewarded|reload attempt" | sed 's/^.*flutter *: *//' | cut -c1-200 | tail -20 > "$OUT/ad_log.txt"
say "overflow lines total: $(overflow)"; say "GrowLog-related error lines: $(grep -ciE 'growlog|flutter' "$OUT/errors.txt")"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
