#!/usr/bin/env bash
# The X on the Home ad-free card carries a screen-reader label.
set -u
PKG=com.zdmgold.growlog; OUT=/tmp/emu; mkdir -p "$OUT"; LOG="$OUT/steps.txt"; : > "$LOG"
adb install -r -g build/app/outputs/flutter-apk/app-debug.apk >/dev/null 2>&1
adb shell settings put global hide_error_dialogs 1
adb shell cmd locale set-app-locales $PKG --locales en >/dev/null 2>&1
adb shell am start -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep 40
R=FAIL
for i in 1 2 3 4 5 6 7 8; do adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null 2>&1; adb shell am start -n "$PKG/.MainActivity" >/dev/null 2>&1; sleep 5; adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb pull /sdcard/ui.xml "$OUT/home.xml" >/dev/null 2>&1
  grep -q 'half an hour ad-free' "$OUT/home.xml" && grep -q 'content-desc="Close"' "$OUT/home.xml" && { R=PASS; break; }; sleep 6; done
adb exec-out screencap -p > "$OUT/home.png"
echo "$R: the Home card's X is labelled Close" | tee -a "$LOG"
