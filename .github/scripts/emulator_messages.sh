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
# The emulator's launcher sometimes hangs and covers the app with a box: dismiss it and read again.
anr(){ local f="$OUT/${1:-cur}.xml" xy
  grep -q "responding" "$f" 2>/dev/null || return 0
  xy=$(python3 .github/scripts/ui_tap.py "$f" "Wait") && adb shell input tap $xy >/dev/null 2>&1
  sleep 3; _dump_raw "${1:-cur}"; }
dump(){ _dump_raw "$@"; anr "${1:-cur}"; guard_ad "${1:-cur}"; }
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


chk(){ if [ $2 -eq 0 ]; then say "PASS: $1"; PASSES=$((PASSES+1)); else say "FAIL: $1"; FAILS=$((FAILS+1)); say "     screen: $(screentext "$OUT/cur.xml" | cut -c1-400)"; fi; }
see(){ # regex: true once it is on screen (waits up to ~$2 tries)
  local k; for k in $(seq 1 ${2:-5}); do dump cur; screentext "$OUT/cur.xml" | grep -qiE "$1" && return 0; sleep 2; done; return 1; }
gone(){ dump cur; ! screentext "$OUT/cur.xml" | grep -qiE "$1"; }
send_pos(){ python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    if (n.get("content-desc") or n.get("text") or "").strip() in ("Send",):
        l,t,r,b=map(int,re.findall(r"\d+",n.get("bounds"))); print((l+r)//2,(t+b)//2); break
PYX
}
type_msg(){ local XY; dump cur; XY=$(send_pos); [ -z "$XY" ] && { say "  Send button not found"; return 1; }
  set -- $XY "$1"; adb shell input tap $(( $1 - 420 )) $2; sleep 2; adb shell input text "$(echo "$3" | sed 's/ /%s/g')"; sleep 1
  dump cur; XY=$(send_pos); set -- $XY; adb shell input tap "$1" "$2"; sleep 2; adb shell input keyevent 4; sleep 2; infront || launch 8; }
open_paul(){ local k XY A; A=$(key ${1:-en} askPaul); for k in 1 2 3 4 5 6; do dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$A") && break; XY=""; scrolldn; done
  [ -n "$XY" ] && { set -- $XY; adb shell input tap "$1" "$2"; sleep 4; return 0; }; say "  NOT FOUND: $A"; return 1; }
pick_gallery(){ # from the camera screen: its gallery button, then the newest photo
  local XY; tap "Gallery" "Choose from gallery" "Choose from Gallery"; sleep 5; dump cur; XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"; sleep 3; }
mapfile -t PH < <(ls /tmp/photos/*.jpg 2>/dev/null | sort)
ALOE=$(ls /tmp/photos/*Aloe* | head -1); ZZ=$(ls /tmp/photos/*Zamio* | head -1)
fresh(){ adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1; for p in POST_NOTIFICATIONS CAMERA; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done; adb shell cmd locale set-app-locales $PKG --locales "$1" >/dev/null 2>&1; launch 24; }


reply(){ dump cur; say "  reply: $(screentext "$OUT/cur.xml" | cut -c1-600)"; }
wait_done(){ local k; sleep 6; for k in $(seq 1 40); do dump cur; screentext "$OUT/cur.xml" | grep -qiE "$1" && break; sleep 3; done; sleep 3; }
new_chat(){ adb shell am force-stop $PKG; launch 20; open_paul; }
send_photo(){ strip_push "$1" "$2"; tap "Add a photo"; sleep 4; pick_gallery; }
SICK=$(ls /tmp/photos/sick_* | head -1); OAK=$(ls /tmp/photos/unknown_* | head -1); THING=$(ls /tmp/photos/thing_* | head -1)
ANY="Likely .*[0-9]+%|Which one is it|not sure|not a plant|No plant"


# Messages that need a wrong key, no network, a cut download, or a moved clock.
fresh(){ adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1; for p in POST_NOTIFICATIONS CAMERA; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done; adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1; launch 26; }
air(){ adb shell cmd connectivity airplane-mode $1; sleep 6; }
to_groq(){ tap "Set up plant identification" "Add your API key"; sleep 3; tap "Use my own AI key"; sleep 3; tap "Groq"; sleep 2; dump cur; }
type_key(){ local XY; dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Show key") || return 1; set -- $XY "$1"; adb shell input tap $(( $1 - 350 )) $2; sleep 1; for i in $(seq 1 60); do echo "input keyevent 67"; done | adb shell >/dev/null 2>&1; adb shell input text "$3"; sleep 1; adb shell input keyevent 66; }

say "===== wrong key, then no network ====="
fresh; to_groq; type_key gsk_thisIsNotARealKey123; see "not accepted" 10; chk "a wrong key says it was not accepted" $?; shot 01_wrong_key
air enable; type_key gsk_thisIsNotARealKey123; see "Could not reach the AI service" 20; chk "no network says the service can't be reached" $?; shot 02_no_network; air disable; sleep 8

say "===== download cut off ====="
fresh; sleep 10; open_paul; tap "Add a photo"; sleep 2; tap "Use the offline model"; sleep 2; tap "Use mobile data"; sleep 10; air enable
see "cut short|No internet|timed out|could not be reached|interrupted" 45; chk "a cut download says what happened" $?; shot 03_cut; dump cur; say "  screen: $(screentext "$OUT/cur.xml" | cut -c1-300)"; air disable; sleep 8

say "===== Doctor on a healthy plant ====="
fresh; to_groq
tap "Use my own AI key"; sleep 3; tap "Groq"; sleep 2; dump cur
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
adb shell input keyevent 66; sleep 3
CONN=timeout; for x in $(seq 1 30); do sleep 5; dump cur; grep -qE "Connected|Remove key" "$OUT/cur.xml" && { CONN=connected; break; }; done
say "connect result: $CONN"; [ "$CONN" = connected ]; chk "Groq connects" $?
adb shell am force-stop $PKG; launch 20; tap "Garden"; tap "Plants"; tap "Add plant" "Add Plant"; sleep 3
XY=$(dump cur; python3 .github/scripts/ui_edit.py "$OUT/cur.xml" 0) && { set -- $XY; adb shell input tap "$1" "$2"; sleep 1; adb shell input text Aloe; sleep 1; adb shell input keyevent 4; sleep 1; }
for t in 1 2 3; do scrolldn; tap "Save Plant" && break; done; sleep 5
ALOE=$(ls /tmp/photos/*Aloe* | head -1); strip_push "$ALOE" msg_aloe
tap "Aloe"; sleep 4; for t in 1 2 3 4; do dump cur; grep -q "Check health" "$OUT/cur.xml" && break; scrolldn; done; tap "Check health"; sleep 5; pick_gallery; sleep 40
adb shell input keyevent 4; sleep 4; for t in 1 2 3 4 5 6 7 8; do see "Looking healthy" 1 && break; scrolldn; done; see "Looking healthy" 2; chk "Doctor history shows 'Looking healthy'" $?; shot 04_healthy; dump cur; say "  screen: $(screentext "$OUT/cur.xml" | cut -c1-400)"

say "===== ad limits, with the clock near midnight ====="
# A time zone where it is late evening now: the real clock stays, so ads still load.
TZ_LATE=$(python3 - <<'PYZ'
import datetime,zoneinfo
now=datetime.datetime.now(datetime.timezone.utc)
z=[n for n in sorted(zoneinfo.available_timezones()) if "/" in n]
for n in z:
    t=now.astimezone(zoneinfo.ZoneInfo(n))
    if t.hour==23 and 35<=t.minute<=57: print(n); break
PYZ
)
adb shell settings put global auto_time_zone 0; adb shell cmd alarm set-timezone "${TZ_LATE:-Etc/GMT-12}" >/dev/null 2>&1; sleep 5; say "  zone ${TZ_LATE:-none}; device time: $(adb shell date | tr -d '\r')"
fresh
for i in $(seq 1 24); do dump cur; grep -q "short videos" "$OUT/cur.xml" && break; scrolldn; sleep 5; [ $((i % 4)) = 0 ] && launch 5; done; shot 05a_offer
watch(){ local k; for k in 1 2 3; do tap "$1" && break; scrolldn; done; sleep 75; close_ad; sleep 4; }
watch "Watch"; watch "Watch"; see "Ad-free until tomorrow" 4; chk "ad-free time past midnight says tomorrow" $?; shot 05_tomorrow
watch "Watch more"; see "tomorrow" 2; say "  tomorrow after three videos: $?"; watch "Watch more"; see "all for this hour" 5; chk "after four videos it says that's all for this hour" $?; shot 06_hour_limit; dump cur; say "  screen: $(screentext "$OUT/cur.xml" | cut -c1-300)"

say "===== pruning reminder ====="
fresh; tap "Garden"; tap "Plants"; tap "Add plant" "Add Plant"; sleep 3
XY=$(dump cur; python3 .github/scripts/ui_edit.py "$OUT/cur.xml" 0) && { set -- $XY; adb shell input tap "$1" "$2"; sleep 1; adb shell input text Rosa; sleep 1; adb shell input keyevent 4; sleep 1; }
for t in 1 2 3 4; do dump cur; grep -q "Prune" "$OUT/cur.xml" && break; scrolldn; done; dump cur; XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter("node"):
    if (n.get("content-desc") or n.get("text") or "").startswith("Prune"):
        l,t,r,b=map(int,re.findall(r"\d+",n.get("bounds"))); print(950,(t+b)//2); break
PYX
); [ -n "$XY" ] && { set -- $XY; adb shell input tap "$1" "$2"; }; sleep 2; shot 07b_prune_on; for t in 1 2 3; do scrolldn; tap "Save Plant" && break; done; sleep 8
adb root >/dev/null 2>&1; sleep 5; adb shell settings put global auto_time 0; shot 07a_before_jump; say "  alarms before the jump: $(adb shell dumpsys alarm | grep -c "$PKG")"; adb shell dumpsys alarm | grep -B2 -A3 "$PKG" | head -30 > "$OUT/alarms.txt"
Y=$(( $(adb shell date +%Y | tr -d '\r') + 1 )); adb shell "date 12012340$Y" >/dev/null 2>&1; say "  clock moved to: $(adb shell date)"
R=1; for i in $(seq 1 30); do adb shell dumpsys notification --noredact | grep -q "Time to prune" && { R=0; break; }; sleep 10; done
chk "the pruning reminder arrives with its text" $R; adb shell cmd statusbar expand-notifications; sleep 3; shot 07_prune; adb shell cmd statusbar collapse

say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
say "key in report files: $(grep -rlF "$KEYV" "$OUT" 2>/dev/null | wc -l)"
