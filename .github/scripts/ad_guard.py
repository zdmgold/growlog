#!/usr/bin/env python3
"""ad_guard.py <ui.xml>: if the dump shows a full-screen test ad, print the centre of its Close button and exit 0; otherwise exit 1.

An interstitial runs in the app's own process and shows up in a UI dump as a WebView with a
"Close" button (text or content-desc). The app's own screens never contain a WebView, so a real
"Close" button inside the app is not mistaken for an ad."""
import re, sys
import xml.etree.ElementTree as ET
try:
    root = ET.parse(sys.argv[1]).getroot()
except Exception:
    sys.exit(1)
nodes = list(root.iter("node"))
if not any("WebView" in (n.get("class") or "") for n in nodes):
    sys.exit(1)
for n in nodes:
    if (n.get("text") or n.get("content-desc") or "").strip() == "Close":
        m = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", n.get("bounds", ""))
        if m:
            l, t, r, b = map(int, m.groups())
            print((l + r) // 2, (t + b) // 2)
            sys.exit(0)
sys.exit(1)
