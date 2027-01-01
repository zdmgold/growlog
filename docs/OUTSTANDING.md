# Outstanding ledger

## Open now (31 Dec 2026)
Owner:
- Test a new build on a phone (camera, ads, Remove Ads purchase, reminders after restart, review popup).
- AdMob: consent message and real app and ad unit IDs (everything uses Google's test IDs).
- Play Console: upload key registration, Data safety form, listings.
- Decisions: iOS 16 minimum; model hosting; iNaturalist terms.
- App Store badge link, once there is a listing.
Needs someone else:
- Native-speaker review of translations (including two Hebrew plant terms) and of care and symptom advice.
- Gemini Doctor check (quota). Several providers never tried with a real key.
Not seen in any test:
- "Which one is it?" inside Paul's chat; a video closed before its reward; screen-reader use on a real device.
- Messages: ad-free until tomorrow, hourly limit, AI errors, interrupted download, pruning reminder, "looks healthy".
Parked:
- Onboarding slides (item 17), until real users have tried the app.

## Earlier record
The iOS tracking prompt is built. Items below are history; where they differ from "Open now", that section is current.

## Keyed comparison run
8. DONE (Groq runs 47762722386, 47993143131, 48151190965, 49030234532; Gemini run 47568497701; crosscheck run 49200806935): offline model versus own AI key
   was compared in 10 languages; results are in the sections below. Gemini Doctor was never fully exercised (free quota). Original plan: Offline model versus your own AI key. The offline-model run (BioCLIP 2 on the phone) is done first
   in all 10 languages and recorded in docs/i18n-review/README.md. When you supply a free Gemini or
   Groq key, repeat the same run with the key and compare, per language and side by side:
   - identification: species, common name, confidence, health badge;
   - the language the AI actually answers in (the scan prompt asks for the app language; never tested);
   - the Scan result structure and labels, and any English leaking into a translated screen;
   - Doctor end to end (key only; the offline model has no health check, only the Symptom Checker),
     including the entry in the plant's Doctor history and the Scans list;
   - failures, time per scan, free-tier rate limits.
   Doctor (the AI health check) cannot be verified until the key run.

## Onboarding (owner decision, 7 Dec 2026)
17. First-run onboarding slides and a "Replay onboarding" row in Settings: NOT in the app (checked in the code and history on
    7 Dec: no onboarding screen, no first-run flag; a new user lands on Home with the "Scan a plant" card and the "Set up plant
    identification" card). Owner's view: the app is straightforward and a user should understand it immediately, so nothing is
    being built now. Kept here as an open item to revisit after real users or testers try it. If it is ever built: 3 slides
    ending in the offline-model / own-key choice, and a replay row in Settings, drafted for review first.

## Found by the seeded screens run (details in docs/i18n-review/README.md)
9. DONE (ee09b40, 9 Dec 2026): reminder notifications (title and body for the 6 care types), the notification channel name and
   description, and "Unknown plant" now follow the app language (15 strings x 11 languages; reminders load the saved or phone language without a screen). The saved photo notes ("First scan", "Photo update", "Health check") are never shown on any screen, so they were left alone. Android keeps the channel name from the first time the channel was created. Not seen on a device.
10. DONE (c797ac6): duplicate Hero tags. Home and Garden both keep specimen cards alive, so the tag is now per screen (plant_home_<id>, plant_garden_<id>) and the plant page uses the tag of the card that opened it. Not seen in a run yet.
11. DONE (909ee24): the German (21 px) and French (14 px) overflow was the Doctor history tile on the plant page (health pill and date in a Row, 80 ms after the plant page opened); now a Wrap. To be confirmed by the next seeded emulator run.
12. DONE (7de970b): the care badge and the "logged" snackbar use noun forms (es "Riego atrasado", fr "Arrosage en retard", pt "Rega atrasado"); 6 strings x 11 languages, tested. Other phrases (Mark done, Log, Fewer/More days) still use the plain labels.
13. DONE (run 47067522004): offline model run in every language, 44/44 checks, see docs/i18n-review/README.md.
14. BUILT and CONFIRMED on the emulator (run 48962698970 on 0205b64: SUMMARY pass=54 fail=0 notfound=0, 0 overflow lines, 0 GrowLog error lines;
    every language's result screen showed the app-language name, or the English fallback where blank; Korean screenshot viewed). Compile check on 67d11d1: 146 tests.
    Seen in the screenshot: a candidate list can mix a local name with an English fallback (e.g. Korean 포토스 / Satin pothos / 아레카야자). Original entry: assets/care/common_names.json holds per-language common names
    for the 107 species. Coverage (names given / 107): es 95, fr 93, de 95, pt 94, ja 97, ko 86, zh 95, he 25, ar 19, hi 13. Blank where the
    developer was not confident of an established name; those fall back to the English name. Used in the offline result tiles, Save to garden
    (plant name), the Scans history name and Add Plant (search by local name, prefill). Machine drafts, no native-speaker review. Not
    confirmed on an emulator yet. Arabic, Hindi and Hebrew are thin and need a native speaker to extend.
15. CLOSED, not a bug (checked in the code 9 Dec): Save is deliberately disabled (greyed) until a candidate is chosen; the sentence above the list asks the user to pick. The first emulator run tapped a disabled button.
16. Doctor (AI health check) and the cloud scan: not exercised in any language until a key is supplied (item 8).

### Keyed run result (Groq, run 47475258839 on 9cf4b82, 5 Dec 2026)
- Connect AI: Groq connected through the screen; the app picked `qwen/qwen3.8-27b` as its vision model.
- BUG FOUND AND FIXED (9cf4b82): the cloud scan never started in any language. `ScanScreen._run` read the app
  language from the context inside `initState`, which threw before its `try`, so the screen stayed on "analyzing".
  It came in with the AI-text-in-app-language change (dac9e44, 14 Oct) and went unseen because no run had used the
  cloud scan since. After the fix all 10 languages scanned in 7-9 s.
- AI text follows the app language in all 10 languages (script share for ar/he/hi/ja/ko/zh; 0 English stop words in
  de/fr/es/pt). Defects seen: Hindi common name for Aloe vera contains Cyrillic letters ("अलो верा"); care intervals
  vary a lot between scans (watering "every day" for one plant, "every 35 days" for another).
- Accuracy, same 5 Commons photos as the offline run (Groq, one scan per language, 10 scans):
  exact species 3/10 (ZZ plant x2, Aloe vera x1), genus only 2/10 (Aloe arborescens, Ficus), wrong 5/10 (Monstera ->
  Conoclinum grande and Erigeron strigosus; Epipremnum -> banana x2; Ficus lyrata -> Canarium album).
  Offline BioCLIP 2 on the same photos: Aloe 99%, ZZ 100%, Ficus lyrata 98% correct; Epipremnum correct on top of a
  chooser; Monstera missed. Small, optimistic sample: 5 photos, one model, one run. Not a benchmark.
- Cloud Save to garden works but stays on the result ("In your garden - Open"); the offline path returns to Home.
- Doctor works (screenshot: result saved to the existing plant). Doctor re-identifies a species from the photo
  instead of using the plant it is checking, so a mismatched photo produces a species headline and health pill.
- Script bugs left (not app bugs): post-save checks expected Home; Doctor wait looked for the Save button. Fix queued.

### Keyed run result 2 (Google Gemini, run 47568497701 on fdbfa40, 5 Dec 2026)
- Connect: the first Gemini run (47487817820) failed with "The AI returned an empty answer." The key test allowed 20
  output tokens, which thinking models spend on reasoning. Raised to 512 (fdbfa40); Gemini then connected with
  `gemini-flash-latest`. The empty-answer error now carries the finish/block reason. Cause inferred, not confirmed
  from a log line, because the run did not print the reason.
- 9 of 10 cloud scans completed (30-189 s each, much slower than Groq's 7-9 s). zh failed twice with "Could not reach
  the AI service"; ja needed one retry. The message may be hiding a rate limit or server error (unconfirmed).
- AI text followed the app language in all completed scans (0 English stop words in de/fr/es/pt).
- Same 5 photos, species result per scan: Gemini exact 7 of 10 (Aloe x2, Epipremnum x2, Ficus lyrata x2, ZZ x1);
  the two Monstera-labelled photo scans were both "Montanoa bipinnatifida" (a flowering composite), 1 scan errored.
  Groq exact 3 of 10. Offline BioCLIP 2: 3 exact + 1 correct in a chooser of 5, Monstera missed.
  The Monstera-labelled Commons photo shows white-flowered composite plants among lobed leaves; Groq and Gemini both
  named a flowering composite, so its ground truth is ambiguous. Treat it as a bad test photo, not a clean miss.
- BUG (unfixed): 2 of 9 Gemini results were cut off mid-sentence / mid-name ("Montanoa bipinnatif") and showed no
  Suggested care or Keep healthy sections (ar, de). Likely cause: scan_service allows 900 output tokens and the
  thinking model uses part of it. Fix proposed: raise the scan limit.
- Cloud Save to garden: passed in all 9. Doctor (en): passed, result saved to the plant. Doctor (ar): errored after 68 s.
- Weak check: the "Scans entry" step only confirms the Scans tab label, not that the new scan is listed.

### Gemini usage measurement and cut-off handling (run 47604646264 on 2032bb3; code 69d99c0, 6 Dec 2026)
- Measured on `gemini-flash-latest` (6 logged calls, all finish=STOP): the Connect test used 46 thinking tokens against its
  old 20-token cap, which explains the empty-answer failure. The 5 scans used 439-787 thinking tokens (avg 620) and
  210-253 output tokens, 650-1,040 in total. The old 900 cap would have cut 2 of the 5 (787+240, 751+250), matching the
  2 truncated results seen earlier. With the 3000 cap there were no cut-offs in 5 of 5. Sample is small.
- The run's key failure in the run before it was the emulator dropping characters (13 of 53), not the key.
- Free-tier limits: 5 of 10 scans errored with "Rate limit or quota reached for this key" and the two Doctor scans errored
  within 8 s; two scans needed a retry after "This model is currently experiencing high demand". Doctor with Gemini is
  therefore still unverified in this run. The provider's raw English error text is shown in every UI language (open).
- Result accuracy this run: Aloe vera, Epipremnum aureum and Ficus lyrata correct; the Monstera-labelled photo again named
  Montanoa bipinnatifida with "high confidence" (photo ambiguous).
- Change (69d99c0): scan cap 3000; a cut-off answer is no longer an error. The client flags truncation, the scan drops the
  last unfinished line, keeps the result, and shows "Some details didn't arrive" with a "Get details" button (11 languages,
  machine drafts). An error is shown only if the plant or its health is missing. The automatic 6000 retry is removed. A
  scan already saved to the garden keeps its record when "Get details" re-asks. Unit tests cover the drop-last-line
  rule and the incomplete flag (108 tests). Not seen on a screen: a cut-off cannot be forced in a run.

### AI error messages in the app language (9f0b186, 6 Dec 2026)
- Provider errors used to show the provider's raw English text in every UI language (seen in the Gemini run: "This model is
  currently experiencing high demand", "Rate limit or quota reached ..."). Errors now carry a kind (key rejected, quota,
  busy, network, empty answer, cut off, no key, no vision, no models, other with status). The scan, Connect AI and Paul screens
  show a localized message; the provider's wording only goes to the log ("AI error status=... detail=...").
- 11 new strings in 11 languages (machine drafts, native review still needed). Paul no longer returns English strings
  ("I could not answer", "Add your API key to chat") and uses the existing localized no-connection text.
- Compile check on 9f0b186: 111 tests passed (3 new: status mapping, raw wording not shown, every kind non-empty in 11 languages).
- Not seen on a screen yet. The Gemini keyed run on 9f0b186 should show a localized quota or busy message if the free tier is hit.

### Keyed run result 3 (Groq, run 47762722386 on 7e577a2, 7 Dec 2026)
- SUMMARY pass=44 fail=0 notfound=0. Key typed 56 of 56, Connect OK (`qwen/qwen3.8-27b`). All 10 cloud scans completed (8-17 s; fr 68 s
  after one rate-limit answer). Save to garden ("In your garden - Open"), the Scans tab, Doctor (en, ar) and the Doctor history on the
  plant all passed. 0 overflow lines, 0 GrowLog error lines, key not found in any report file.
- First real-run sighting of a localized provider error: the French scan showed "Cette clé a atteint sa limite. Patientez un peu ou
  utilisez un autre fournisseur." (Groq rate limit), and "Réessayer" worked after 45 s.
- Usage: 13 calls, all finish=stop, 2-320 output tokens, no cap sent (OpenAI-style). Groq reported no reasoning-token count.
- Species (12 scans incl. 2 Doctor): exact Latin name 5 (Aloe vera x3, Zamioculcas x2); wrong 7 (Monstera-labelled photo -> three different
  composites, Epipremnum -> Musa x2, Ficus lyrata -> Ficus elastica x2). Several wrong answers were labelled "high confidence" (e.g.
  Musa for the Epipremnum photo), so the confidence label is not reliable. The es result named ZZ plant's common name "Lirio de paz"
  (peace lily). Small sample, one run.
- Defects seen: Korean text contains a stray Chinese fragment ("状态的인"); pt Latin name field holds "Ficus elastica 'Decora' or similar
  ornamental variety"; Hindi result lacked the "Keep healthy" heading in the checked screens (unclear if cut off by scrolling).
- Doctor shows a species from the photo, not the plant being checked (Doctor en on a saved plant named a different species).
- Compile check d3a7e47 (includes the multi-provider change): 120 tests passed. The multi-provider screen (Active/Saved, Use this,
  Remove key) has unit tests only; no emulator run has shown it yet.

### Keyed run result 4 (Groq, run 47993143131 on 35e6a58, 8 Dec 2026)
- SUMMARY pass=44 fail=0 notfound=0. 10 of 10 cloud scans (8-18 s), Save, Scans tab, Doctor (en, ar, 16 s each) all passed; 13 AI calls,
  all finish=stop, 2-302 output tokens; 0 overflow lines; 0 GrowLog error lines; key in no report file.
- Doctor identity fix WORKS in English: the Doctor result for the saved plant showed its saved name and species ("Bananier / Musa")
  and the summary said the photo actually shows a flowering composite weed, not a banana plant. In Arabic it only half worked: the
  name came back as the aloe the photo shows ("الصبار") while the Latin line kept "Musa", so the instruction was partly ignored
  when the language rule is also present. Not fixed.
- "Write only in <language>, do not mix scripts" did NOT stop the mixing on Groq `qwen/qwen3.8-27b`: Korean has "birch", "logged"
  and a Chinese verb; Japanese has a Chinese sentence ("不需要处理", "根系和菌丝体之间的正常共生关系"); Hindi has "状的". Open. Options: re-ask
  once when a foreign script is detected, or prefer another model (the dropdown already lets the user pick).
- Latin name: all ten came back as plain scientific names, so the sanitizer was not exercised by this run (unit-tested only).
- Species this run: exact 4 of 10 (Aloe vera/barbadensis x2, Zamioculcas x2), genus only 1 (Ficus), wrong 5 (Monstera-labelled photo ->
  Vernonia cinerea and Artemisia absinthium; Epipremnum -> Musa x2; Ficus lyrata -> Ficus elastica). Wrong answers are still labelled
  "high confidence". Odd common names: ja "ビーフツリー" for Ficus elastica; es "Dinero en el zapato" for the ZZ plant.
- The script printed "(app not in front -> relaunching)" many times; results were unaffected, cause not investigated.

### Keyed run result 5 (Groq, run 48061484347 on b562ffb, 8 Dec 2026): mixed-language re-ask
- SUMMARY pass=44 fail=0. 10 of 10 scans (8-18 s), Save, Scans, Doctor en/ar OK, 0 overflow, 0 GrowLog error lines, key not leaked.
- Korean, Japanese and Hindi results had no foreign script this time (the previous run leaked in all three). 14 AI calls = 1 Connect test
  + 12 scans + 1 extra, so at most one re-ask ran. The script did not capture which language was re-asked (log filter added in 70eb5b5),
  so the check's effect is NOT proven; the previous clean run could be chance (answers are not deterministic).
- Doctor en: used the saved plant ("Banana / Musa sapientum"), said the photo shows a daisy-like plant, low confidence. Doctor ar again
  returned the photo's plant (name + "Aloe vera") although the prompt named the saved plant. Fixed in code (70eb5b5): in a health check the
  saved name and species are applied after parsing and the AI's SPECIES/LATIN are discarded. Unit-tested; not yet seen in a run.
- Species (Groq): exact 3 of 10 (ZZ x2, Aloe vera), genus 1 (Ficus), wrong 6. Same photo gave different species across runs
  (Aloe photo: Aloe barbadensis, then Asparagus officinalis), so results are not repeatable. Hindi text quality is poor (garbled phrases,
  no script mixing); Spanish common name for ZZ "Lámina de marfil"; Japanese "非常に元の木です".
- Compile check 70eb5b5: 137 tests passed.

### Keyed run result 6 (Groq, run 48151190965 on aeb2682, 9 Dec 2026): Doctor fix confirmed
- SUMMARY pass=44 fail=0. 10 of 10 scans (7-9 s), Save, Scans, Doctor en/ar (15-16 s) OK; 0 overflow; 0 GrowLog error lines; key not leaked.
- Doctor identity fix CONFIRMED in Arabic: the result shows the saved plant's own "Bananier / Musa acuminata" and the summary says the file
  says banana but the photo clearly shows aloe. (Run 5: Arabic returned the photo's plant.)
- Mixed-language re-ask did NOT trigger: 13 AI calls = 1 Connect + 10 scans + 2 Doctor, no "mixed-language" log lines, and no foreign script in any
  result. So the check is covered by unit tests only; run 5 had one extra call, run 6 none. It has still not been seen working on a real answer.
- Species (Groq): exact 5 of 10 (Aloe vera x2, Zamioculcas x2, Ficus lyrata), wrong 5 (Monstera-labelled photo -> Xerochrysum bracteatum and
  Verbesina encelioides; Epipremnum -> Zelkova (ko) and Musa (fr); Ficus lyrata -> Magnolia grandiflora (ja) with a garbled common name).
  Over 4 runs the same photos gave different answers each time, so these counts are not stable.
- Korean result had no Suggested care card (the model returned no care values); Hindi text quality still poor.

### Seeded screens run on items 9-12 (run 48534714804 on a37b3e2, 10 Dec 2026)
- Overflow lines: 0 in all 10 languages (the previous seeded run had 21 px in German and 14 px in French). Error lines: 0, so no Hero tag error
  when plant pages open. This confirms items 10 and 11 on the emulator.
- Item 12 confirmed on screen: the overdue badge reads "Riego atrasado" (es), "Arrosage en retard" (fr), "Rega atrasado" (pt) and
  "Gießen überfällig" (de) in the Garden grid.
- SUMMARY pass=116 fail=5 notfound=58. All 5 failures (ko, ja, de, hi, fr plant P05) are the script: its fast swipe flung the grid past
  P05 (the screen it ended on showed P15-P17), so the "in 5 days" check never ran. Fixed in 3a84443 (slow scroll, up to 16 tries); not yet re-run.
- The seeded run does not cover the reminder notification text or "Unknown plant" (item 9), which stay covered by unit tests.

## Work still to do (refreshed 18 Dec 2026)
- Owner decisions: items 1 to 7 above (iOS 16 minimum, ad consent message in AdMob, model hosting choice, iNaturalist, real AdMob IDs incl. rewarded units, Play Console
  upload key and Data safety form). The iOS tracking prompt is now built (item 2 is done in code; only an iPhone run is missing).
- Native-speaker review of all translations, the ad and error strings, the common names (Arabic 19, Hindi 13, Hebrew 25 of 107 are thin) and the care guide / symptom text.
- No signed APK built or installed since 5 Nov; nothing has run on a phone; no iPhone run has ever happened (release R8, real ads, purchases, reminders after restart,
  the review popup, the tracking prompt and the camera on real devices are all unproven).
- Gemini Doctor and Gemini scans: blocked by Google's quota (429/503 in the last two runs). Run emulator-keyed-gemini.yml when quota is back.
- Temperature is untested with real keys for Mistral, xAI, Cerebras, OpenRouter, Anthropic and OpenAI (a 400 retry covers the risk).
- Unit-tested only: the 7-minute extend chip, closing a chip, a rewarded video closed early, interstitial reload retries.
- Open by nature: cloud models can name a wrong plant; Hindi AI text quality.
- Rewarded extension amount (15 minutes) is not shown on the chip; Google's rule on that is unverified.
- App Store link for the website badge once a listing exists; onboarding (item 17) stays open to revisit after real users try the app.
- DONE: result caching, 200% text check, website deploy check, older emulator scripts close interstitials (regression runs pass), tracking prompt, timeout message.

## Scan fixes round (5bf5dc0, compile check passed with 158 tests; Groq run 49030234532: pass=41 fail=0 notfound=0)
- BUILT and seen in the Groq run: care numbers come from the care guide when the species is in it (Aloe vera 14 d / feed 60 d / bright indirect,
  ZZ 14 / 60 / medium, Ficus elastica 8 / 45 / bright indirect all matched the guide on screen); no result showed High confidence (all Medium);
  Groq accepted the temperature (0.2); 0 overflow lines, 0 GrowLog error lines.
- BUILT, covered by unit tests only (never seen on a real provider): answer cache (the run scans each photo once, so it was not exercised),
  re-ask path (scripted-client tests), "no care numbers" note (all 10 scans had numbers).
- Run result: 9 of 10 scans completed; the Korean scan hit Groq's free limit twice and showed the localized message. Monstera photo still named a daisy.
- Not verified: temperature on providers other than Groq (OpenAI is excluded on purpose); guide with no feeding keeps the AI's feeding number.
- Still open by nature: the model can name a wrong plant; Hindi quality; mixed local/English names in candidate lists (needs native names for ar/hi/he).

## Confidence cross-check, cache, multi-provider (fa7f82c / 263e00a / 791ba3d)
- BUILT: High confidence is shown only when the on-device model is installed and its top guess is the same species; otherwise Medium. Unit tests
  only; never run end to end with the model installed (the keyed run has no model: 9 of 11 provider answers said High, all shown as Medium).
- CONFIRMED (Groq run 49109909278): the answer cache works (repeat scan of the same photo: 0 AI calls, 1 saved-answer hit, 10 s).
- CONFIRMED (multi-provider run 49109911027): SUMMARY pass=12 fail=0: Groq then Gemini connect, Groq listed Saved, Use this switches with 0 AI
  requests, survives a restart, removing a saved key leaves the active one, removing the active key leaves none. Gemini connected as gemini-3.8-flash.
- BUG FOUND (Groq run): the scan screen's 'looking closely' pill overflowed by 94 px at 200% text in Portuguese. Fixed in 791ba3d (Flexible);
  re-run needed to confirm. The scan RESULT screen at 200% text rendered (text read) but its layout was not inspected visually.
- Website (site check): all pages/assets identical to the repo; privacy page has the ads section and AI-key wording; no placeholder text.
- iOS compile (manual run): both jobs finished with success; report not read.

## Results of the confidence cross-check and 200% text re-run (791ba3d / ab47625)
- CONFIRMED (keyed Groq re-run 49197038310): SUMMARY pass=46 fail=0 notfound=0; the 94 px overflow on the scan screen is gone (0 overflow lines
  at 200% text); repeat scan of the same photo made 0 AI calls with 1 saved-answer hit (8 s); the scan result at 200% text read correctly
  ("Saudavel | Confianca media | Figueira | Ficus ..."), layout not inspected visually. With no model installed every scan logged device=none
  and 9 of 11 provider answers that said High were shown as Medium.
- CONFIRMED (crosscheck run 49200806935, model installed + Groq key, 5 real photos, English): SUMMARY pass=6 fail=0. Provider said High on all 5.
  Device agreed on 3 (Aloe vera, ZZ plant, Ficus lyrata) -> shown High. Device disagreed on 2 -> shown Medium: Monstera photo (cloud
  Eupatorium capillifolium, device Philodendron bipinnatifidum, both wrong) and Epipremnum photo (cloud Musa acuminata WRONG, device
  Epipremnum aureum right). Small sample (5 photos, one run, one provider). Medium/Low-stay-unraised is covered by unit tests only.
- Script notes (not app bugs): 'NOT FOUND: Second opinion with AI' lines are failed first attempts before scrolling; 'offline result: timeout'
  on 3 photos is my wait loop not detecting the offline result screen within 180 s on the slow emulator (the second-opinion tap still worked).
- Still unproven: the same flow on a real phone; other providers; non-English languages for the confidence label.

## Ad system rebuild: pacing, moment kinds, rewarded ad-free time (7f17d3c .. fa8be8c)
- BUILT and CONFIRMED on the emulator (ad-chain run 49955899957 on fa8be8c: SUMMARY pass=18 fail=0, 0 overflow lines, 0 GrowLog error lines; the same 18 passed on
  run 49902891823 before the layout fix): banner on first launch; first-offer card on Home; no interstitial in the first 4 minutes; interstitial on a tab
  switch after 4 minutes; chip 3 s after the ad closes and gone after ~12 s; Watch plays a rewarded video; '1 of 2 videos watched' sheet; 'Ad-free until ...'
  after the second; banner off while ad-free; Settings tile shows the end time; both survive a restart. Chip steps aside while the Home card is showing.
- Compile check on fa8be8c: 194 tests passed, ALL CHECKS PASSED.
- Rules in the code: 1 counted moment makes an ad due; 4 minute gap; fresh install waits 4 minutes from first launch; no daily/session cap; reload retries every 30 s
  up to 4 (interstitial) and 10 (rewarded); none while ad-free or after Remove Ads. Rewarded: 2 videos = half an hour, each extra video +15 minutes (hidden),
  max 4 videos per rolling hour counting the first two; first video remembered 15 minutes; 24-hour cap dropped (stored time stays about an hour at most).
  Saved reward state is versioned (v1) and rejects tampered values. Banner added on Symptom Checker.
- Moments: immediate (8 finish points); in-place -> fire at next screen change (care done, wishlist/room edits, care schedule saved, delete/dead);
  leaving -> fire after the screen settles (tab switch, Paul chat closed, Plant Page left, saved scan left); count only (key connected / Use this / Remove key,
  language or theme change, backup export/import, Clear All Data, Storage Clear, Licences, Remove Ads purchase/restore, camera/gallery open, model download,
  app open/background, Second opinion and Get details at the tap, scan finishing). At 1 action per ad the count-only moments change nothing in practice.
- NOT verified: the 7-minute extend chip, closing a chip with its X, a video closed before the reward (unit tests only); the Android rewarded unit
  and iOS rewarded unit are Google test IDs; whether Google accepts a reward whose amount is not shown on the chip (policy requires the action and reward to be
  disclosed; the first offer states '2 videos' and 'half an hour'); times show as '2:49 AM' (Flutter's format, capitals); all new strings are machine drafts;
  nothing run on a phone or iPhone. Older emulator scripts now meet interstitials after their first 4 minutes and may need an ad-closing step.

## iOS tracking prompt, temperature safety, timeouts, older scripts (d7b7028, f4a0412)
- BUILT: iOS asks Apple's App Tracking Transparency question on first launch (after the consent step, before any ad is requested, skipped after Remove Ads; ads show
  whatever the answer). Plugin app_tracking_transparency ^2.0.7. iPhone notification permission moved from launch to the first reminder so the two prompts never
  collide. Info.plist now has Google's 50 SKAdNetwork identifiers. Privacy page and STORE_PAPERWORK updated. VERIFIED: the unsigned iOS build compiles with the
  plugin (report for d7b7028 shows Runner.app built). NOT verified: the prompt itself on an iPhone.
- BUILT: temperature. Anthropic and OpenAI are never sent one (Anthropic's docs say models released after Opus 4.6 reject any value but the default). Others get 0.2;
  a 400 that mentions temperature is retried once without it and remembered. Unit tests (7). Live: Groq accepted it (several runs); Gemini accepted it earlier
  (gemini-3.x flash); Mistral, xAI, Cerebras, OpenRouter, Anthropic, OpenAI never tested with a real key.
- BUILT: a request that times out now says so (new message, 11 languages) instead of 'check your internet connection'; scans wait up to 120 s (Connect and chat
  stay at 60 s). Evidence: the Gemini run on d7b7028 showed two scans failing after 60 s each with the old network message.
- Older emulator scripts now close an interstitial wherever it appears (ad_guard.py: WebView plus a Close button). Regression runs on d7b7028: screens 80/80 (guard closed
  3 ads), seeded 121 pass 0 fail (13 ads), identify 54/54 (10 ads); 0 overflow, 0 GrowLog errors.
- STILL UNVERIFIED: Gemini Doctor. Gemini runs on d7b7028 and f4a0412 both failed at Connect: HTTP 429 'exceeded your current quota' plus a 503 'high demand', so no
  scan or Doctor ran. Earlier evidence: Gemini Doctor passed in English once (47568497701); Arabic errored. Needs quota to be available.
- Hosting: the model pack is the public repo zdmgold/growlog-models, release v1 (manifest + 3 files). The app references no URL in the main growlog repo.
  Making growlog private does not affect downloads; it does limit GitHub Actions minutes on the free plan, and growlog-models must stay public.
- Rewarded chip amount: the 15 minutes per extra video is not shown anywhere (chip, Home card, Settings tile all use buildOfferView). The first offer does state
  '2 videos' and 'half an hour'; the sheet shows '1 of 2 videos watched'; the snackbar shows the new end time after each video.

## Notifications at the first reminder, size shown once, Paul works offline (6c2d061 .. 547f8fa)
- BUILT and CONFIRMED on the emulator (Paul run 51670515835 on 547f8fa: SUMMARY pass=25 fail=0, 0 overflow, 0 GrowLog errors): no notification question at launch;
  the question appears when the first reminder is created (saving a plant with a care schedule); Paul with no key shows 'Works offline', no 'Not connected', no
  banner, no greyed field, buttons 'Use my own AI key' and 'Check a plant problem', the 'Choose a plant' chip and five question chips; answers come from the care
  guide (water 7 days, feed 30 days for Monstera deliciosa), light level with 'Too little light' / 'Too much light' cards, repot opens the Root-bound card,
  yellow leaves open the symptom checker. Compile check on 5d460c2 / 781b6d5: 215 tests, ALL CHECKS PASSED. iOS unsigned build compiles with the app_settings plugin.
- BUILT, not exercised on a device: the 'Reminders are off ... Open settings' hint (shown once per run when the phone refuses to show the question; needs two
  refusals on Android); the download size shown once, read from the pack manifest (about N MB in the download method dialog; falls back to 'How should it download?'
  when the manifest cannot be fetched); the notification question on iPhone.
- Found by a test: Lithops (feedDays 0 = no regular feeding) now has its own Paul answer instead of 'no data'.
- Machine-drafted strings (11 languages): about 26 new or changed; need native review. Care guide holds only water, feed and light per species, so Paul's answers are short.
- Still open: an offline Paul with free typing needs an on-device language model (Level 2): not started.

## Paul and the reminders hint (26 Dec 2026)

- Decision: no large offline-model download for Paul. With no key, Paul shows the existing own-key line above the two buttons.
- Emulator run 51961976225 (commit 63a60e9): 54 passed, 0 failed, 0 overflow lines.
  - "Reminders are off" appears after the first refusal, and again after two refusals and a restart. "Open settings" opens GrowLog's notification settings.
  - Paul's no-key screen and first answer checked in 11 languages, and at 200% text in de, pt, hi.
- Fixed on the way: full-screen ads now wait for the notification question; the 0.7 s guess is gone (the line shows whenever notifications stay off, once per app run); at large text Paul's bottom bar scrolls with the chat and the view goes to the answer.
- Not verified: any real phone or iPhone. None of this is in the 19 Dec APK.

## Ad extras and Gemini (26 Dec 2026)

- CONFIRMED (ad chain run 52020152982, 4e7d405: 22 passed, 1 failed): no extend chip before 7 minutes; it appears after about 7 minutes;
  its close button works before the 12 seconds are up; the next one still comes on schedule. The 1 failure was the script (the video had already finished).
- The chip's close button now has a screen-reader label (542ec4e; compile check passed, 215 tests). The Home card's close button has none yet.
- A video closed early is still covered by unit tests only: Google's test video ignored Back and showed no close button (run 52026640483).
- Gemini Doctor still unverified: run 52020106246 got HTTP 429 (quota exceeded) at Connect.

## Paul chat with photos (27 Dec 2026)

- Built (a36df6d): typing box and photo button with or without a key; fitted tips; "Ask Paul" from a scan passes the result; no plant chooser or bottom buttons; new rewarded-video line in 11 languages.
- Emulator run 52185927616: 16 passed, 0 failed, 0 overflow lines, 0 unhandled exceptions. Offline photo (Aloe, 89%), online photo with Groq, follow-up, and scan hand-off seen on screen.
- Not covered by this run: a key whose model cannot read photos, the "Which one is it?" choice and a plant that is not recognised in chat, a sick-plant result and its tips, the camera shutter (photos came from the gallery), 200% text beyond the tips, languages other than de and ar.
- The older reminders-hint checks are no longer part of the Paul script (they passed in run 51961976225).
- Chat photos are not saved to Scans history. New strings are machine drafts. Nothing tried on a real phone.

## Edge cases (28 Dec 2026)

- Emulator run 52227764597 (68e67a5): 9 passed, 1 failed; the failure was the check's wording (Paul did say "That doesn't look like a plant").
- Seen: shutter photo; offline unknown plant and non-plant answered "not sure"; with Groq a sick leaf was flagged (powdery mildew) and the treatment question answered; a text-only model picked from the dropdown was detected and the downloaded model stepped in.
- Fixed: Groq's 1,000 reply tokens a minute limit (the app retries with a limit); photo support is re-checked when the model changes.
- Not seen: the "Which one is it?" choice inside Paul's chat.
- Languages: run of 28 Dec, 69 passed, 0 failed.

## Back-translation review and fixes (30 Dec 2026)

- All 10 languages reviewed by the assistant, one string at a time (docs/i18n-review/backtranslation/). Not a native-speaker review.
- Fixes applied in d5bc85f; compile check passed (221 tests). Language run 52726203393: 69 passed, 0 failed, 0 overflow lines. It checks main labels only; the reworded sentences were not seen on screen.
- Left open: two Hebrew plant terms for a native speaker; Arabic uses both نبتة and نبات.

## Reworded sentences checked on screen (31 Dec 2026)

- Runs: 52843419558 (seeded screens), the first reworded check, 52948631708, 53026825010. Emulator only.
- Seen: late badge, backup heading, empty Home and Scans, no-match line, baking-soda step and Paul's "not sure" hint (10 languages); offline care lines; Hebrew light answer; done labels and logged message (es, fr, pt, hi, he); Arabic delete warning and repot tip; Korean Home line and greeting; Portuguese reminders line; Hindi video counter.
- Not reachable, so not seen: ad-free-until-tomorrow and hourly-limit messages, AI error messages, interrupted download, pruning reminder, Doctor "looks healthy".
