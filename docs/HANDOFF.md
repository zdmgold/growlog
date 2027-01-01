# HANDOFF (read this first) - updated 31 Dec 2026

Repo: https://github.com/zdmgold/growlog (public now; goes private after store submission) | branch: main
Model pack repo (must stay public): https://github.com/zdmgold/growlog-models (release v1)
Website: https://growlog.zdmgold.workers.dev (/privacy /support /terms /contact). The contact email is written only on /contact.
App id com.zdmgold.growlog | Flutter 3.47.6 | Android min SDK 24 | iOS min 16

## Owner's working rules
- Works only from a phone. Do not ask the owner to do what the agent can do.
- Start "Build Android" (signed APK/AAB) ONLY when the owner says "build", and clear agreed fixes first.
- When the owner says "no code yet / still discussing", discuss only.
- Do not add features, wording or changes that were not asked for or approved.
- Verify before claiming; say plainly what was not verified.
- Translation review is done by the agent itself, one language at a time, no sub-agents.
- Access token: supplied by the owner in chat. Never store it in the repo.

## How work is done
- No Flutter in the agent sandbox; everything compiles and runs in GitHub Actions. Job logs are not readable:
  workflows publish reports to ci-report* branches.
- compile-check.yml runs on every push to main (analyze, tests, Android compile, R8; no APK).
  A manual dispatch also compiles iOS.
- Emulator checks are manual workflows (emulator-*.yml). Newest and current: paul (Paul chat), edge (photo cases),
  lang (11 languages), seeded (filled screens), reworded (single sentences), adchain (ads). Older emulator scripts
  have not been re-run since later UI changes and may need updating before their results mean anything.
- A green run status is not a pass: read steps.txt and the screenshots.
- Signing secrets: ANDROID_KEYSTORE_BASE64, ANDROID_KEYSTORE_PASSWORD, ANDROID_KEY_PASSWORD, ANDROID_KEY_ALIAS
  (GrowLog). Test keys: GROQ_TEST_KEY, GEMINI_TEST_KEY.

## What the app does
- Offline identification (BioCLIP 2 int8, first-use download) of the 107 care-guide plants; care guide; Symptom
  Checker (41 problems); save to garden; reminders; scan history.
- Own AI key (8 providers, several can be saved): cloud scan, Doctor, Paul chat with photos.
- Paul without a key: typed questions (watering, feeding, light, repotting, problems) and photos via the model.
- 11 languages. Google TEST ad units: banners, interstitials (4-minute gap), rewarded videos (2 videos = half an
  hour ad-free, then +15 minutes each, 4 per rolling hour). Consent step, iOS tracking prompt, review prompt.

## State
- Last signed APK: Build Android run 52034908817 (commit 8e72fbe, 27 Dec). It does NOT contain Paul's photo chat,
  the Groq reply-limit fix, the translation fixes or the close-button labels.
- Never run on a real iPhone. The owner has run earlier Android builds on a phone; the newest work has not been.
- Open items: docs/OUTSTANDING.md (the "Open now" section at the top).
