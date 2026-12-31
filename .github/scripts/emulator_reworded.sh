#!/usr/bin/env bash
# Screens in every language: Home, Plant Page, Add Plant, Schedule and a full Symptom Checker run to a result.
# One plant is created in English, then each language is switched in turn. Each screen is checked for the expected
# localized text (from the ARB files and the symptom overlay files), English leaks, and overflow.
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
_dump_raw(){ local t; for t in 1 2 3; do adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1 && break; sleep 2; done; adb pull /sdcard/ui.xml "$OUT/$1.xml" >/dev/null 2>&1; }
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
allow_dialog(){ dump cur; if grep -q "send you notifications" "$OUT/cur.xml" 2>/dev/null; then XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Allow") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 2; say "  (notification dialog: tapped Allow)"; }; fi; }
tap(){ ensure_app; allow_dialog; dump cur; local XY; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$@") || { say "  NOT FOUND: $*"; NOTFOUND=$((NOTFOUND+1)); return 1; }; set -- $XY; adb shell input tap "$1" "$2"; sleep 2; return 0; }
scrolldn(){ adb shell input swipe 540 1700 540 600 300; sleep 1; }
scrollup(){ adb shell input swipe 540 600 540 2000 300; sleep 1; }
key(){ python3 $SC key "$1" "$2"; }
lid(){ python3 $SC labelid "$1" "$2"; }
overflow(){ adb logcat -d -s flutter | grep -c "overflowed"; }
capture(){ ensure_app; allow_dialog; dump "$1_a"; shot "$1_a"; }
capture_scroll(){ capture "$1"; scrolldn; dump "$1_b"; shot "$1_b"; scrolldn; dump "$1_c"; shot "$1_c"; }
verify(){ # name lang ratio items...
  local name=$1 l=$2 r=$3; shift 3; local xs=""; for s in a b c; do [ -f "$OUT/${name}_$s.xml" ] && xs="$xs,$OUT/${name}_$s.xml"; done; xs=${xs#,}
  local R; R=$(python3 $SC check "$l" "$r" "$xs" "$@"); echo "$R" | sed 's/^/  /' >> "$LOG"
  if echo "$R" | grep -q "RESULT PASS"; then say "PASS: $name"; PASSES=$((PASSES+1)); else say "FAIL: $name"; FAILS=$((FAILS+1)); echo "$R" | grep -E "MISSING|LEAK|found" | head -8 | sed 's/^/     /' | tee -a "$LOG" >/dev/null; fi; }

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

# The sentences reworded after the back-translation review, each opened on screen in its language.
cat > /tmp/want.py <<'PY'
import json,re,sys,xml.etree.ElementTree as ET
def norm(t): return re.sub(r"\s+"," ",t.replace("**","")).strip()
if sys.argv[1]=="key":
    s=json.load(open(f"lib/l10n/app_{sys.argv[2]}.arb"))[sys.argv[3]]
    for kv in sys.argv[4:]:
        k,v=kv.split("=",1)
        if v.startswith("@"): v=json.load(open(f"lib/l10n/app_{sys.argv[2]}.arb"))[v[1:]]
        s=s.replace("{"+k+"}",v)
    print(norm(s))
elif sys.argv[1]=="step":
    print(norm(json.load(open(f"assets/care/symptoms_{sys.argv[2]}.json"))["problems"]["powdery_mildew"]["steps"][3]))
else:
    all=" ".join((n.get("text") or "")+" "+(n.get("content-desc") or "") for n in ET.parse(sys.argv[2]).getroot().iter("node"))
    sys.exit(0 if norm(sys.argv[3]) in norm(all) else 1)
PY
w(){ python3 /tmp/want.py key "$@"; }
# name, text: pass when the text is on screen, scrolling down up to 4 times
on(){ local k; for k in 1 2 3 4 5; do dump cur; if python3 /tmp/want.py has "$OUT/cur.xml" "$2"; then say "PASS: $1"; PASSES=$((PASSES+1)); shot "$1"; return 0; fi; [ $k -lt 5 ] && scrolldn; done
  say "FAIL: $1  wanted: $2"; FAILS=$((FAILS+1)); shot "FAIL_$1"; return 1; }
setlang(){ local tag=$1; [ $1 = zh ] && tag=zh-CN; adb shell am force-stop $PKG; adb shell cmd locale set-app-locales $PKG --locales $tag >/dev/null 2>&1; launch 20; }
back(){ adb shell input keyevent 4; sleep 2; }
field(){ local XY; dump cur; XY=$(python3 .github/scripts/ui_edit.py "$OUT/cur.xml" $1) && { set -- $XY "$2"; adb shell input tap "$1" "$2"; sleep 1; adb shell input text "$3"; sleep 1; adb shell input keyevent 4; sleep 1; }; }
LANGS="es fr de pt ar hi ja ko he zh"

say "===== A: empty app ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
for p in POST_NOTIFICATIONS CAMERA; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done
for L in $LANGS; do say "== $L"; setlang $L
  on ${L}_empty_home "$(w $L statusEmptyGarden)"
  tap "$(key $L scansTab)"; sleep 2; on ${L}_empty_scans "$(w $L noScansMessage)"
  tap "$(key $L navGarden)"; sleep 2; tap "$(key $L addPlant)" "$(key $L navAddPlant)"; sleep 2
  field 1 zzzz; on ${L}_no_species "$(w $L noSpeciesMatch)"; back; back
  tap "$(key $L scansTab)"; sleep 2; scrollup; tap "$(key $L symptomCheckerTitle)"; sleep 2
  for t in 1 2 3; do tap "$(lid $L leaves)" && break; scrolldn; done; tap "$(key $L symptomNext)"; sleep 2
  for t in 1 2 3 4; do tap "$(lid $L white_powder)" && break; scrolldn; done
  for n in 1 2 3; do tap "$(key $L symptomNext)"; sleep 2; done; tap "$(key $L symptomSeeResults)"; sleep 3
  STEP=$(python3 /tmp/want.py step $L); dump cur
  python3 /tmp/want.py has "$OUT/cur.xml" "$STEP" || tap "$(python3 -c "import json;print(json.load(open('assets/care/symptoms_$L.json'))['problems']['powdery_mildew']['name'])")"
  on ${L}_powdery_step "$STEP"; back; back; back; back
done

say "===== B: with one plant ====="
setlang en
tap "Garden"; tap "Plants"; tap "Add plant" "Add Plant"; sleep 2; scrollup; scrollup
field 0 Fern; tap "Maidenhair fern"; sleep 1; scrolldn; scrolldn; scrolldn; for t in 1 2 3; do tap "Save Plant" && break; scrolldn; done; sleep 4
for L in $LANGS; do say "== $L"; setlang $L
  [ $L = ko ] && on ko_home_with_plant "$(w ko heroSubWithPlants)"
  tap "$(key $L navGarden)"; sleep 2; for t in 1 2 3; do tap "Fern" && break; scrolldn; done; sleep 3
  case $L in es|fr|pt|he|hi)
    DONE=$(w $L markCareDone careType=@careNounWater); on ${L}_done_label "$DONE" && { tap "$DONE"; sleep 2; on ${L}_logged "$(w $L careLoggedSnackbar careType=@careNounWater plantName=Fern)"; };; esac
  case $L in ar) scrollup; scrollup; scrollup; tap "$(key $L moreOptions)"; sleep 2; tap "$(key $L delete)"; sleep 2; on ar_delete_warning "$(w ar deletePlantMessage plantName=Fern)"; tap "$(key $L cancel)";; esac
  case $L in ko) scrollup; scrollup; scrollup; tap "$(key $L moreOptions)"; sleep 2; tap "$(key $L askPaulAboutPlant)"; sleep 3; on ko_paul_greeting "$(w ko paulGreetingPlant name=Fern)";; esac
done

say "===== C: Paul with photos, downloaded model ====="
ALOE=$(ls /tmp/photos/*Aloe* | head -1); BIKE=$(ls /tmp/photos/thing_* | head -1)
open_paul(){ setlang $1; local k XY; for k in 1 2 3 4; do dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$(key $1 askPaul)") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 4; return 0; }; scrolldn; done; say "  Paul not found"; }
gallery(){ local XY; tap "$(key $1 chooseFromGallery)"; sleep 5; dump cur; XY=$(pick_first_thumb "$OUT/cur.xml") || XY="180 1580"; set -- $XY; adb shell input tap "$1" "$2"; sleep 4; }
open_paul en; tap "Add a photo"; sleep 2; tap "Use the offline model"; sleep 2; tap "Use mobile data"
for i in $(seq 1 90); do adb shell run-as $PKG ls files/offline_model_v1/installed.json >/dev/null 2>&1 && break; sleep 10; done; say "  model installed"
for L in $LANGS; do say "== $L"
  strip_push "$BIKE" "bike_$L"; open_paul $L; tap "$(key $L addAPhoto)"; sleep 4; gallery $L; sleep 45
  on ${L}_not_sure "$(w $L offNotSureHint)"
  strip_push "$ALOE" "aloe_$L"; open_paul $L; tap "$(key $L addAPhoto)"; sleep 4; gallery $L; sleep 45
  on ${L}_care_water "$(w $L offCareWater days=14)"
  tap "$(key $L paulStarter3)"; sleep 3; NAME=$(python3 -c "import json;n=json.load(open('assets/care/common_names.json'))['names'];d=n.get('$L') or {k:v.get('$L') for k,v in n.items()};print(d.get('Aloe vera') or 'Aloe vera')")
  case $L in he) on he_light "$(w he paulAnsLightDirect name="$NAME")" || on he_light_bright "$(w he paulAnsLightBright name="$NAME")";; ar) open_paul ar; on ar_repot_tip "$(w ar paulStarter4)";; esac
done

say "===== D: reminders refused (pt), one video watched (hi) ====="
adb shell pm revoke $PKG android.permission.POST_NOTIFICATIONS >/dev/null 2>&1; setlang pt
tap "$(key pt navGarden)"; sleep 2; tap "$(key pt addPlant)" "$(key pt navAddPlant)"; sleep 2; field 0 Rosa; scrolldn; scrolldn; scrolldn; tap "$(key pt savePlant)"; sleep 4
dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Don’t allow" "Don't allow") && { set -- $XY; adb shell input tap "$1" "$2"; }; sleep 3
on pt_reminders_off "$(w pt remindersOffHint)"
setlang hi; for t in 1 2 3; do tap "$(key hi rewardWatch)" && break; scrolldn; done; sleep 90
dump cur; python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Close" >/dev/null 2>&1 && tap "Close"; sleep 3
on hi_video_progress "$(w hi rewardProgress n=1)"

adb logcat -d -s flutter | grep -i -B1 -A6 "overflowed" | cut -c1-200 > "$OUT/overflow.txt"
say "overflow lines total: $(overflow)"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
