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

say "===== fresh install: first launch, banner, nothing for 4 minutes ====="
adb shell am force-stop $PKG; adb shell pm clear $PKG >/dev/null 2>&1
for p in POST_NOTIFICATIONS CAMERA RECORD_AUDIO; do adb shell pm grant $PKG android.permission.$p >/dev/null 2>&1; done
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
launch 24; T_LAUNCH=$(secs)
B=1; for k in $(seq 1 14); do banner_visible && { B=0; break; }; sleep 5; done
chk "the banner shows on Home after launch" $B; shot a01_home_banner
H=$(adtext); echo "$H" | grep -q "$OFFER"; chk "Home shows the first offer card ('Watch 2 videos for half an hour ad-free')" $?
say "  home text: $(echo "$H" | cut -c1-260)"

tap "$(key en navGarden)" || say "  Garden tab not found"; sleep 6
in_ad; [ $? -ne 0 ]; chk "no interstitial on a tab switch in the first 4 minutes" $?
shot a02_garden

LEFT=$(( 270 - ($(secs) - T_LAUNCH) )); [ $LEFT -gt 0 ] && { say "  waiting $LEFT s so 4 minutes have passed since the first launch"; sleep $LEFT; }

say "===== a tab switch after 4 minutes shows the interstitial ====="
tap "$(key en navSchedule)" || say "  Schedule tab not found"
AD=1; for k in $(seq 1 10); do sleep 2; in_ad && { AD=0; break; }; done
chk "the interstitial appears on a tab switch after 4 minutes" $AD
shot a03_interstitial
if [ $AD -eq 0 ]; then
  close_ad; chk "the interstitial can be closed" $?; T_CLOSED=$(secs)
  say "===== the offer chip: 4 seconds after the ad closes, for 12 seconds ====="
  CH=1; SEEN_AT=""; for k in $(seq 1 24); do if adtext | grep -q "$OFFER"; then CH=0; SEEN_AT=$(( $(secs) - T_CLOSED )); break; fi; sleep 1; done
  chk "the offer chip appears after the interstitial closes (seen ${SEEN_AT:-never} s after it closed)" $CH
  shot a04_chip
  if [ $CH -eq 0 ]; then
    [ "$SEEN_AT" -ge 2 ] && [ "$SEEN_AT" -le 12 ]; chk "the chip came about 4 seconds after the ad closed (within 2 to 12 s)" $?
    sleep 16; adtext | grep -q "$OFFER"; [ $? -ne 0 ]; chk "the chip hides itself after about 12 seconds" $?
  fi
fi

say "===== watch two videos from the Home card ====="
tap "$(key en navHome)" || true; sleep 3
tap "Watch" || say "  Watch button not found on Home"; sleep 6
VID=1; for k in $(seq 1 12); do in_ad && { VID=0; break; }; sleep 2; done
chk "tapping Watch plays a rewarded video" $VID; shot a05_video1
if [ $VID -eq 0 ]; then
  say "  watching the first video (up to 80 s)"; for k in $(seq 1 16); do sleep 5; dump cur; grep -qi "close" "$OUT/cur.xml" && break; done
  close_ad; chk "the first video can be closed" $?
  sleep 3; T=$(adtext); shot a06_after_video1; say "  after video 1: $(echo "$T" | cut -c1-300)"
  echo "$T" | grep -q "1 of 2 videos watched"; chk "after the first video the sheet shows '1 of 2 videos watched'" $?
  tap "Watch" || say "  Watch (sheet) not found"; sleep 6
  VID2=1; for k in $(seq 1 12); do in_ad && { VID2=0; break; }; sleep 2; done
  chk "the sheet's Watch plays the second video" $VID2
  if [ $VID2 -eq 0 ]; then
    for k in $(seq 1 16); do sleep 5; dump cur; grep -qi "close" "$OUT/cur.xml" && break; done
    close_ad
    T=""; for k in $(seq 1 6); do T=$(adtext); echo "$T" | grep -q "ad-free until" && break; sleep 1; done
    shot a07_after_video2; say "  after video 2: $(echo "$T" | cut -c1-300)"
    echo "$T" | grep -q "ad-free until"; chk "after the second video the message 'Ad-free until ...' shows" $?
    sleep 8
    say "===== ad-free: banners are off ====="
    BANNER=0; for k in $(seq 1 6); do banner_visible && BANNER=1; sleep 5; done
    [ $BANNER -eq 0 ]; chk "no banner while ad-free" $?
    shot a08_adfree_home
    T=$(adtext); echo "$T" | grep -q "extend and stay ad-free longer"; chk "Home shows 'Extend and stay ad-free longer' while ad-free" $?
    adb shell input tap 953 232; sleep 3
    T=$(adtext); shot a09_settings; echo "$T" | grep -q "ad-free until"; chk "the Settings tile shows 'Ad-free until ...'" $?
    adb shell input keyevent 4; sleep 2
    say "===== restart: ad-free time survives ====="
    adb shell am force-stop $PKG; launch 20
    T=$(adtext); echo "$T" | grep -q "ad-free until"; chk "after a restart Home still shows 'Ad-free until ...'" $?
    BANNER=0; for k in $(seq 1 4); do banner_visible && BANNER=1; sleep 5; done
    [ $BANNER -eq 0 ]; chk "no banner after the restart while ad-free" $?
    shot a10_after_restart

    say "===== the 7-minute extend chip, its X, and a video closed early ====="
    T_RESTART=$(secs)
    until_of(){ adtext | grep -oE "ad-free until [0-9: ]+[ap]m" | head -1; }
    UNTIL=$(until_of); say "  before: $UNTIL"
    tap "$(key en navGarden)" || say "  Garden tab not found"; sleep 3
    adtext | grep -q "extend and stay ad-free longer"; [ $? -ne 0 ]; chk "no extend chip before 7 minutes are up" $?
    wait_chip(){ local end=$(( $(secs) + $1 )); while [ $(secs) -lt $end ]; do dump cur; grep -qi "Extend and stay ad-free longer" "$OUT/cur.xml" && return 0; sleep 1; done; return 1; }
    # the unlabelled X is the clickable node to the right of the chip's Watch button
    chip_x(){ python3 - "$OUT/cur.xml" <<'PYX'
import re,sys
import xml.etree.ElementTree as ET
ns=[(n,tuple(map(int,re.findall(r"\d+",n.get("bounds","[0,0][0,0]"))))) for n in ET.parse(sys.argv[1]).getroot().iter("node")]
w=[b for n,b in ns if (n.get("content-desc") or n.get("text") or "").strip().startswith("Watch") and b[2]-b[0]<500]
if not w: sys.exit(1)
l,t,r,bt=w[-1]; y=(t+bt)/2
c=[b for n,b in ns if n.get("clickable")=="true" and b[0]>=r-5 and b[1]<y<b[3] and b[2]-b[0]<250]
if not c: sys.exit(1)
b=c[0]; print((b[0]+b[2])//2,(b[1]+b[3])//2)
PYX
}
    wait_chip 480; C=$?; S=$(secs); chk "the extend chip appears after about 7 minutes (seen $((S-T_RESTART)) s after the restart step)" $C
    if [ $C -eq 0 ]; then
      XY=$(chip_x); if [ -n "$XY" ]; then set -- $XY; adb shell input tap "$1" "$2"; shot a11_extend_chip_closed; dump cur
        G=$(( $(secs) - S )); say "  chip checked $G s after it was first seen"
        ! grep -qi "Extend and stay ad-free longer" "$OUT/cur.xml" && [ $G -lt 11 ]; chk "the chip's X closes it before its 12 seconds are up" $?
      else say "  X not found"; chk "the chip's X closes it" 1; fi
      sleep 15; wait_chip 480; C2=$?; chk "after closing it, the next chip still comes on schedule" $C2
      if [ $C2 -eq 0 ]; then
        shot a12_extend_chip_again
        tap "Watch"; VID3=1; for k in $(seq 1 8); do in_ad && { VID3=0; break; }; sleep 1; done
        adb shell input keyevent 4; sleep 2; shot a13_early_close
        dump cur; say "  after Back on the video: $(screentext "$OUT/cur.xml" | cut -c1-300)"
        for lab in "Close video" "CLOSE VIDEO" "Close Video" "Close"; do XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$lab") && { set -- $XY; adb shell input tap "$1" "$2"; break; }; done
        sleep 4; in_ad && adb shell input keyevent 4; sleep 3; shot a14_after_early_close
        tap "$(key en navHome)" >/dev/null 2>&1; sleep 3; NOW=$(until_of); say "  after closing early: $NOW"
        [ $VID3 -eq 0 ] && [ -n "$NOW" ] && [ "$NOW" = "$UNTIL" ]; chk "a video closed early adds no time" $?
      fi
    fi
  fi
fi
adb logcat -d -s flutter | grep -i -B2 -A40 "overflowed by" | cut -c1-220 > "$OUT/overflow.txt"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1
adb logcat -d -s flutter | grep -iE "Interstitial|Rewarded|reload attempt" | sed 's/^.*flutter *: *//' | cut -c1-200 | tail -20 > "$OUT/ad_log.txt"
say "overflow lines total: $(overflow)"; say "GrowLog-related error lines: $(grep -ciE 'growlog|flutter' "$OUT/errors.txt")"
say "SUMMARY pass=$PASSES fail=$FAILS notfound=$NOTFOUND"
