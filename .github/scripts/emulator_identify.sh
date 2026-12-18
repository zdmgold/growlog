#!/usr/bin/env bash
# (helpers reused from the seeded run)
# Seeded run: 17 plants / 3 rooms / overdue and due-in-N-days care / photo sets / Doctor scans / wishlist are written into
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

say "===== download the offline model (English) ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
adb shell pm grant $PKG android.permission.POST_NOTIFICATIONS >/dev/null 2>&1
adb shell pm grant $PKG android.permission.CAMERA >/dev/null 2>&1
adb shell pm grant $PKG android.permission.RECORD_AUDIO >/dev/null 2>&1
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
launch 24
tap "Open camera" "Scan a plant"; sleep 2; shot 02_gate
tap "Use the offline model"; sleep 2; shot 03_choice
tap "Use mobile data"; sleep 6; shot 04_downloading
T0=$(date +%s); MODEL=no
for i in $(seq 1 120); do
  if adb shell run-as $PKG ls files/offline_model_v1/installed.json >/dev/null 2>&1; then MODEL=yes; say "model installed after $(( $(date +%s) - T0 ))s"; break; fi
  sleep 10
done
say "model installed: $MODEL"; adb shell run-as $PKG ls -la files/offline_model_v1 2>&1 | tee -a "$LOG" >/dev/null
sleep 5; adb shell input keyevent 4; sleep 2

mapfile -t PH < <(ls /tmp/photos/*.jpg 2>/dev/null | sort); NP=${#PH[@]}; say "photos available: $NP"
printf "lang\tphoto\tresult\tseconds\tkind\n" > "$OUT/identify_results.txt"
IDX=0
for entry in ar:ar he:he ko:ko zh:zh-CN ja:ja de:de hi:hi fr:fr es:es pt:pt; do
  L=${entry%%:*}; TAG=${entry#*:}
  say "===== $L ($TAG) ====="
  f=${PH[$((IDX % NP))]}; base=$(basename "$f" .jpg); IDX=$((IDX+1)); new="gl_${L}_$base"
  python3 - "$f" "/tmp/noexif_$new.jpg" <<'PYX'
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
  adb push "/tmp/noexif_$new.jpg" "/sdcard/Pictures/$new.jpg" >/dev/null 2>&1
  adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d "file:///sdcard/Pictures/$new.jpg" >/dev/null 2>&1; sleep 3
  adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales "$TAG" >/dev/null 2>&1
  launch 18; OV0=$(overflow)
  capture ${L}_home; verify ${L}_home $L 1.0 navHome navGarden gallery
  tap "$(key $L gallery)" || { say "  gallery not found"; continue; }
  sleep 5; shot ${L}_picker; dump cur
  XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"; say "  picked thumbnail at ($1,$2): $base"
  T2=$(date +%s); RES=timeout
  for k in $(seq 1 60); do
    sleep 4; dump cur
    if has offWhichOne || has offLooksLikeThis; then RES=guesses; break; fi
    if has offNotSure; then RES="not sure"; break; fi
    if has offWentWrong; then RES=error; break; fi
  done
  SECS=$(( $(date +%s) - T2 )); say "  $L: $base -> $RES after ${SECS}s"
  KIND=none; has offWhichOne && KIND=chooser; has offLooksLikeThis && KIND=confident
  say "  result kind: $KIND"
  capture_scroll ${L}_result
  if [ "$KIND" = chooser ]; then verify ${L}_result $L 0.8 offWhichOne offHealthNote saveToGarden
  else verify ${L}_result $L 0.8 offLooksLikeThis offSecondOpinion offHealthNote offCareTitle offCareNote saveToGarden; fi
  python3 - "$OUT/${L}_result_a.xml" <<'PYX' | tee -a "$LOG"
import re,sys,html
v=[html.unescape(x).replace("\n"," | ") for x in re.findall(r'(?:text|content-desc)="([^"]+)"',open(sys.argv[1],encoding="utf8").read()) if x.strip()]
print("  result screen text:", " || ".join(dict.fromkeys(v))[:520])
PYX
  printf "%s\t%s\t%s\t%s\t%s\n" "$L" "$base" "$RES" "$SECS" "$KIND" >> "$OUT/identify_results.txt"
  if [ "$RES" = guesses ]; then
    if [ "$KIND" = chooser ]; then
      scrollup(){ adb shell input swipe 540 600 540 2000 300; sleep 1; }; scrollup; scrollup; dump cur
      XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    d=(n.get("content-desc") or n.get("text") or "")
    if "%" in d and "\n" in d and "gclid" not in d:
        b=re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", n.get("bounds",""))
        if b:
            l,t,r,bt=map(int,b.groups()); print((l+r)//2,(t+bt)//2); break
PYX
)
      if [ -n "$XY" ]; then set -- $XY; adb shell input tap "$1" "$2"; sleep 3; say "  chooser: tapped the first candidate at ($1,$2)"; capture_scroll ${L}_chosen; verify ${L}_chosen $L 0.6 offCareTitle offCareNote offSecondOpinion saveToGarden
      else say "  chooser: no candidate card found"; fi
    fi
    NR=$(python3 .github/scripts/names_check.py "$L" "$OUT/${L}_result_"*.xml "$OUT/${L}_chosen"*.xml 2>&1); echo "$NR" >> "$LOG"
    if echo "$NR" | grep -q "RESULT PASS"; then say "PASS: ${L}_common_name"; PASSES=$((PASSES+1)); elif echo "$NR" | grep -q "RESULT FAIL"; then say "FAIL: ${L}_common_name"; FAILS=$((FAILS+1)); else say "SKIP: ${L}_common_name (no species on screen)"; fi
    for k in 1 2 3 4 5 6; do dump cur; python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$(key $L saveToGarden)" >/dev/null 2>&1 && break; adb shell input swipe 540 1900 540 700 500; sleep 1; done
    if tap "$(key $L saveToGarden)"; then sleep 9; leave_ad; capture ${L}_saved; verify ${L}_saved $L 1.0 navHome navGarden   # saving returns to Home; the alarms count below proves the save
      [ "$IDX" = 1 ] && { say "  alarms mentioning the app after the first save: $(adb shell dumpsys alarm 2>/dev/null | grep -c "$PKG")"; }
    fi
    adb shell input keyevent 4; sleep 5; leave_ad; sleep 3; leave_ad; ensure_app
    tap "$(key $L scansTab)"; sleep 2; capture ${L}_scans; verify ${L}_scans $L 0.6 scansTab scanOnDevice
  else adb shell input keyevent 4; sleep 2; fi
  say "  overflow lines in $L: $(( $(overflow) - OV0 ))"
done
adb logcat -d -s flutter | grep -i -B2 -A40 "overflowed by" | cut -c1-220 > "$OUT/overflow.txt"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1
say "overflow lines total: $(overflow)"; say "error lines: $(grep -c . "$OUT/errors.txt")"; say "GrowLog-related error lines: $(grep -ciE 'growlog|flutter' "$OUT/errors.txt")"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
