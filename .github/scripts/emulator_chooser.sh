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


say "===== Paul's 'Which one is it?' ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1; for p in POST_NOTIFICATIONS CAMERA; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1; launch 26; open_paul; tap "Add a photo"; sleep 2; tap "Use the offline model"; sleep 2; tap "Use mobile data"
for i in $(seq 1 90); do adb shell run-as $PKG ls files/offline_model_v1/installed.json >/dev/null 2>&1 && break; sleep 10; done; say "  model installed"; sleep 6; adb shell input keyevent 4; sleep 2
FOUND=1; n=0
for f in $(ls /tmp/photos/*Epipremnum* /tmp/photos/*Monstera* /tmp/photos/*.jpg 2>/dev/null | awk '!x[$0]++'); do
  n=$((n+1)); adb shell am force-stop $PKG; launch 20; open_paul; strip_push "$f" "pick$n"; tap "Add a photo"; sleep 4; pick_gallery; for k in $(seq 1 40); do sleep 4; dump cur; grep -qE "Which one is it|Likely|not sure" "$OUT/cur.xml" && break; done
  say "  $(basename $f): $(screentext "$OUT/cur.xml" | cut -c1-260)"
  grep -q "Which one is it" "$OUT/cur.xml" && { FOUND=0; break; }
done
chk "an unsure photo asks 'Which one is it?' in the chat" $FOUND; shot 01_which_one
if [ $FOUND = 0 ]; then
  XY=$(python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
ns=list(ET.parse(sys.argv[1]).getroot().iter("node"))
lab=lambda n:(n.get("content-desc") or n.get("text") or "")
y=max(int(re.findall(r"\d+",n.get("bounds"))[3]) for n in ns if "Which one is it" in lab(n))
for n in ns:
    l,t,r,b=map(int,re.findall(r"\d+",n.get("bounds")))
    if n.get("clickable")=="true" and t>=y and lab(n) and lab(n) not in ("Send","Add a photo"):
        print((l+r)//2,(t+b)//2); break
PYX
); [ -n "$XY" ] && { set -- $XY; adb shell input tap "$1" "$2"; }; sleep 4; see "Water about every" 5; chk "tapping a choice gives that plant's care" $?; shot 02_picked; dump cur; say "  after: $(screentext "$OUT/cur.xml" | cut -c1-400)"
fi
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
