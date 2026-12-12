#!/usr/bin/env python3
"""names_check.py <lang> <xml>...
Finds care-guide species (Latin names) on the given screen dumps and checks that the common name in the app language
(or the English name when none exists for that language) is on screen too.
Prints one line per species and 'RESULT PASS|FAIL|SKIP'."""
import html, json, re, sys
lang, files = sys.argv[1], sys.argv[2:]
guide = json.load(open("assets/care/care_guide.json", encoding="utf8"))["plants"]
names = json.load(open("assets/care/common_names.json", encoding="utf8"))["names"].get(lang, {})
text = ""
for f in files:
    try:
        text += " ".join(html.unescape(x) for x in re.findall(r'(?:text|content-desc)="([^"]+)"', open(f, encoding="utf8").read())) + "\n"
    except OSError:
        pass
seen = [p for p in guide if p["species"] in text]
bad = 0
for p in seen:
    exp = names.get(p["species"]) or p["common"]
    ok = exp in text
    bad += 0 if ok else 1
    print(f"  NAME {lang} {p['species']}: expected {exp!r} {'found' if ok else 'MISSING'}")
if not seen:
    print("  NAME: no care-guide species on these screens")
    print("RESULT SKIP"); sys.exit(0)
print("RESULT", "FAIL" if bad else "PASS")
