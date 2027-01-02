#!/usr/bin/env bash
# Proves the file clean-up on a real emulator: startup sweep and Clear All Data.
set -u
PKG=com.zdmgold.growlog
OUT=/tmp/emu; mkdir -p "$OUT"
APK=build/app/outputs/flutter-apk/app-debug.apk
LOG="$OUT/steps.txt"; : > "$LOG"
say(){ echo "$*" | tee -a "$LOG"; }
adb install -r -g "$APK" >/dev/null 2>&1
adb shell settings put global hide_error_dialogs 1
shot(){ adb exec-out screencap -p > "$OUT/$1.png"; }
_dump_raw(){ for i in 1 2 3; do adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1 && break; sleep 2; done; adb pull /sdcard/ui.xml "$OUT/$1.xml" >/dev/null 2>&1; }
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
tap(){ dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "$@") || { say "NOT FOUND: $*"; return 1; }; set -- $XY; adb shell input tap "$1" "$2"; sleep 2; return 0; }
ls_docs(){ adb shell "run-as $PKG sh -c 'ls -1 app_flutter 2>/dev/null'" | tr -d '\r'; }
U1=aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa; U2=bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb
U3=cccccccc-cccc-4ccc-8ccc-cccccccccccc; U4=dddddddd-dddd-4ddd-8ddd-dddddddddddd
make(){ adb shell "run-as $PKG sh -c 'mkdir -p app_flutter; echo x > app_flutter/$1; touch -d \"$2\" app_flutter/$1'"; }

# first launch creates the app folders and database
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep 20
adb shell am force-stop "$PKG"; sleep 2
make "plant_$U1.jpg" "2026-11-01 10:00:00"      # old orphan: must be swept
make "scan_$U2.jpg"  "2026-11-01 10:00:00"      # old orphan: must be swept
make "plant_$U3.jpg" "$(date -u '+%Y-%m-%d %H:%M:%S')"   # fresh orphan: must stay (Undo window)
make "notes_keep.txt" "2026-11-01 10:00:00"      # not an app photo name: must stay
say "before start:"; ls_docs | sed 's/^/  /' | tee -a "$LOG"
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep 25
say "after start:"; ls_docs | sed 's/^/  /' | tee -a "$LOG"
A=$(ls_docs)
echo "$A" | grep -q "plant_$U1.jpg" && say "FAIL: old orphan plant photo was kept" || say "PASS: old orphan plant photo swept"
echo "$A" | grep -q "scan_$U2.jpg"  && say "FAIL: old orphan scan photo was kept"  || say "PASS: old orphan scan photo swept"
echo "$A" | grep -q "plant_$U3.jpg" && say "PASS: fresh orphan kept (Undo window)" || say "FAIL: fresh orphan was deleted"
echo "$A" | grep -q "notes_keep.txt" && say "PASS: non-photo file untouched" || say "FAIL: non-photo file deleted"

# Clear All Data removes every app photo regardless of age
make "plant_$U4.jpg" "$(date -u '+%Y-%m-%d %H:%M:%S')"
shot 01_before_clear
dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Settings" "settings") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 2; }
adb shell input swipe 540 1700 540 600 300; sleep 1
for i in 1 2 3 4 5 6; do dump cur; grep -q "Clear All Data" "$OUT/cur.xml" && break; adb shell input swipe 540 1700 540 700 300; sleep 1; done; tap "Clear All Data" ; sleep 2; shot 02_confirm
tap "Delete" "Clear" ; sleep 4; shot 03_after_clear
say "after Clear All Data:"; ls_docs | sed 's/^/  /' | tee -a "$LOG"
B=$(ls_docs)
echo "$B" | grep -Eq "^(plant|scan)_" && say "FAIL: app photo files remain after Clear All Data" || say "PASS: no app photo files after Clear All Data"
echo "$B" | grep -q "notes_keep.txt" && say "PASS: non-photo file still untouched" || say "FAIL: non-photo file deleted by Clear All"

# ---- Storage row: temp and unused files can be seen and cleared
say "== storage row =="
adb shell am force-stop "$PKG"; sleep 2
adb shell "run-as $PKG sh -c 'mkdir -p cache; head -c 2000000 /dev/zero > cache/growlog_share_9.png'"
adb shell "run-as $PKG sh -c 'echo x > app_flutter/plant_$U4.jpg'"
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep 20
# A slow emulator can show an "isn't responding" dialog over the app; dismiss it.
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null 2>&1; tap "Wait"; sleep 2
dump cur; XY=$(python3 .github/scripts/ui_tap.py "$OUT/cur.xml" "Settings" "settings") && { set -- $XY; adb shell input tap "$1" "$2"; sleep 3; }
for i in 1 2 3; do dump cur; grep -qi "Temporary and unused files" "$OUT/cur.xml" && break; adb shell input swipe 540 1700 540 700 300; sleep 1; done
shot 04_storage_row; dump st
python3 - <<'PY'
import re
s=open('/tmp/emu/st.xml',encoding='utf8').read()
m=re.search(r'(\d+(?:\.\d+)? (?:KB|MB)) can be cleared',s)
print('storage subtitle:', m.group(0) if m else 'NOT SHOWN')
PY
grep -qi "can be cleared" "$OUT/st.xml" && say "PASS: storage row shows a size to clear" || say "FAIL: storage row shows no size"
tap "Clear" ; sleep 3; shot 05_storage_cleared
dump st2; grep -qi "Nothing to clear" "$OUT/st2.xml" && say "PASS: row says nothing left to clear" || say "FAIL: row still shows files"
adb shell "run-as $PKG sh -c 'ls cache app_flutter 2>/dev/null'" | tr -d '\r' | grep -E "growlog_share_9|plant_$U4" && say "FAIL: files remain after Clear" || say "PASS: temp file and unused photo removed by Clear"
say "free space as the plugin reported it:"; adb logcat -d | grep "StorageCheck free space" | tail -1 | sed 's/^/  /' | tee -a "$LOG"
say "free space as the system reports it:"; adb shell df -k /data | tail -1 | sed 's/^/  /' | tee -a "$LOG"
adb logcat -d -s AndroidRuntime:E flutter:E > "$OUT/errors.txt" 2>&1; say "error lines: $(grep -c . "$OUT/errors.txt")"
