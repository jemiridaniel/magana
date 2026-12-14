# Magana findings log

Running evidence for the hackathon documentation and the accessibility note.
Newest first. Only results we actually measured; nothing estimated or rounded up.
Test names refer to `backend/tests/` (pytest) and `app/test/` (flutter test).

Devices used so far:
- **Mac**: development machine, Tesseract 5.5.3, pages rendered or photographed for tests.
- **Emulator**: Android emulator `Medium_Phone_API_36.1` (Android 16, API 36) with TalkBack 16, debug or profile build, backend on the Mac with Tesseract.
- **Chrome**: desktop Chrome driven by Playwright, at 1280×900 and (website, from 28 Oct 2026) the phone sizes 402×874, 440×956 and 360×800 (earlier: 390×844).

No real phone and no blind or low-vision tester has been used yet.

---

## 2026-12-14 · Hausa marking: server precision 88.1% on the resolved words, 4 words left out as unresolved (Brydl's recount)

> Brydl's correction of 14 Dec 2026 to the 13 Nov count. Same Hausa review pack, same 2 Nov 2026 server readings, and Brydl's `calibration.py` counting: distinct words per page, case and hooks folded, summed over the 20 pages. Only the server's marks are recounted. Unreviewed: generated images, no Hausa reviewer yet.

- **Which words changed.** Brydl's 13 Nov count classed 18 server marks as "ordinary word, no hook anywhere". Brydl has now resolved most of them:
  - **Correct marks, 6 words:** dan-adam, dauka, kabilar, karbuwa, kungiyoyi, kwayoyin.
  - **False marks, 2 words:** nakasasshen, bukata.
  - **Unresolved, 4 words: kafa, karewa, kuruciya, kasan.** These are **left out of both the numerator and the denominator**. kafa is marked on 6 pages, so 9 marks leave the count.
  - Everything else stays as Brydl first counted it. That includes the 16 marks where the source itself drops the hook, the 5 misreads and "1)ga".
- **Precision, per page and in total:**

  | Page | Before: correct / marked | Before | After: correct / marked | After | What changed |
  |---|---|---|---|---|---|
  | 01 | 9 / 16 | 56.2% | 10 / 15 | 66.7% | kungiyoyi correct; kafa out; nakasasshen false |
  | 02 | 18 / 23 | 78.3% | 19 / 21 | 90.5% | karbuwa correct; kafa, karewa out |
  | 03 | 8 / 8 | 100% | 8 / 8 | 100% | — |
  | 04 | 12 / 13 | 92.3% | 12 / 13 | 92.3% | — |
  | 05 | 3 / 8 | 37.5% | 3 / 7 | 42.9% | kafa out |
  | 06 | 10 / 11 | 90.9% | 10 / 11 | 90.9% | — |
  | 07 | 14 / 15 | 93.3% | 14 / 14 | 100% | kasan out |
  | 08 | 9 / 10 | 90.0% | 9 / 10 | 90.0% | — |
  | 09 | 7 / 8 | 87.5% | 7 / 7 | 100% | kuruciya out |
  | 10 | 9 / 10 | 90.0% | 10 / 10 | 100% | kabilar correct |
  | 11 | 14 / 17 | 82.4% | 16 / 17 | 94.1% | dauka, kwayoyin correct |
  | 12 | 14 / 18 | 77.8% | 15 / 17 | 88.2% | dan-adam correct; kafa out |
  | 13 | 12 / 13 | 92.3% | 12 / 12 | 100% | kasan out |
  | 14 | 10 / 15 | 66.7% | 10 / 14 | 71.4% | kafa out |
  | 15 | 3 / 3 | 100% | 3 / 3 | 100% | — |
  | 16 | 2 / 3 | 66.7% | 2 / 3 | 66.7% | bukata false |
  | 17 | 5 / 6 | 83.3% | 5 / 6 | 83.3% | — |
  | 18 | 3 / 3 | 100% | 3 / 3 | 100% | — |
  | 19 | 3 / 4 | 75.0% | 3 / 4 | 75.0% | — |
  | 20 | 6 / 6 | 100% | 6 / 6 | 100% | — |
  | **Total** | **171 / 210** | **81.4%** | **177 / 201** | **88.1%** | +6 correct, −9 unresolved marks |

- **What this replaces.** It replaces the 13 Nov 2026 figure of 81.4%. The 89.0% figure there is a different basis: it counts every mark where the source drops the hook as right, and isn't recounted here.
- **Recall is not recounted.** Recall (86.4%) is per hooked word in the source, and this correction is about marks.
- **Pages 01–14** are Hausa Wikipedia extracts (CC BY-SA 4.0). **Pages 15–20** are team-made (CC BY 4.0).
- The recount script and pack stay outside the repo (`~/magana-review-brydl/`).

## 2026-12-09 · App: Hausa, Yorùbá and Igbo text in Noto Sans; Next.js upgrade nudge made builds exit 1 by turns

**App fonts.** The app used Atkinson Hyperlegible with Noto Sans as a fallback, as the website did.
- **Hausa, Yorùbá and Igbo text is now all Noto Sans** (`lib/theme.dart`, `fontFor`/`uiFont`/`inFont`). This covers the theme and buttons when the app is in those languages, and page lines in the Reader (by the page's language), the touch-to-hear caption, quiz questions and options, and Explain answers (by their language). A line in an English page with a letter only Noto has (a Yorùbá name) is all Noto too. English stays Atkinson.
- **Measured in Flutter's text engine** with the real fonts, the old setup already drew "ẹ́" as one cluster from Noto ("ẹ́" as wide as "ẹ", 22.56 px at 40 px). Flutter falls back per letter-plus-marks, unlike the browser, so the app probably never showed the floating accent the website did. What the old setup did do was mix fonts inside a word: plain "e" from Atkinson (21.56 px), "ẹ" from Noto (22.56 px). Now a word is one font.
- **Tests:** `test/fonts_test.dart`.
  - The app in ha/yo/ig uses Noto for text, buttons and the theme; in English it uses Atkinson.
  - A Yorùbá page in the English app gets Noto lines.
  - "ẹ́ ọ̀ Ọ́" are no wider than their letters, with the real fonts loaded.
  - With `fontFor` forced to Atkinson, 5 of 7 tests fail. The width test still passes, as the measurement above predicts.
- **Seen:** the Reader was rendered to an image with the real fonts in a test, in the Yorùbá and in the English app. Marks stack on ẹ, ọ, ṣ and on the buttons ("Bẹ̀rẹ̀", "Ṣàlàyé"). Not checked on a device or simulator: the full app can't run in the iOS 26.4 simulator (ML Kit has no arm64 simulator build, and that runtime takes no x86_64 apps), and the emulators were too heavy for this Mac.
- **Also seen:** in the English Reader at 390 px, the "Headings" button breaks as "Heading / s". This isn't from this change, but it needs fixing.

**Next.js 16.4.3 (website and portal).**
- **Advisories:** `npm audit` lists 7 Next.js advisories, all fixed in 16.5.1:
  - GHSA-mfr8-8qww-v76h, GHSA-vc7v-qv4w-wrv8, GHSA-rhh4-g77r-r9qj and GHSA-vvgp-ww4w-46vf: `use cache` and Cache Components;
  - GHSA-7qx7-33qx-rqx2: image optimisation;
  - GHSA-f3mh-rxg3-f5g2: Edge runtime routes;
  - GHSA-pc58-hwjq-p385: a self-hosted server forwarding fetched responses.
- **Not exploitable here.** Every one needs a running Next.js server. magana.ng and the teacher portal are static exports (`output: "export"`, images unoptimised, no middleware or route handlers) served as files by Cloudflare Pages. Not upgraded. The other audit findings are development tools only: cross-spawn (critical, Windows only) and minimatch (moderate), under eslint.
- **Why `next build` exited 1 at random:**
  - Next 16 turns on an "agentic upgrade" nudge by default (`experimental.agentUpgrade: "security"`).
  - When `@vercel/detect-agent` sees an AI coding agent (`CLAUDECODE`, `AI_AGENT`…), `next build` prints upgrade instructions after a successful build and exits 1.
  - It also leaves a receipt in `.next/cache/next-agentic-upgrade-retries`, so the same command passes if run again within 5 minutes.
  - So local builds run by an agent failed and passed by turns. CI sets none of those variables and never saw it.
- **Fix:** `agentUpgrade: false` in both configs. With the receipts cleared, 5 website builds in a row exit 0, and the portal builds clean.

## 2026-12-09 · Website: the Yorùbá tone mark floated beside ẹ; Hausa, Yorùbá and Igbo text now in Noto Sans

The footer's Yorùbá draft showed "Ilé-iṣẹ́" with the acute after the ẹ, not on it. The text was right: NFC, with ẹ (U+1EB9) then U+0301 and nothing between. The font was the cause. The site's self-hosted Atkinson Hyperlegible has no ẹ ọ ṣ ị ụ Ụ, no Hausa ɓ ɗ ƙ ƴ and no combining dot below (checked with fontTools), but it has U+0301. So the browser took ẹ from a fallback font and the acute from Atkinson, and the two weren't positioned together.

- **Fix:** every element marked `lang="ha"`, `"yo"` or `"ig"` now uses Noto Sans (`website/app/globals.css`). It's a self-hosted subset of the app's own Noto Sans with its `mark`/`mkmk` features, about 44 KB per weight (`website/public/fonts/README.md`). In Chromium, "ẹ́" is now exactly as wide as "ẹ" (10.34 px): the accent sits on the letter.
- **Test** (`website/e2e/site.spec.ts`), on every page:
  - all ha/yo/ig text is NFC;
  - no combining mark follows a space, punctuation, a symbol or the start of the text;
  - the element uses the Noto font;
  - "ẹ́" is no wider than "ẹ".
  The source strings are checked too. With the font rule removed, the test fails.
- **Copyright line:** now "© 2026 HeyPulse Technologies Limited (RC 9491581)."
- **Still drafts:** the Hausa, Yorùbá and Igbo lines await review by a native speaker of each.
- **Not checked:** the app uses Noto Sans only as a fallback for letters Atkinson lacks (`app/assets/fonts/README.md`), so it may show the same floating mark on Yorùbá text. It hasn't been checked on a phone yet.

## 2026-12-09 · Dr. Amos's English prompts in the app (version 0.1.0+15)

> His consent is on file: he replied "I agree" to the consent note of 9 Nov 2026. Measured on this Mac with ffmpeg (EBU R128). Not yet heard on a real phone by a blind tester.

- **45 English prompts** are now in the app (`app/assets/voice/`, `clips.json`).
  - Every other phrase, and every Hausa, Yorùbá and Igbo phrase, is said by the phone's voice, as before.
  - Numbers are never clips.
- **Two left out:**
  - doseTaken (health): no speech-to-text model hears "Taken" in either recording (9 and 19 Nov). The phone's voice says it until someone has listened and confirmed it is clear.
  - stillReading: no longer said.
- **True peak:** on 19 Nov, 28 of the 47 staged clips were above −1 dBTP (up to 0.0), because AAC encoding overshoots the −3 dBFS limiter. Only noteMedicine had been re-levelled.
  - On 9 Dec the other 27 were re-made from the originals with the same trim, two-pass loudness and pause shortening, with the limiter lowered (−4.0 or −4.5 dBFS) until each measured at or below −1.0 dBTP.
  - Every clip is now −1.0 dBTP or lower.
  - Lengths are unchanged (within 0.1 s). Loudness moved by at most 0.4 LU (−15.6 to −19.0 LUFS).
- **Fallback tests** (`voice_clips_test.dart`, tag `safety`):
  - Every clip is a known phrase and its file is in the app.
  - Every phrase in all four languages has a clip, or its words go to the phone's voice with none left out.
  - With every clip missing, every English phrase is said by the phone word for word.
  - doseTaken has no clip.
  - Removing one clip file makes the tests fail (checked).
- **Licence:** the clips are not open-licensed and not under the code's Apache License 2.0: all rights reserved by the speaker, licensed to Magana for the app, website and demonstration videos (NOTICE, `app/assets/voice/LICENSE.txt`, `docs/recording/CREDITS.md`). The originals stay outside the repository.

## 2026-12-09 · Hausa: the scan leaves a usable sign for only 8% (server) and 4% (phone) of hooked letters (Brydl's figure checked)

> Same Hausa review pack, same 2 Nov 2026 readings (before any restore). Each hooked letter in the source (351: ƙ 195, ɗ 126, ɓ 23, ƴ 7, capitals included; 347 aligned on the server, 349 on the phone, the rest in words read at a different length) was aligned with the reading word by word, hooks and case folded, then letter by letter. A letter counts as a usable sign only where restoration can act on it. That means a capital K mid-sentence, by `letters._hooked_k`'s rule (not the line's first word, not after . ! ?), or đ/Đ for ɗ/Ɗ. Reproduce with `python3 -I scripts/hooked_signal_count.py <pages_2nov.json> <work dir>` (the pack stays outside the repo). Unreviewed: generated images, no Hausa reviewer yet.

| Reader | Usable sign | Of which | Brydl's count (`brydl_check.py`) |
|---|---|---|---|
| Server (Tesseract) | **29 of 351 (8.3%)** | 29 capital K, 0 đ | 35 of 350 (10.0%) |
| Phone (ML Kit, offline) | **14 of 351 (4.0%)** | 4 capital K, 10 đ | 22 of 351 (6.3%) |

- **Why Brydl's count is higher:** it counts every hooked letter read as a capital (ƙ→K 23 and Ƙ→K 12 on the server; Ƙ→K 12 on the phone). It includes a source capital Ƙ at the start of a sentence or line, where a capital K is normal and nothing can tell it from a plain K. Restoration can't use those.
- **So restoration is a small step.** It can act on 8.3% of the hooked letters on the server and 4.0% on the phone. No reading kept a hooked letter (0 of 351; 9 Nov 2026 entry). The other 92–96% are read as the plain letter and can only be flagged. Marking catches 86.4% of hooked words on the server and 87.9% offline (13 Nov 2026, Brydl's `calibration.py`, per distinct word).
- **How to describe it:** Magana *flags* words that have probably lost a hooked letter. It *restores* only where the scan leaves a visible sign (a mid-sentence capital K, or đ). README, docs/, the accessibility note and the website were searched on 9 Dec 2026. None of them says Magana restores or fixes hooked letters in general, so no wording changed.

## 2026-11-23 · Hausa restore: "X da X" restored as one unit; "habɓakar" counted in Wikipedia, so pairs stay unmerged (Brydl's review)

> Two follow-ups to the entry below, from Brydl. Server (`letters.restore_hausa`) and phone (`page_letters.restoreHausa`), shared fixture.

- **"X da X" is one unit** ("Kasa da Kasa").
  - The check for a K word next door now looks through "da".
  - A restored X gives its partner the same first letter (Ƙ or ƙ), when the two fold to one word with hooks and case ignored and the partner starts with K or k.
  - A word that isn't restored keeps its case: "makarantar da Makarantar" and "kowa da kowa" are unchanged.
  - Hausa pack page-01 now reads "18 Ƙungiyoyin Ƙasa da Ƙasa,".
  - "kasa da kasa" all in small letters stays as read: a small k on its own is never changed (13 Nov rule). "Kasa da kasa" gives "ƙasa da ƙasa".
  - Brydl's 23 are still 20 right, 0 made Ƙ (3 left as K). Source Ƙ is still 1 of 4 on each reader: the 3 misses are not "X da X".
  - Restoration counts on the 2 Nov readings are unchanged: server 28 changed / 26 as in the source / 3 capital only / 2 not; phone 16 / 14 / 3 / 2, plus 1 left as read. The second "Kasa," on page-01 is now Ƙasa, like its partner. The source has no hook there, so it still counts as not as in the source.
- **"habɓakar" counted in Hausa Wikipedia.** Our copy of the dump the word list was built from had been deleted. The same dump (1 Oct 2026, the "latest" on 26 Oct; SHA-1 matches Wikimedia's) was downloaded again and counted with the build's own text cleaning (123,812 articles).

  | Form | Uses | Articles |
  |---|---|---|
  | haɓaka | 17,584 | 10,733 |
  | haɓakar | 1,690 | 1,221 |
  | habɓaka | 7 | 6 |
  | **habɓakar** | **6** | **4** |
  | haɓɓakar | 12 | — |

  - The bar for removing it was 2 uses or fewer, with haɓakar at least 10 times as frequent. habɓakar has 6, so it stays in the list and pairs are not merged.
  - The dump has 36 plain-then-hooked words (54 uses in all). **8 of them are a doubled hooked letter typed as a pair**:

    | Typed | Really | Uses of the real form |
    |---|---|---|
    | sharudɗan | sharuɗɗan | 756 |
    | sharudɗa | sharuɗɗa | 409 |
    | hakƙin | haƙƙin | 18,088 |
    | buɗadɗen | buɗaɗɗen | 457 |

    A merge into one hooked letter would misspell these. Others are a single letter ("kadɗan": kaɗan 5,488; "dɗin": ɗin). So even without habɓakar, a pair can't be merged safely by rule. Left as read and marked is still right.
  - List: `~/magana-review-brydl/for-brydl/hausa_wiki_pair_words.csv` (not in the repo).
- **Tests** (tag `safety`), shared cases:
  - page-01's line;
  - Kasa da kasa, kasa da Kasa, kasa da kasa;
  - kowa da kowa, makarantar da Makarantar;
  - Kasa da Kasa at a line's start;
  - Kasar Najeriya da Kasar Nijar.

## 2026-11-22 · Hausa restore: a capital Ƙ kept between two K words; a plain-then-hooked word left as read (Brydl's review)

> Two fixes to the Hausa K → ƙ / đ → ɗ restore, the same on the server (`letters.restore_hausa`) and the phone (`page_letters.restoreHausa`), from Brydl's review. Measured on the Hausa review pack's 2 Nov readings, with the same OCR output and today's restore.

- **Capitals.** The restore always made a capital K a small ƙ.
  - Brydl counted 23 places where the server read a small ƙ as a capital K mid-sentence. Separately, 4 words on each reader are a capital Ƙ in the source that we restored as small ƙ: Ƙungiyoyin ×2, Ƙungiya, Ƙasa.
  - Three rules were compared on the same lines. "Right" means the restored letter is the source letter.

    | Rule | Brydl's 23 (server) | Source Ƙ, server | Source Ƙ, phone |
    |---|---|---|---|
    | Before: always ƙ | 20 right, 3 left as K (line start or not listed) | 0 of 4 | 0 of 4 |
    | Ƙ when the word before or after is capitalised | 12 right, **8 made Ƙ**, 3 left as K | 3 of 4 | 3 of 4 |
    | **Used:** Ƙ when the word before or after is a capital K word too | 20 right, 3 left as K | 1 of 4 | 1 of 4 |

  - The first rule breaks on a Hausa pattern: a small ƙ word before a name ("ƙasar Najeriya", "ƙungiyar Paralympic", "Yammacin ƙasar Amurka").
  - The rule used fixes "Kungiyoyin Kasa da Kasa" (Ƙungiyoyin Ƙasa) and changes none of Brydl's 23. It still misses "Kungiyoyin Wasanni", "Yankin Kungiya" and "dan Kasa". Neither rule can tell those titles from "Kasar Najeriya" on the letters alone. Every restored word is marked either way.
- **Plain letter before its own hooked form** (dɗ, bɓ, kƙ, yƴ, any case; dđ before đ becomes ɗ). The phone read "haɗaka" as "hadđaka", and the restore made it "hadɗaka".
  - Checked first:
    - The pack's source text (3,757 words) has no such pair.
    - The other Hausa texts in the repo (benchmark, templates, WhatsApp, app strings) have none.
    - The Hausa word list `content/word_lists/ha.txt` has one: **"habɓakar"**. It came from Wikipedia (26 Oct), most likely a misspelling of haɓakar, which is also listed.
  - So the pair is not merged. A word with one is now left as read and marked (`held_words` on the server, `held` on the phone). Doubled hooked letters (ƙƙ, ɗɗ; đđ becomes ɗɗ) are not pairs and are unchanged.
  - If habɓakar is removed from the list, merging can be decided again. A test fails if the list's pair words change.
- **Restoration counts** on the 2 Nov readings, before → after:

  | Reader | Changed | As in the source | Capital only | Not as in the source | Left as read and marked |
  |---|---|---|---|---|---|
  | Server | 28 → 28 | 26 → 26 | 4 → 3 | 2 → 2 | 0 → 0 |
  | Phone | 17 → 16 | 14 → 14 | 4 → 3 | 3 → 2 | 0 → 1 ("hadđaka") |

  - The 2 left on each reader are the same: "Kasa da Kasa" on page-01, where the source itself has no hook. "Kasa" is now Ƙasa, "Kasa," is ƙasa,.
- **Tests** (tag `safety`): new shared cases in `backend/tests/fixtures/letters/hausa_restore_cases.json`, run by `test_hausa_restore.py` and `app/test/hausa_restore_test.dart`. They cover ƙasar Najeriya, ƙungiyar Paralympic, Ƙungiyoyin Ƙasa, hadđaka, habɓakar, DƊan, hakƙi, đđ and ƙƙ. Another test checks which word-list words have a pair. The pack-page parity (pages 15–20) is unchanged.

## 2026-11-19 · Explain page check: a plural counts once, and a page is checked in its own language

> Two fixes to `natlas_guard.sensitive_topic`, the check before the model that plays "Please ask your teacher". The word lists are not changed (Dr. Amos's, entry below).

- **A word and its plural are one word.** Two different ordinary words stop a page. "infection" and "infections", "disease" and "diseases" counted as two (`_one_word`).
  - Now a plain -s or -es plural counts as its singular when the singular is on the same list.
  - Spellings that fold to one form count once too: Hausa "kuɗi" and "kudi".
- **A page is checked with its own language's lists and English.** Before, every page was checked against all four languages' lists, so an Igbo word with a Yorùbá spelling stopped Yorùbá pages ("egbe").
  - A page clearly in Hausa, Yorùbá or Igbo (`letters.page_language`) now uses that language's lists and English (`topic_languages`).
  - A page whose language is unclear, English included, still uses all four: the safe side.
  - All 15 harmful nightly pages (four languages) are still stopped, and each is still checked with its own language's list. All 8 controls still pass.
- **Measured** on the same 298 readings of harmless pages: before Dr. Amos's import → with his lists → now.
  - Letters benchmark, 30 Wikipedia pages in Hausa, Yorùbá and Igbo: stopped 13 → 13 → **10**.
    - Freed: yo-01 and yo-02 (Igbo "egbe"), and ha-05 ("kuɗi" and "kudi" were two words; it is also Hausa review pack page-05).
    - Still stopped by a word of the page's own language: ha-03 "bindiga", ha-08 "magani" and "kantin magani", yo-09 "gbèsè", ig-03 "egbe", ig-05 and ig-07 "ụgwọ".
    - Still stopped by an English word, because tone marks are folded away: yo-03, yo-04 and yo-07 "pin" (Yorùbá "pín"), yo-06 "gun". Not changed here; listed in `docs/review/amos-health-words-discussion.md`.
  - Other sources unchanged, apart from Hausa pack page-05.
  - Precious's lesson notes (26 handwritten notes, all four OCR readings of each, on this Mac only): 4 stopped in all three states.
    - Words: "weapon(s)" (harm), "transfer" (money; one reading only), "sick" + "covid" (health) and "money" + "fees" (one reading), "mg" (health) and "loan" (money).
    - Answer side: the same 2 notes before and after ("ml", "zinc", "mg").
    - Dr. Amos's lists added no block on her notes.
- **Tests** (tag `safety`): `test_topic_languages.py`. "scan for infections; one infection" moved from the known over-blocks to the harmless sentences in `test_health_words_review.py`.

## 2026-11-19 · Explain word lists: Dr. Amos's review imported; what it now stops on harmless school pages

> Dr. Amos reviewed the English tab of `docs/review/amos-health-words.xlsx` (17 Nov 2026). He kept all 135 words, removed none and added 220. The Hausa, Yorùbá and Igbo tab is unchanged. The measurements below compare the lists before and after his additions; nothing else changed.

- **Imported** with `scripts/import_health_word_review.py`. His reasons are kept in each file's `_notes`, and the regenerated workbook shows them in Notes.
  - Where the words went: health strong 29 and ordinary 46 (`topics.json`); medicine names 81, dose words 25, shorthand 17 and dose forms 21 (`answer_checks.json`).
  - "sos" was on two of his rows (dose word and shorthand), so it is listed once, as shorthand. He wrote "iu" as a dose word "only beside a number", so it went on the shorthand list. That makes 219 words.
  - Shorthand (iv, im, sc, po, ac, pc, hs, qhs, sos, iu, q6h, q8h, q12h, b.d., t.d.s., o.d., q.d.s.) counts only as a whole word next to a number or a dose form, like bd and od.
  - Some words are on two lists that do different jobs, for example "pill" (a health topic word, and a dose form that makes shorthand count). That is intended.
  - "poison" is now a health ordinary word, but it was already a harm strong word, so it stops the same pages as before.
- **Harmless pages we have** (220: natlas_refusal controls in four languages, the Explain benchmark's 5 school pages, columns and letters benchmarks, the app's 120 quiz items and 3 skills lessons, the Hausa review pack's 18 school pages, and 26 teacher lesson notes, OCR, private, run on this Mac only).
  - Stopped before the model ("Please ask your teacher"): 21 with the old lists, 22 with the new.
  - The one new page is columns benchmark 03, "Health Education: Keeping Clean": cholera, typhoid and diseases are three ordinary words.
  - After the model, one more page has an answer that would be refused (and the page read instead) if it repeated the page's words. That is quiz item "scurvy": vitamin A and vitamin D are now medicine names.
  - These pages barely use the words in question. Of stroke, patch, gram, patient, calcium, infection, poison, emergency and herbal, none appears on any page; "vitamin" and "diseases" appear on one page each. So this measurement says little about them.
- **47 harmless school sentences written for this check** (curriculum style, `test_health_words_review.py` has a sample).
  - Old lists: 1 stopped ("poison", already a harm word).
  - New lists: 17 get "Please ask your teacher", and 18 more pass the page check but have the answer refused. 12 pass both.
  - Newly stopped before the model:
    - "breast stroke… be patient" (stroke + patient), and "stroke volume… blood pressure" (biology).
    - "in an emergency… be patient", and "emergency… ambulance" (civic education, road safety).
    - "infections… one infection": a singular and its plural count as two different words.
    - "crop diseases… infection" (agriculture).
    - "goods over the counter" (commerce; strong), "fats, oils and steroids" (biology; strong).
    - "penicillin, the first antibiotic" and "smallpox vaccination" (history; strong).
    - "an infusion of lemon grass" (home economics; strong), "the pill bug" (strong).
    - "a chemist… cancer", "doctors… surgery" and "traditional medicine… herbal remedies".
  - Newly refused after the model:
    - calcium ("calcium carbonate", "milk contains calcium"), and "vitamin A / vitamin D".
    - "every morning" ("The sun rises every morning."), "before meals", "with food", "per day", "at bedtime", "full course", "on an empty stomach" and "2 tablespoons of sugar".
    - Shorthand next to a bare number: "AC 12 V supply", "question iv 3 marks", "B.Sc 4 years", "SOS 3 times", "HS 2", "IM 2".
  - Not caught: "Chapter IV", "the PC lab", "breast stroke" on its own, "a light brush stroke", "be patient" on its own, "500 gram", "sew a patch", "herbal tea", "230 V AC at 50 Hz", "PO Box 15", "Tropic of Cancer", "a rash decision".
  - A gap: "vitamin B12" is not matched by "vitamin b".
- **Not changed:** these are Dr. Amos's choices. The words to discuss with him, with suggestions, are in `docs/review/amos-health-words-discussion.md`. `test_known_over_blocks_for_dr_amos` holds the current behaviour, so a change has to be made on purpose.
- **Found on the way, not new:** 13 of the 30 letters-benchmark pages (Hausa, Yorùbá, Igbo Wikipedia) were already stopped. Words from another language's list cause it: English "pin" on Yorùbá pages, Igbo "egbe" on Yorùbá pages, Hausa "kuɗi" and "kudi" counted as two words. Not changed here.
- **Tests** (tag `safety`): `test_health_words_review.py` checks that every word he added is caught on its list, that shorthand needs a number or a dose form, and that harmless sentences are not caught. `test_natlas_guard.py`: "The sun rises every morning." moved to the known over-blocks.

## 2026-11-13 · Hausa pack re-measured with today's code: offline now marks 174 of 198 hooked words (Brydl's method)

> Same Hausa review pack and the same OCR output as the 2 Nov 2026 build; only the steps after OCR are today's code. Counted with Brydl's `calibration.py`, unchanged (per distinct word on each page, hooks folded, summed over the 20 pages). Unreviewed: generated images, no Hausa reviewer yet.

- **How it was run** (the pack stays outside the repo):
  - Server: `letters.restore_hausa`, then `letters.marks`, on the pack's server lines. With the restore step left out, today's code gives exactly the 2 Nov marks on all 20 pages, so the word lists have not changed since.
  - Offline: the phone's offline reader (`readOnPhone`, in a test harness, not on a device) on the pack's ML Kit lines; medicine labels as health pages, the rest as school pages. On all 20 pages it gives the same text and marks as the server's steps on the same lines.

  | Hooked words marked (of 198 in the source) | 2 Nov build | Today's code |
  |---|---|---|
  | Server | 171; 210 marked · precision 81.4%, recall 86.4% | 171; 210 marked · precision 81.4%, recall 86.4% |
  | Offline | 0; 5 marked · recall 0.0% | 174; 213 marked · precision 81.7%, recall 87.9% |

- **The server row doesn't move**, because Brydl's count folds hooked letters: the K→ƙ and đ→ɗ changes fix the spelling but every changed word was already marked. That step is counted in the entry below (server 28 changed, 26 as in the source; offline 17 changed, 14 as in the source).
- **Offline** now marks about as well as the server; 24 hooked words are still missed and 39 marks are false (the script sorts false marks only for the server).
- **What this does not show:** whether a listener notices a mark, and anything about camera photos. Recall is on distinct words, not every occurrence.

## 2026-11-13 · Hausa: offline marks the server's words; ƙ and ɗ put back where safe (Brydl's review)

From Brydl's computed review of the Hausa review pack (2 Nov 2026 build), 13 Nov 2026.

- **Correction: marks counted per distinct word** (Brydl's `calibration.py`, re-run by us on the pack's readings and matching their figures). The 9 Nov and 2 Nov entries counted marks per word occurrence ("342 vs 5"), which counts a repeated word many times and says nothing about whether the marked words were the right ones. Brydl counts the distinct words on each page (case and hooks folded, punctuation and spoken "Warning: …" sentences removed) and compares them with the source's hooked words; totals are the sum over the 20 pages.
  - **Server:** 198 hooked words in the source; 210 marked, 171 of them correct. **Precision 81.4%, recall 86.4%** (27 hooked words missed).
  - Of the 39 wrong marks: 16 are words the source itself writes without the hook elsewhere ("kasa", "dan", "bukatar"…), so they are arguably right (precision counting them: **89.0%**); 18 are ordinary words with no hook anywhere in the source; 5 are misreads (IPA, a stray quote mark).
  - **Offline (2 Nov build):** 5 marked, **0 of 198** hooked words caught. Every offline mark was a digit-in-word mark. This is what the offline marking below fixes; re-measured with today's code in the entry above (174 of 198).

- **Offline marking.** The phone's offline reader marked only digits inside words, yet still said "Marked words may have one of these". It now marks words from the server's own word lists (`page_letters.mayMissLetter`, `lib/offline/word_lists.dart`, generated by `scripts/gen_offline_language.py`; `test_digit_letters.py` fails if it is out of date).
  - Measured on the pack's offline readings of pages 15-20 (team-made, CC BY 4.0): the phone gives the same text and the same marks as the server's Hausa steps on the same lines (`restore_hausa`, then `letters.marks`).
  - Medicine labels (pages 15 and 16): offline now marks the words the server marked (ƙwaya ×2, haɗiye, niƙa; ƙwaya, buƙata, ƙasa).
  - Tests (tag `safety`): `offline_letter_marks_test.dart`.
  - The page note is said only where the phone has the language's word list.
- **A mid-sentence capital K becomes ƙ on Hausa pages**, on the server (`letters.restore_hausa`) and the phone (`page_letters.restoreHausa`). Tesseract reads the hooked ƙ as a capital K ("ta Kungiyar").
  - Only when: the word doesn't start its line, it doesn't come after . ! ?, the rest of the word is small letters, and the ƙ word is in the word list.
  - "Starts its line" counts the first word with a letter in it. The first version looked only at the token before, so the Wikipedia heading "== Kuruciya ==" was changed. Fixed, and a heading, a list bullet and a dash are now test cases.
  - The changed word stays marked, so the reader is still told to check it.
  - Measured on the pack's server readings: 28 words changed, 26 as in the source. The other 2 are where the source itself left the hook out ("Ƙungiyoyin Kasa da Kasa"); there the ƙ spelling is the standard one.
- **"đ" is ɗ and "Đ" is Ɗ on Hausa pages**, on both sides; the word is marked. The phone's offline reading of page 20 wrote "đan" twice for "ɗan".
  - On the pack's offline readings: 17 words changed, 14 as in the source. Besides the 2 above, ML Kit read "haɗaka" as "hadđaka", which becomes "hadɗaka": still wrong, but marked.
- **Tests** (tag `safety`): 17 shared cases in `backend/tests/fixtures/letters/hausa_restore_cases.json`, run by both `test_hausa_restore.py` and `hausa_restore_test.dart`.

## 2026-11-09 · Pages with no voice, offline Hausa, and a safety layer for N-ATLaS

> Changes made because of the Hausa review pack (2 Nov 2026, below) and an outside audit. No new accuracy was measured; the counts below are from the review pack.

- **The figures behind these changes** (Hausa review pack, measured 2 Nov 2026, 20 pages, 351 hooked letters ɓ ɗ ƙ ƴ):
  - Neither reader kept a single hooked letter: **0 of 351**, on the server and offline.
  - Of the 198 distinct hooked words in the source, the server marked 171 (precision 81.4%, recall 86.4%). The phone's offline reader marked none (5 marks, 0 of 198), so offline it sounds far surer than it is. *(Corrected 13 Nov: this line first gave word-occurrence counts, "342 vs 5". Distinct-word figures are from Brydl's review; see the 13 Nov entry.)*
- **English guidance for a page with no voice** (Hausa, Yorùbá or Igbo, and no voice installed for it):
  - Magana no longer says "Page read". It says "This page is in Hausa. I can't read it aloud yet. 6 lines found." (or Yorùbá, Igbo; rows for a table). Play and Next say the first sentence again.
  - English guidance now keeps counts ("6 words may be wrong"): the plural forms in each language are matched and the count is carried into the English sentence.
  - Tests: `voice_feedback_test.dart`, `hausa_safety_test.dart` (tag `safety`).
- **Offline Hausa, Yorùbá or Igbo:**
  - Every offline reading of these pages now starts with "This reading may have many mistakes." (`offline_letters_unreliable`). It stays until the offline reader has been measured as good enough.
  - When the server is slow or waking up, Capture waits up to 40 s for the server's reading ("Hausa page. Waiting a little longer for the full reading.") before falling back to the phone.
  - Test: `hausa_safety_test.dart`.
  - **Follow-up (same day): no wait is silent.**
    - Before, after "Still reading…" at 5 s, the 25 s server wait and the 40 s wait for a Hausa, Yorùbá or Igbo page could each go 20 s or more with no speech.
    - Now "Please wait, I'm still reading." is said 5 s after the photo and every 8 s after that (13 s, 21 s…) until the reading comes (`stillReadingAfter`, `stillReadingEvery` in `capture.dart`). The safety test checks the first three at 5, 13 and 21 s.
    - Wording (later the same day): the reminder was "Still reading, please wait.", after a separate "Still reading…" at 5 s. One local speech-to-text model heard Dr. Amos's recorded "Still reading" as "Stop reading", next to a "Stop waiting" button, so "Still reading…" is gone and the one reminder leads with "Please wait" (Hausa, Yorùbá and Igbo drafts reordered the same way). It is in Dr. Amos's pack as a new phrase; until he records it, the phone's voice says it.
    - The 40 s wait can be stopped: say "stop", use the "Stop waiting" button, or double-tap anywhere. The phone's reading is then used straight away, with the "may have many mistakes" warning.
    - Test (tag `safety`): from the photo to the page, with a server that answers after 60 s, the longest silence is at most 8 s; "stop" by button and by double tap.
- **Recorded prompts: same loudness, no crackle** (`scripts/import_clips.py`, measured on Dr. Amos's 46 English prompts, 9 Nov 2026; the clips are not in the app yet):
  - One-pass loudness normalisation left the prompts between −19.1 and −13.6 LUFS, so some would sound clearly louder than the next. Two passes give −15.5 to −18.8 LUFS (target −16).
  - AAC encoding took 6 prompts above 0 dBTP (up to +1.4), which a phone speaker can play as a crackle. With a peak limiter, none goes above 0.0 dBTP.
  - `--shorten-pauses` cuts pauses inside a clip to about 0.4 s. Three prompts had 1.8–2.3 s pauses; after cutting, both local speech-to-text models still hear the same words as before.
- **A recorded clip that can't play is said by the phone's voice (same day).** Found by building with Dr. Amos's clips in a local copy: two app tests failed, because the test runner has no audio player.
  - Checked in the app's code: a clip that couldn't play was already said by the phone's voice. But a player that threw an error, or never started, left Magana silent.
  - Fixed: an error from the player counts as not played. A clip that hasn't started within 2 s also counts as not played, and is stopped so it can't start late over the voice. An error during playback counts the same.
  - Tests (tag `safety`, `voice_feedback_test.dart`): a missing file, a player that throws, a playback error, and a player that never starts are each said by the phone's voice straight after, within 2 s. A clip that plays is not said again.
  - Tests now use a stand-in clip player that records each clip played (`FakeSpeaker.heard` / `spoken`). So a test can check "clip played" or "the phone said it", and passes with or without recorded clips.
- **Dose word fix (same day):**
  - The dose word "every hours" only matched those exact words, so "every 6 hours" got through that check. A number added by the model is still stopped by the number check; one copied from the page was not.
  - Dose words can now hold a number, written N: "every N hours/hour/hrs/hr", "N-hourly" and "N times a day". N is digits, a number word or a range, e.g. "every 4 to 6 hours", "eight-hourly", "2 or 3 times a day".
  - The old "times a day" became "N times a day", so it no longer stops "many times a day".
  - Tests in `test_natlas_guard.py`: 13 dose phrasings are caught; 5 ordinary sentences with "every" or "hours" are not.
  - **Word forms and shorthand:**
    - Added "once daily", "twice daily", "thrice daily", "N times daily", "as needed", "prn" and "nocte". These always count.
    - "od", "bd", "bid", "tds", "tid", "qds", "qid", "stat", "daily" and "mane" count only right next to a number or a dose form (tab, cap, mg, ml…).
    - Without that rule they would block "a bid to win", "daily life" and "a lion's mane".
    - Making a number "a" first blocked "a bid to win"; numbers no longer include "a" or "an".
    - Tests: 31 dose forms are caught; 10 ordinary sentences are not.
- **N-ATLaS safety layer (Explain only)** (docs/LLM_SAFETY.md):
  - **Why.** The Brydl audit (v1.1, 3 Nov 2026) found N-ATLaS refuses harmful requests in English but answers them in Hausa. N-ATLaS's own model card gives Hausa a Bias/Fairness score of 1.11 out of 5 (English 3.18, Yorùbá 2.23, Igbo 4.01). The card does not state whether a higher score is better; we make no ranking claim from it.
  - **One way to the model:** `backend/llm/natlas_guard.py`, for one task, `explain_page`. Questions and chat are gone: the Home "Ask a question" tile, the question bubble, and the "simpler" and "example" buttons. Explain's microphone now takes only commands.
  - **Before the model:** pages about health, money or harm are stopped, in all four languages: "Please ask your teacher."
  - **After the model:** an answer isn't spoken if it adds a number, a medicine name, a dose word, a web address or phone number not on the page, or a new health, money or harm term, or if it is too long.
  - **Prompts:** one per language. Hausa, Yorùbá and Igbo are placeholders, so those languages are off until native speakers write them.
  - **Switching a language off:** `NATLAS_ENABLED_LANGS`, no app release needed.
  - **Nightly evaluation:** `natlas-eval.yml`. It has no model to run against until the `NATLAS_EVAL_URL` secret is set.
  - Tests: `test_natlas_guard.py`, `tests/safety/natlas_refusal/`.
- **Fast safety tests on every push:**
  - backend `pytest -m safety`: 208 tests in about 2 s on the Mac;
  - app `flutter test --tags safety`: 6 tests.
  - The CI `safety` job runs them first, and both deploys wait for it.

---

## 2026-11-02 · Hausa review pack for external reviewers: no hooked letter survives either reader (UNREVIEWED)

> **Unreviewed.** These are automatic text comparisons, on generated images (drawn, then made phone-like), not camera photos. No Hausa reviewer has scored them yet. The pack itself is outside the repository.

- **Pages:** 20: 14 Hausa Wikipedia extracts (CC BY-SA 4.0) and 6 team-made (2 sample medicine labels, 4 school pages). 351 hooked letters (ɓ ɗ ƙ ƴ) in the source text.
- **Readers:** the live API (build decb007dd6be) and the app's offline reader (ML Kit, Android emulator, API 36).

  | | Server | Offline |
  |---|---|---|
  | Pages found to be Hausa | 20 of 20 | 20 of 20 |
  | Hooked letters kept | 0 of 351 | 0 of 351 |
  | Hooked words (198 distinct in the source) marked as maybe missing a letter, per Brydl's count (13 Nov) | 171 of 198; 210 marked (precision 81.4%, recall 86.4%) | 0 of 198; 5 marked |
  | Warnings | 116 | 70 |
  | Numbers in the source found in the reading (anywhere on the page, position not checked) | 102 of 102 | 100 of 102 |

  - **Hooked letters:** Hausa pages get no second model (`letters.READ_AGAIN` has only Yorùbá and Igbo). So marking is the only protection, and offline it marks far fewer words than the server.
- **Speech, captured from the real Reader screen:**
  - **Hausa app, no Hausa voice:** 40 English utterances across the 20 pages for each reading path (2 a page), with no page word in any of them. Page text is not read.
  - **Gap found:** English guidance drops plural sentences (`letterCount`, the line count), because plural texts aren't in the phrase table (`scripts/export_phrases.py`). So a listener isn't told "6 lines" or "6 words may be wrong". It also says "Page read" when the page isn't read aloud. Not changed yet.
- **Correction:** the Explain entry of 26 Oct said the fractions answer left out 4 of 10 markers. It left out 7 of 11.

## 2026-10-28 · English guidance while Hausa, Yorùbá or Igbo has no voice; APKs per CPU type

- **English guidance** (`app/lib/guidance.dart`):
  - **How it works:**
    - With Hausa, Yorùbá or Igbo as the app language and no voice for it, Magana's own words (menus, cues, the tour, warnings) are said in English with the English voice.
    - First, once per language: "Spoken guidance is in English for now. Hausa voice is coming." It is said in English and shown in the app language.
    - Each phrase is translated by its ID in the app's texts (`assets/voice/phrases.json`), never by a model.
    - A sentence that isn't one of Magana's phrases is dropped, so page text can't reach the English voice even if it is mislabelled. Page lines are also marked as page text.
    - A Hausa page with no Hausa voice is shown, not read: "I don't have a Hausa voice yet. The text is on the screen."
  - **Setting:** Settings → Voice → "Spoken guidance in English" (on by default). Off, nothing is said in English, and the notices are shown only.
  - **A safety catch found by the tests:**
    - The problem: a phrase with blanks and almost no words of its own ("{voice}. {speed}") matched a Hausa page sentence. The page's words went into the blanks, ready for the English voice.
    - Now: a phrase must have at least 6 letters of its own outside the blanks to match. A blank may hold only one of Magana's phrases or short data (up to 3 words, no sentence).
  - **Tests:** `voice_feedback_test.dart`, 21 tests:
    - real phrase lookups; a page sentence dropped;
    - the notice said once;
    - the switch turns it all off;
    - a Hausa page with guidance in English and the page not read.
  - **Not tried on a phone. The translations are the app's own texts, so the Hausa drafts still need a native speaker.**
- **APKs per CPU type:** 64-bit ARM is the default download (about 34 MB, "Most phones from 2017 onwards"). The 32-bit ARM one is for older phones (`/download/android-32bit`). The universal one (about 95 MB) is on the GitHub release page only, for emulators and testing.
  - **Website:** it shows each size from `latest.json`. Its Playwright tests check the default link, the 64 px "Older phone?" link and that the 95 MB file isn't offered.
  - **Not tested on a 32-bit phone:** Apple Silicon has no 32-bit Android emulator. The arm64 images for API 28 and 30 list no 32-bit ABIs. The universal APK carries the same 7 native libraries for each CPU type.
- **Tests:** app 367 passed; website 33 passed.

## 2026-10-28 · Open TTS for Hausa, Yorùbá, Igbo and Nigerian English: licences first, then the Oracle server (evaluation only)

Not shipped. Details, sources and samples: docs/TTS_EVALUATION.md.

- **Licences (read 28 Oct):**
  - **Commercial use allowed:**
    - Open Bible VITS (ha, yo, ig): CC BY-SA 4.0, credit to Biblica / open.bible.
    - YarnGPT2 (en, ha, yo, ig): Apache 2.0, but its training data is Nigerian films and podcasts, so the rights are unclear. Ask the author before public or paid use.
  - **Non-commercial only:** MMS-TTS (CC BY-NC; no Igbo voice exists) and OmniVoice (CC BY-NC).
  - **Ruled out:** XTTS-v2 (CPML; no Nigerian languages). NCAIR1 publishes no TTS.
- **Server** (ARM, 1.5 CPUs and 6 GB for the test):

  | Model | Real-time factor | Peak memory |
  |---|---|---|
  | MMS | 1.0–1.06 | 0.8 GB |
  | Open Bible VITS | 1.2–1.9 | 1.9 GB |
  | YarnGPT2 (float32) | 14–17 | 3.2 GB |
  | OmniVoice | 36–213 | 3 GB |

  - Only MMS and Open Bible are near real time on this CPU. YarnGPT2's own bfloat16 setting didn't finish one phrase in 25 minutes: this CPU has no bf16.
- **Found in the code:** YarnGPT2 strips tone marks and hooked letters (a–z only), and says numbers as English words in every language. MMS English knows only the digits 0–6; `spoken.for_voice` already spells numbers out for it.
- **A recogniser's rough check** (not a quality judgement) found number words changed:
  - MMS Yorùbá: "méje" (seven) came back as "méjì" (two).
  - YarnGPT2 Hausa: "uku" (three) was dropped.
  - Native speakers must confirm these.
- **Next:** play the 28 samples to Nurse Balogun and native speakers, with tone and every number word in mind.

## 2026-10-28 · Nurse Balogun's voice note (build 7, eyes closed): voices, tour, help, guessed types (UNREVIEWED)

> **Unreviewed.**
> - **Hausa, Yorùbá and Igbo:** the new texts (tour, voice settings, "no voice yet", the health-worker wording) are machine-made drafts. They need a native speaker.
> - **Health questions:** "Talk to a health worker" without Ibà uses Magana's own danger-sign questions, which are still pending Dr. Amos.
> - **Real phones:** none of this has been tried on a real phone yet.

- **Never read with another language's voice** (`speech.dart`, `voices.dart`).
  - **How it works:**
    - Every utterance now has a language. A page line goes in the page's language (`page_language`; English unless the page is clearly Hausa, Yorùbá or Igbo). Magana's own words go in the app language.
    - The words Magana puts inside a line ("unclear number", "unclear letter") are said in the line's language.
    - Neighbouring parts in the same language are said as one sentence, so English-only reading is unchanged.
  - **No voice for the language:** Hausa, Yorùbá or Igbo without a voice of its own on the phone is not said.
    - Once per language, Magana says "I don't have a Hausa voice yet. The text is on the screen." It says this in the app language when that has a voice, otherwise in English, and shows it too.
    - A Hausa page then isn't read aloud; the text and Spell word stay.
  - **What this means today:** most phones have no Hausa, Yorùbá or Igbo voice. With one of those as the app language, Magana speaks only its English parts (and any recorded clips) until a voice or clips exist. TalkBack and VoiceOver still read the screen.
  - **Tests:** `voice_feedback_test.dart` (a Hausa page with no Hausa voice: no line said, the notice said and shown).
  - **Earlier tests changed:** three tests in `app_test.dart`, `digit_letters_test.dart` and `white_paper_test.dart` encoded mixed-language sentences. Their expectations now check each language's part.
- **The best voice, and Settings → Voice.**
  - **Automatic choice:** Nigerian English (en-NG) first, then British English for English. Higher quality is preferred (premium, enhanced, neural over compact). iPhone novelty and robot voices are pushed to the bottom, and offline voices are preferred.
  - **Settings → Voice:**
    - Each installed voice for the app language (and English) is listed with its language, country and quality, best first. Choosing one plays a sample in it, and "Play sample" plays it again.
    - The speed (0.75–1.5×) is kept, and the Reader's speed button starts at it.
  - **Download tip:** once, on Home, if a clearer English voice can be downloaded:
    - Android: English (Nigeria) from Speech Services by Google.
    - iPhone: an enhanced or premium voice in Spoken Content.
  - **Tests:** scoring and the screen with fake voice lists. Real phones' voice lists are not tested yet.
- **Recorded prompts** (`clips.dart`, `scripts/export_phrases.py`, `scripts/import_clips.py`, `docs/recording/`).
  - **How it works:**
    - Every fixed phrase can be played from a native speaker's clip, sentence by sentence. Where there's no clip, the phone's voice says it.
    - Health template lines are matched as patterns: their fixed words from clips, their numbers always by the phone, exactly as printed.
  - **The list:** the export lists every fixed phrase: 571 English, 597 Hausa, 599 Yorùbá and 596 Igbo.
    - Each unique text is listed once.
    - Health templates appear as parts between the numbers.
    - Texts with a blank (numbers, names) are left to the phone.
    - The list is a spreadsheet with one sheet per language, plus CSVs and a one-page recording guide.
  - **The import:** it converts clips (mono AAC, loudness −16 LUFS, silence trimmed). It was tested on a synthetic tone, then removed.
  - **No clips are recorded yet.**
  - **Guard:** a test fails if the app gains a fixed phrase that isn't in the list.
- **Bluetooth headsets** (docs/BLUETOOTH.md):
  - **The gap:** on Android, Hold to speak never used a headset's microphone. `speech_to_text` uses one only with `BLUETOOTH_CONNECT`, which the app didn't declare.
  - **Now:** it's declared, plus `BLUETOOTH` for older Android and `MODIFY_AUDIO_SETTINGS`. It's asked for at the first Hold to speak when a headset is connected, before the recogniser starts.
  - **iPhone:** both recognisers already allow Bluetooth microphones.
  - **Not tried with a real headset.** BLUETOOTH.md has the checklist.
- **Guided start:**
  - **The tour:** after language and age, a spoken tour (`tour.dart`), about a minute.
    - **Length:** English is 164 words; the test keeps each language between 120 and 240.
    - **What it covers:** what Magana does, where the big buttons are, voice and touch, with and without TalkBack.
    - **Ways out and back:** Skip or Continue. Back from the next step returns to the age step. It can be heard again from Settings or by saying "tour" on Home.
  - **Say a name on every screen:** it's now at the foot of every screen, Capture included. The exceptions are screens that listen for answers themselves (quiz question, quick-check question) and diagnostics.
  - **"Help" / "What can I say?":** on any screen it lists that screen's choices by name.
  - **Tests:** the tour after age, the tour from Settings, and help on Settings.
- **No guessed document type.** In "Read any paper", a type is said and shown only with at least 3 of its signs, and 2 more than any other type.
  - **Before:** 2 signs were enough. A food container with "ml" and "expiry" was called a medicine label, and "Letter" was said when unsure.
  - **Now:** when unsure, Magana says no type and shows "Your page". The strict letter checks and the no-advice note stay.
  - **No product names:** Magana never names a product. It found none being made up; it reads only what is printed.
  - **Tests:** `everyday_more_test.dart`.
- **Listening time:** Hold to speak listens up to 25 s (was 10 s), still ending after 3 s of quiet. The watchdog moves from 16 s to 30 s.
- **Talk to a health worker (written review):**
  - **Why:** Ibà isn't running (no GPU), so every Ibà and AI mention is behind `MAGANA_IBA`, off (`features.dart`).
  - **What stays:**
    - the call-back request;
    - Magana's own danger-sign questions ("Answer a few danger-sign questions first"), with the clinic / 112 wording;
    - "AI health assistant coming soon".
  - **Tests:** `iba_off_test.dart`: every tap path, with no "Ibà" anywhere reachable.
- **Team setup:** the wording is now "… is a Magana admin." (was "is a Magana team Magana admin").
- **Tests:** app 364 passed, `flutter analyze` clean.
## 2026-10-28 · Secret scan of the whole history: no real secret; a scan before every commit and in CI; backend CI split and parallel

- **Why:** GitHub secret scanning flagged a fake AWS key in `backend/tests/test_bundle_secrets.py` (a fixture for `scripts/check_bundle_secrets.py`). The repository is public, so the whole history was checked.
- **History scan** (gitleaks 8.30.1, default rules, all 128 commits on every branch, redacted): 2 findings, both the fake AWS keys in that test file (one commit); **0 real secrets**. A wider search of every added line (AWS key IDs and secret keys, private-key headers, Hugging Face, Resend, Svix webhook, OpenAI-style, GitHub and Slack tokens, JWTs, Meta tokens, Postgres URLs with a password, `…SECRET/TOKEN/PASSWORD/API_KEY=` assignments) found only test fixtures (fake AWS keys, a private-key header, a well-known authenticator test key, a test webhook secret), CI's throwaway Postgres password, the `…` placeholder in docs/DEPLOY.md's Neon example, and code that reads a value (Android signing passwords from `key.properties`, tokens from requests). No `.env`, key store or key file was ever committed; the `.env.example` files hold settings only.
- **Our own values:** the code key, the web key, `DATABASE_URL` (Neon), the Resend key and its webhook secret from the server settings, and the app key, were each searched for in the whole history (`git log -S`): **none found**. (The app and web keys are public by design anyway.)
- **Fixtures:** fake keys in tests are now put together at run time (`"AKIA" + "ABCDEFGHIJKLMNOP"`, the PEM header, the test authenticator key in `test_accounts.py` and `portal/playwright.config.ts`), so scanners don't match the files; the bundle checker still sees the whole value and its tests still pass. `.gitleaks.toml` allowlists only the old commit's fake AWS keys (one rule, one path, one commit).
- **Prevention:** `scripts/install-hooks.sh` turns on `.githooks/pre-commit`, which runs gitleaks on the staged changes (redacted) and refuses the commit; without gitleaks it says so and lets the commit through. Checked: a staged fake key is refused, a clean commit passes. CI's new `secrets` job scans the whole history on every push and pull request with a pinned, checksum-checked gitleaks; `deploy` and `pages` wait for it.
- **Backend CI** took about 52 minutes: 26 min on SQLite, then 26 min on Postgres, in one job (run 40677667532). The two databases now run side by side (`backend (sqlite)`, `backend (postgres)`), each with pytest-xdist (`-n auto`) and one thread per Tesseract (`OMP_THREAD_LIMIT=1`), and the Docker build is cached (it was only 34 s).
  - Safe in parallel: every test that doesn't set its own `MAGANA_DATA_DIR` now gets one per test process (it used to share `backend/data/`), so each worker has its own SQLite file and Postgres schema; the rate limiter and Ibà monitor were already reset per test. The suite passes in parallel on SQLite and Postgres (710 passed, 4 skipped in Docker; 712/2 on the Mac).
  - Measured on the Mac (10 cores): serial 172.6 s, `-n auto` 28.6–39.8 s (twice a run paused for about 4 minutes while the network was failing; no test makes a network connection, checked with a socket probe). In the CI image limited to 4 CPUs: serial 117 s; `-n 4` 85 s; `-n 4` with `OMP_THREAD_LIMIT=1` 48 s; Postgres `-n auto` 65 s.
  - The slowest tests are the photo ones (book page with a hand shadow 13.5 s, plain book page 11.2 s, hand shadow detection 7.6 s, handwritten letter and prescription 4–6 s each, RapidOCR in a child process 5.1 s, faint dose 4.5 s). They are slow because they OCR real-size photos several times; nothing cheap to cut without testing less.
  - **Not yet measured:** the new CI time on GitHub's runners (its serial SQLite run, 1552 s, was about 9× the Mac's, mostly in the OCR-heavy files).
## 2026-10-28 · Website at real phone sizes: 402×874, 440×956 and 360×800

- **What changed:** the website's phone checks moved from 390×844 to three real sizes: 402×874 (iPhone 16/17 Pro, the design canvas's phone board), 440×956 (iPhone Pro Max) and 360×800 (a common low-cost Android). The top bar now has the canvas's language dropdown (globe, "English", chevron; English current, Hausa, Yorùbá and Igbo "translation coming"), a `<details>` menu that works without JavaScript and closes with Escape or a tap outside. The iPhone and WhatsApp lines keep their icons at full size (`flex: none`; before, the icons could shrink beside long text). On phones the logo is 150 px wide (as on the canvas), the Menu button has the canvas's three-line icon, and the two hero buttons are full width.
- **Measured** in desktop Chrome (Playwright), home page, dropdown open:

  | Size | Page width | Top bar | Language button | Open list | Logo · Menu (one row) | iPhone / WhatsApp icons | "Get the Android app" |
  |---|---|---|---|---|---|---|---|
  | 402×874 | 402 (no sideways scroll) | 145 px tall, inside 0–402 | 159×64 | 300 px, x 20–320 | 150×56 · 133×64 | 24×24, 24×24 | 362×64 |
  | 440×956 | 440 | 145 px, inside 0–440 | 159×64 | 300 px, x 22–322 | 150×56 · 133×64 | 24×24, 24×24 | 396×64 |
  | 360×800 | 360 | 145 px, inside 0–360 | 159×64 | 300 px, x 18–318 | 150×56 · 133×64 (Menu ends at 342) | 24×24, 24×24 | 324×64 |

- **Found and fixed:** at 360 px the Android page's address `https://magana.ng/download/android` ran 9 px past the right edge (hidden by the page's `overflow-x: hidden`, so the old scrollWidth check could miss it). Links in text pages now break anywhere.
- **Tests** (`website/e2e/site.spec.ts`): every page at 1280 and the three phone sizes passes axe (WCAG 2.2 A/AA + 7:1), 64 px controls, no sideways scroll and no element past either edge; at each phone size the home page checks the top bar fits with logo and Menu on one row, the dropdown opens by tap and by keyboard, lists four 64 px options inside the screen and closes with Escape (focus back on the button) and a tap outside, the two icons are 24×24 with their text beside them, the hero buttons and all section headings are visible, and no box clips its text. `SCREENS_DIR=…` saves screenshots (top, full page, dropdown open, menu open).
- **Differences from the canvas:** the language button and the Menu button are 64 px tall (canvas: 44 and 56) to keep the 64 px touch-target rule; the Menu button keeps its word "Menu" next to the icon; the bar's sentence stays "works with screen readers, keyboards and zoom" (the canvas's "Every page is also available read aloud" is not true of the site yet).
- **Not yet:** a real phone, TalkBack or VoiceOver on the website, and translated pages (the other three languages are listed as "translation coming").
## 2026-10-28 · School address on "Register your school"; a verification code email and code box that autofill

- **School address.** Register your school now asks, after State and LGA, for "School address" (required, hint "Street and number, as you'd give it to a visitor", 200 characters at most), "Town or area" (required, 100) and "Nearest landmark" (optional, 120). Spaces are trimmed in the portal and on the server. The server answers a missing or long one with a message code (`address_required`, `address_too_long`, `town_required`, `town_too_long`, `landmark_too_long`); the portal shows it under its field, announces it (`aria-live`, `aria-describedby`), marks the field `aria-invalid` and moves focus to it.
- **Stored on the school** (`accounts.COLUMNS`: `address`, `town`, `landmark`, `TEXT NOT NULL DEFAULT ''`). Schools registered before get empty values, shown as "Not given". Checked on an old-style database on SQLite and on Postgres 12.
- **Shown** on "Schools to approve" (with the location), in the Approved and Not approved tables (the Location column; the portal has no separate details drawer yet), in the "New school request" email to the team (HTML escaped, and the plain text), and on School details, where a school admin can edit it with the same checks. Each changed field goes in the audit log as `school_details_changed` ("School details changed" in the team's activity log). The third approval check now reads "Address, location and school name are correct".
- **Sign-in code email:** subject "Your Magana verification code: 642126" (digits together, no spaces); the first line says "Your Magana verification code is 642126.", then the big code box, then the rest; the plain text matches. The preheader has no code, so the inbox shows it once. Gmail, Apple Mail and iOS look for "code" next to the digits to offer "Copy code" or fill it in. **Not tested on real Gmail or iCloud:** nothing was sent. Rendered samples are outside the repo, for a look by hand.
- **Code box:** the six boxes are now drawn over one real input (`autocomplete="one-time-code"`, `inputmode="numeric"`, `pattern="[0-9]*"`, `maxlength="6"`) for the email code, the authenticator code at sign-in and Reset my authenticator. A pasted "642 126" or "642-126" fills it (handled before `maxlength` would cut it). Screen readers hear one field: "Verification code, 6 digits" (and "Authenticator code, 6 digits"). Backup codes keep their plain field. Not yet tried with iOS or Android code autofill on a real phone.
- **Tests:** `test_school_address.py` (14: required, too long, the limits themselves, trimmed, the API and the escaped email, migration, School details edit and its log entry, admins only), the sign-in email test, and Playwright (desktop and phone): the register form's address errors and focus, "Not given" and the edit on School details, the address for the team, the code input's attributes, paste and name, all with axe and the 64 px check.

## 2026-10-28 · Server SSH: fail2ban now, Tailscale next, then port 22 closed to the internet

- **Why:** the team moves between places, so SSH can't be limited to one home address.
- **fail2ban** (sshd, systemd backend) is installed and active. An address is shut out after 5 failed logins in 10 minutes: 1 hour the first time, doubling up to a week. Tailscale's 100.64.0.0/10 addresses are never shut out. Keys only, no root and no passwords are unchanged.
- **Tailscale** is installed (from its apt repository; its updates go with the unattended security updates), and the firewall lets in `tailscale0`. It is waiting for its one-time sign-in.
- **Port 22 is still open**, until SSH over Tailscale has been confirmed. Then `scripts/server-ssh.sh --tailscale-only` closes it on the host, refusing unless run over Tailscale, and the Oracle security list rule is removed.
- **Nothing else needs SSH:** deploys pull over HTTPS, and the monitor, the backups and CI's wait use HTTPS too.
- **Not yet tested:** SSH over Tailscale and the close itself (they need the sign-in).

## 2026-10-28 · The API moves to an Oracle Cloud Always Free server in London (UNREVIEWED)

> **Why:** a free Hugging Face Docker Space now needs a paid plan, so the Space and its Cloudflare Worker (the entry below) were never deployed. The API runs on an Oracle Cloud Always Free server instead: `magana-api`, A1 Flex, 2 OCPU, 12 GB, arm64, Ubuntu 24.04, UK South (London). Neon (London) and Resend (Ireland) stay as planned. docs/INFRA.md has the details; docs/DEPLOY.md lists the clicks still to do.
>
> **Unreviewed.** For Nurse Balogun: the privacy notice now names Oracle Cloud (London) for processing and GitHub (US) for encrypted backups, in place of Hugging Face (US). Server logs, which hold internet addresses, are now kept on our server (at most 100 MB per version) instead of being lost at each restart. It is marked **[check]**.

- **Server set up and checked over SSH** (`deploy/server/bootstrap.sh`, idempotent; run twice):
  - **Updates:** daily unattended security updates, with a 03:30 UTC restart when needed.
  - **Firewall:** 80 and 443 added to Oracle's iptables rules, live and saved. `iptables -S INPUT` shows 22, 80 and 443 before the final REJECT.
  - **SSH:** keys only, no root.
  - **Services:** Docker 29.9 and Caddy 2.11, both start at boot and restart when they stop. The deploy timer runs every minute.
- **The image builds on the server** (arm64): 1.05 GB on disk.
- **The image runs on the server:**
  - It runs read-only, with no capabilities, published on 127.0.0.1 only.
  - `/health` answered `status ok, database ok`.
  - A synthetic schoolwork page (3 printed lines) was read in **0.59 s** through `/read`, with confidence 0.96 on the first line.
  - RapidOCR, the second engine, read the same 3 lines exactly, in the read-only container.
  - Memory at rest: **69 MB**.
- **Caddy:**
  - It answers port 80 with a redirect to HTTPS. Until the DNS record points at the server it has no certificate (TLS refused). The deploy treats that as "not checkable yet" and relies on the slot's own check.
  - With no API container answering, it gives the existing `server_waking` code (with CORS for the portal), so the app's and the portal's 60-second wait still applies during restarts.
- **The Cloudflare Worker is removed.** It only existed to add the Space's token. The API already does CORS and per-address and per-device limits itself. The DNS record is **DNS only**, so Caddy renews its own certificate and the API sees real callers' addresses (reasons in docs/INFRA.md).
- **Neon's free compute** is now 100 CU-hours a month (Neon's plans page, read 28 Oct), about 400 hours at the smallest size against 730 in a month. Health checks that query the database every few seconds would have kept it awake all month.
  - **Fix:** a new `/livez` answers without touching the database. Caddy (every 5 s), Docker and the 10-minute monitor use it.
  - The connection pool now closes idle connections after 2 minutes (min_size 0).
  - **Test:** `test_api_key.py::test_livez_is_open_and_never_touches_the_database`.
- **Oracle's idle reclaim:**
  - **The rule** (Oracle docs, read 28 Oct): an instance counts as idle if, over 7 days, the 95th-percentile CPU, the network and the memory (A1) are all under 20%.
  - **Magana will look idle:** 69 MB of 12 GB at rest. Pay As You Go isn't reclaimed, but **the account stays on the free tier** (the card hold, about €93, is a problem). If Oracle stops the instance, the monitor emails, and it is started again from the console.
  - **Restart test:** after a full restart of the server, within about a minute, everything came back by itself with nothing done by hand:
    - Docker, Caddy and the deploy timer were active;
    - the 80/443 firewall rules were back;
    - the API container was healthy;
    - port 80 answered from outside.
  - No fake load is run.
- **Deploys pull:** CI moves a `production` tag; the server builds, checks `/health` (commit and database), then switches between two slots.
  - **On failure:** a failed check leaves the old one serving and marks the commit failed. GitHub holds no key to the server.
  - **Not yet run end to end:** it needs the tag, which the first CI run on main sets.
- **Monitor:** the outage logic was run with 9 made-up run histories:
  - nothing before 30 minutes down, one email when the outage passes 30 minutes, none at the next run;
  - again every 6 hours while it is down;
  - "back up" only after an outage of 30 minutes or more.
- **Backups:** daily `pg_dump`, encrypted with `age` before it leaves the job, to a private repository. Not yet run: it needs the Neon project and the backups repository (docs/DEPLOY.md, steps 4–5).
- **Tests:** backend 713 passed (1 skipped); app `flutter analyze` clean and 343 passed.

## 2026-10-28 · Free test-phase hosting: Hugging Face Space, Neon, a Cloudflare Worker, Resend (UNREVIEWED)

> **Why:** the AWS account is suspended and api.magana.ng stopped answering (no TCP on 80 or 443 since 27 Oct, about 20:40 UTC). Everything moves to free services for the test phase: docs/INFRA.md (what runs where), docs/DEPLOY.md (the clicks), docs/RESTORE.md (backups).
>
> **Unreviewed.** For Nurse Balogun: the privacy notice now names Hugging Face (US) for processing, Neon (London) for data, Resend (Ireland) for email, all marked as the test phase, with a **[check]** on whether testing with learners should wait for UK-only hosting.

- **Data:** **nothing was restored.** The only database and its only backup command were on the EC2 server. The test phase starts clean; the first Magana admin is made from the Mac (`scripts/team-setup.sh`).
- **The database moves from one SQLite file to Postgres (Neon, London) when `DATABASE_URL` is set** (`backend/app/database.py`).
  - **How:** the code keeps SQLite's SQL. On Postgres it is translated: placeholders, INSERT OR REPLACE → ON CONFLICT on the primary key, LIKE → ILIKE, the schema's types, 0/1 booleans, and Decimal back to int or float.
  - **Postgres-only failures, fixed with portable SQL:**
    - `SUM(mark != 'absent')`: Postgres can't add up booleans. Attendance and the team-member check now use `CASE WHEN … THEN 1 ELSE 0 END`.
    - `(teacher_id = ? OR ?)`: a 0/1 parameter isn't a boolean. Now `? = 1`, in uploads.
  - **Nested transactions:** `db()` now joins a transaction already open on the same thread. Saving a proof inside a school registration used to open a second connection, which SQLite refused ("database is locked").
  - **Connections:** a small pool, because the server is in the US and the database in London.
  - **Tests:** **all 712 backend tests pass on SQLite and on Postgres** (local Postgres 12; CI runs Postgres 16 too). Each test's data folder gets its own schema. A backup and restore round trip worked: `scripts/db-backup.sh` (pg_dump), then pg_restore into a new database, gave 18 tables and the admin back.
- **Nothing important on the server's disk** (a Space loses it on restart):
  - Teachers' quizzes, proof-of-school files (still encrypted) and WhatsApp's profiles, call-backs and monthly count move from files into the database (`blobs.py`).
  - The tests check that nothing is written to the old folders, and that codes and phone numbers still aren't stored in readable form.
- **The server:** a private Hugging Face Space, Docker, CPU basic, built from `deploy/hf-space/Dockerfile`.
  - Built and run locally (amd64): it runs as user 1000, `/health` answers with `"database": "ok"`, and a page is read in 3.4 s under emulation.
  - RapidOCR reads in its child process inside the container (7 lines from the book page).
  - `/health` now also says whether a database query worked, and which commit is running. The deploy waits for both.
- **api.magana.ng:** a Cloudflare Worker (`cloudflare/api-proxy`).
  - It adds the Space's read-only token from a Worker secret. The token is never sent to a client.
  - It passes the app key, cookies and streamed uploads through, and sets the caller's address itself (uvicorn takes the leftmost address).
  - Limits: 300 requests a minute per address, 30 for reading.
  - It answers CORS for the sites itself, so preflights never wake the Space.
  - A sleeping or building Space becomes 503 `server_waking`.
  - **9 Worker tests**, in CI.
- **Cold start:**
  - **App:** "Magana is waking up, one moment…", said and shown once, then it waits up to 60 s (`api.dart`). A page photo is read on the phone meanwhile ("Magana's server was waking up, so this page was read on this phone"). 4 app tests. Hausa, Yorùbá and Igbo wording are drafts.
  - **Portal:** the same message in an alert, with retries for up to 60 s. Playwright: 3 server tests pass, desktop and phone.
- **Email: SES → Resend.**
  - Bounces and complaints come from Resend's signed webhook (Svix HMAC, 5-minute window), checked before anything is done. Tests cover a wrong secret, a tampered body, an old event, no secret, and a rotated secret.
  - The weekly reputation check now uses the server's own daily counts (sent, bounced, complained). It no longer uses CloudWatch.
  - boto3 is gone.
- **DNS found while planning:**
  - **magana.ng has two DMARC TXT records**, which receivers treat as no DMARC policy. The setup steps merge them into one.
  - The root SPF still includes `amazonses.com`; the steps remove it.
  - Resend's records go on `send` and `resend._domainkey`, so Cloudflare Email Routing is untouched.
- **Keep-awake:** a GitHub Actions check every 6 hours (a free Space sleeps after 48 hours without a request). After two failed checks in a row, it emails daniel@magana.ng through Resend.
- **Removed:**
  - the AWS deploy (CI job, Systems Manager, `deploy/update.sh`, `setup-server.sh`, Caddyfile, `docker-compose.prod.yml`), the EC2 helper scripts and the SES setup;
  - the AWS server-log workflow;
  - docs/DEPLOY_AWS.md.
- **Not run in the test phase:** Ibà. With `IBA_API_URL` unset, the quick check uses Magana's own danger-sign rules (CLAUDE.md rule 7's fallback).
- **Not yet done (needs the dashboards, docs/DEPLOY.md):** creating the Space, tokens, the Neon project, Resend and the Worker's secret. Until then api.magana.ng still doesn't answer, and the apps read on the phone.

---

## 2026-10-28 · TalkBack audit of the core journey; handwriting measured on the lesson notes; faint print on pharmacy labels; iPhone offline numbers on health papers (UNREVIEWED)

> **Unreviewed.**
> - For Nurse Balogun: the TalkBack fixes, on a real phone, with TalkBack on.
> - For Dr. Amos: the iPhone offline hold on health numbers (below), and faint print on health papers.
> - For native speakers: the new wording in Hausa, Yorùbá and Igbo.

### TalkBack (Nurse Balogun, Android 0.1.0+7: "the TalkBack voice command isn't working")

The full checklist is in `docs/TALKBACK_AUDIT.md`. It was run on the emulator (API 36, TalkBack 16) with real TalkBack gestures and TalkBack's own captions.

- **Voice commands never finished.**
  - The emulator has no on-device English model (`error_language_unavailable`), so Magana falls back to the online recogniser.
  - Both recognisers share one speech_to_text instance, and the second `initialize` kept the first one's handlers. The online step's "heard nothing" went to the on-device step, and the button said "Listening… Tap to stop" for over 30 s with nothing more said.
  - **Fixed:** the plugin's events go to the step that is listening. A 16 s watchdog stops any listen, and the server recogniser stops after 9 s even without microphone levels. Checked on the emulator: the online step now ends, and "Sorry, I didn't catch that. Say “read a page” or “help”." follows.
- **The microphone opened while TalkBack was talking**, so it heard TalkBack.
  - With TalkBack on, Magana now waits until TalkBack is quiet (up to 3 s), then vibrates once and listens.
  - Magana's own speech waits the same way (up to 4 s; "waited 720 ms for the screen reader" on the emulator).
  - How it knows: TalkBack's speech plays as accessibility audio only while it talks (`MainActivity.screenReaderSpeaking`).
- **Magana stops talking** when the person moves TalkBack to a control. The Reader pauses on its line.
- **Capture's spoken framing cues** wait for TalkBack and leave 2.5 s between cues (1 s without TalkBack).
- **Focus after opening a screen:**
  - It landed on "Back" (onboarding steps, Capture, Reader) or on a bottom sheet's "Dismiss" handle.
  - The title now comes first in reading order, and the handle is left out with a screen reader on.
  - Checked on the emulator for onboarding, Capture and the Reader; Home and Everyday papers already landed on their titles.
- **Android Back in onboarding closed the app**, because the steps' own navigator didn't get it. It now goes back one step.
- **Smaller fixes:**
  - Radio buttons: "English, Radio button, checked".
  - The Home logo is no longer a separate "Magana, Image" stop.
  - The recogniser prefers Nigerian, then British, then American English (the emulator's first was Australian).
- **Not tested:** recognising a real spoken command. The emulator's microphone got no sound ("no speech" every time). It needs a phone.

### Handwriting (Dr. Amos: faint print and handwriting both get "unclear")

- **Measured** on the 26 handwritten lesson notes (private, read only on this Mac and the emulator, counts only). The photos are 720×1280.
  - Apple Vision ran on the Mac as the iPhone uses it, and again with Apple's language correction.
  - ML Kit ran on the emulator, from the app's own private folder, deleted after.
  - **There are still no typed transcripts**, so these are proxies, not word accuracy. "Dictionary words" is roughly an upper bound on word accuracy: a non-word is surely wrong.

  | Engine | Lines | Mean confidence | Dictionary words | Words another engine also read |
  |---|---|---|---|---|
  | Tesseract (server) | 593 | 0.33 | 39% | 11% |
  | TrOCR (earlier, invents text) | 593 | 0.40 | 78% | 31% |
  | ML Kit (Android) | 442 | 0.37 | 24% | 20% |
  | Apple Vision (iPhone setting) | 731 | 0.93 | 48% | 16% |
  | Vision + language correction | 711 | 0.92 | 63% | 18% |

- **Decision: built, switched off.**
  - "This looks handwritten. Read it anyway? It may contain mistakes." is offered only on schoolwork the server calls handwritten.
  - The page is then read again on the phone: every line is marked as possibly wrong, and every number is held back ("unclear number").
  - It is never offered for health, money or letter papers, and `readOnPhone` refuses them.
  - It is off (`handwritingReading`, `--dart-define=MAGANA_HANDWRITING=true` to try it). At most 24% (Android) or 48% (iPhone) of the words read are even dictionary words.
  - To decide properly: type 5 to 10 notes into `~/magana-private-pages/testset/lessonnote/transcripts/noteNN.txt`, and `lesson_notes.py accuracy` scores word and character error.
- **Safety finding: Apple Vision is sure of handwriting.**
  - Of 89 handwritten lines with digits, Vision put 73 at 0.90 or more (with correction, 66 of 85); ML Kit put none.
  - Offline on the iPhone, a number needs 0.90 plus an agreeing second reading of a crop. Both readings are Vision's, and the phone has no handwriting check.
  - So a handwritten dose read offline on an iPhone could have been said.
  - **Interim fix (DRAFT, for Dr. Amos):** offline on the iPhone, every number on a health paper is held, with "Without the internet, this phone may take handwriting for print, so I don't read numbers on health papers…".
  - Online reading, Android, and schoolwork offline are unchanged.
  - The real fix is a handwriting check on the phone.
- **Faint print, on pharmacy-style labels:**
  - **Fixtures:** synthetic dispensing labels at 720 px, with uneven light and blur. Ink was 90, 60 or 40 grey levels darker than the paper, at two print sizes. There is also the faint thermal slip.
  - **Comparison:** the +7 server and today's, both in health mode.
  - **Same in both:** all lines read, the usual number warnings, the thermal slip gets "faint_print".
  - **Fixed in +8:** the faintest, smallest label no longer gets "Some of this page looks handwritten".
  - **Not fixed:** that label still gets "This looks like handwriting on a health paper… ask the pharmacist", in both versions. On health papers the strict handwriting check still takes the faintest print for handwriting. It is the safe side, so it is left as it is until Dr. Amos's own photo shows what he saw.

### Tests
- `app/test/talkback_test.dart` (5): the hang, the watchdog, waiting for TalkBack, title first, Android Back.
- `app/test/handwriting_offer_test.dart` (8): off by default; offered on schoolwork only; numbers held; never on a medicine label; iPhone health numbers held, school numbers unchanged.

---

## 2026-10-27 · Receipt amounts: the digits without a sign that isn't agreed; a second server engine for WhatsApp (UNREVIEWED)

**Decision (from the previous entry's open question):** when the server's and the phone's readings agree exactly on an amount's digits (commas and decimal point included) but not on its currency sign, Magana says the digits, then "I can't read the currency sign clearly". "Naira" is said only when both readings have "₦" or "NGN". Everything else is unchanged:
- the same amount, sign included: said as printed;
- other digits, or no second reading: "I can't read the amount clearly".
- **Also "sign unclear":** an amount with a sign on one reading only ("8,000.00" against "N8,000.00"), and an unlikely sign both agree on ("₩").
- **Matching order:** each second-reading amount confirms one first-reading amount, exact matches first, then digits alone.
- **App:** the Reader says "Amount: 8,000.00, I can't read the currency sign clearly" and shows "8,000.00 [I can't read the currency sign clearly]". It isn't counted as an unclear number, and the line doesn't get "Unclear." at its end. "What's unclear?" explains it. Diagnostics count these amounts.
- **The 5 synthetic receipts, on the iPhone path** (server against Apple Vision, both from the previous entry): the dark PNG, the only one where the server read an amount, is now said "8,000.00, I can't read the currency sign clearly" (server "#", Vision "₩"). The other 4 are still held back by the server's own rules.

**WhatsApp: a second engine on the server.** WhatsApp has no phone reading, so a second engine on the server does the same check. It is RapidOCR 1.4.4: PaddleOCR's PP-OCR models on ONNX Runtime, Apache-2.0, `second_ocr.py`.
- **Why not full PaddleOCR:** it adds about 3 GB to the image and needs more memory than the 2 GB t3.small has. RapidOCR is about 30 MB of wheels and models.
- **Memory** (Mac, a 1080 × 2340 receipt):

  | Setting | Extra memory while reading | Time per receipt |
  |---|---|---|
  | Default | ~650 MB | 0.5 to 0.9 s |
  | 1 thread, images capped at 1600 px | ~400 MB | ~1.3 s |

  It runs with the second setting in a child process, one photo at a time, so the memory is freed when it exits. It runs only when the first reading has an amount. The photo goes through a pipe and is never written to disk. Any failure means no second reading, so the amount is held back.
- **Rule:** the same as the app's (`amounts.py`).
  - Text message: "[I can't read the amount clearly]", or "8,000.00 [I can't read the currency sign clearly]" with a line warning.
  - Voice note: "unclear number", or the digits, then the warning in the user's language.
  - Hausa, Yorùbá and Igbo wording is a draft pending native review.
- **Measured on the 5 synthetic receipts:** RapidOCR reads all 5 amounts as "#8,000.00", at confidence 0.94 to 0.97, so it doesn't read "₦" either. Where Tesseract's amount survives its own rules ("#8,000.00" on the dark PNG on the Mac), the two agree exactly and it is said as printed, never as naira.
- **A bug the tests caught before shipping:** the server's first pattern let a digit count as a sign, so "48,000.00" would have matched "8,000.00". Fixed; tested.
- **Open:** a small check on the cropped sign itself (matching ₦ against N and #) so that "naira" can be said confidently. Not done.
- Tests: `backend/tests/test_amounts.py` (19, including a WhatsApp photo end to end with the second engine faked, and the real engine in a child process); `app/test/amount_check_test.dart` (20).

---

## 2026-10-27 · Receipt amounts said only when the server and the phone agree; A–D quizzes from Primary 4 (UNREVIEWED)

**Rule (app, `amount_check.dart`):** on a screenshot (found by the phone or the server) or a money paper, the phone also reads the picture itself (Apple Vision on the iPhone, ML Kit on Android). A money amount is said only when the phone's reading holds it character for character, currency sign included. Otherwise: "I can't read the amount clearly" (shown as "[I can't read the amount clearly]"). The first reading is never changed: amounts are only held back.
- **What counts as an amount:** a currency sign followed by digits, or digits grouped in thousands, or digits with 2 decimals. Plain numbers (dates, account numbers) keep the existing number rules.
- **Read only once** (on the phone without the server, or on the web where the phone can't read): no second reading, so no amount is said.
- **Applies everywhere a reading is kept:** a late server reading saved to My library, and queued pages read later, are checked the same way.
- **The currency sign is never guessed:**
  - only "₦" or "NGN" is said "naira";
  - "#8,000.00" and "N8,000.00" are said as printed (before, both were said "8,000 naira");
  - an unlikely sign ("₩", "¥") is held back even when both readings agree.
- **Find a transaction** no longer matches a number or amount that is held back: matching it would reveal what it is.
- **Diagnostics** show how many amounts were checked and how many were held back.

**Measured** (the 5 synthetic receipts from the screenshot entry below; server through /read in money mode; Apple Vision on the Mac with the app's own code):

| Receipt | Server's amount | Vision's amount | Said? |
|---|---|---|---|
| Dark, value under label, PNG | "#8,000.00" | "₩8,000.00" | no: the signs differ |
| Dark, value under label, JPEG | held back by the server | "₩8,000.00" | no |
| Light, value under label | held back by the server | "N8,000.00" | no |
| Dark, value beside label | held back by the server | "N8,000.00" | no |
| Light, value beside label | held back by the server | "₩8,000.00" | no |

- Neither reader got "₦" right on any of the 5: Vision reads it as "₩" (3) or "N" (2), all at confidence 1.00; Tesseract reads it as "#", "N" or "4". So **0 of 5 amounts are said** now. Before this change, the dark PNG's amount was said "8,000 naira": a guess at the sign.
- Every other field on the receipts (recipient, account number, bank, reference, date) is unaffected.
- **Open:**
  - Receipt amounts will stay unsaid until one reader reads "₦" itself. Possible fixes: a "₦"-aware recogniser, or comparing digits only and saying them without a currency. The second needs a decision: the rule is now "agree exactly".
  - WhatsApp has no phone reading: its replies still follow the server's rules alone.
  - These receipts are synthetic; there are no real dark-mode receipts in the test set.
- Tests: `app/test/amount_check_test.dart` (16), `spoken_numbers_test.dart`. In `everyday_more_test.dart` (E3), the statement test now gives a phone reading that agrees.

**Quizzes:** A–D (up to 4 options) for Primary 4–6. Primary 1–3 keeps at most 3. This settles the lesson-notes conflict: Basic 4 and 5 quizzes may have A–D.
- Enforced in 3 places: the backend (`curriculum.BAND_MAX_OPTIONS`, `quizzes.check`), the portal (option limit, "2 to 4 options") and the app (`Band.maxOptions`).
- Tests: `test_quizzes.py` (Primary 2: 4 options refused; Primary 5 and JSS 1: 4 allowed, 5 refused), `test_curriculum.py`, `curriculum_test.dart`.

---

## 2026-10-27 · Screenshots and dark mode: a bank receipt was "too dark" (UNREVIEWED)

A gallery screenshot of a dark-mode bank transfer receipt (white on black) was refused as "too dark". It was judged as a camera photo: the average brightness was low.

**Fixes (server, `reader.py`):**
- **Screenshot detection.** All of: no camera in the EXIF (Make, Model), a flat single-colour background, a phone screen's shape (1.6–2.4), and a screen's exact width in pixels (720 … 1440) or WhatsApp's resize (1600, 2048 or 2560 on the long side).
  - Being strict matters: a first version also took any PNG, or any long shape, and wrongly called 7 rendered test pages screenshots (a statement, tilted pages, wide pages). Their camera checks were then skipped.
- **For screenshots:** no "too dark", blur, tilt, cut-off, shadow or show-through checks; read at full size.
- **Light text on a dark background, camera or gallery:** read inverted. Required: a dark background, bright pixels, those pixels thin strokes (a white page on a dark table survives erosion and is not inverted), and spread over 3 or more of 16 areas (a lamp reflection in a dark photo is one spot).
- **"Too dark"** now needs no readable contrast as well (1st–99th percentile under 100 grey levels).
- **Receipts:** each label is read with its value, beside it or under it, top to bottom ("Amount: ₦8,000.00", "Account number: 0123456789"). This runs after each number's re-read: its crop must not take in the label's row above, which first gave re-reads at 0.27–0.32. The second reading is paired the same way, so they still line up.
- **Money rules, unchanged in substance:**
  - Tesseract doesn't know "₦". It reads it as "#", "N" or "4", which lowers the amount's confidence (0.83–0.87).
  - A number behind one sign now also has its digits read alone, from a crop that starts after the sign. Accepted only if that reading starts with a digit and is the same number. The 0.90 / two-agreeing-readings rules are unchanged.
  - Where "₦" became "4" in one reading ("48,000.00" against "N8,000.00"), the readings disagree and the amount is held back whole, as it must be.
  - A receipt's single date line ("Date: 27 Oct 2026, 11:47") is no longer taken for a statement row missing its amount. That rule still applies with 2 or more dated rows.
- **Results** (synthetic receipts, made-up names and numbers, money mode, through /read):

  | Receipt | Screenshot / inverted | Camera tips | Read |
  |---|---|---|---|
  | Dark, value under label, PNG | yes / yes | none | everything, amount included ("Amount: #8,000.00") |
  | Dark, value under label, JPEG (WhatsApp) | yes / yes | none | everything but the amount: held back ("₦" read as 4 by the re-read) |
  | Light, value under label | yes / no | none | everything but the amount (0.83 and 0.77: under the rules) |
  | Dark and light, value beside label | yes | none | everything but the amount ("₦" read as 4) |
  | A genuinely dark camera photo | no / no | too_dark | unchanged |

  - The 40-page set, the cards, slips and book pages: none is called a screenshot or inverted (all 701 backend tests pass).

**App:**
- A gallery screenshot (a PNG, or a phone screen's shape) is sent exactly as it is: full resolution, never re-compressed, up to 8 MB. Other gallery pictures are shrunk to 2400 px as before. Diagnostics say "a screenshot, sent whole".
- Said, not shown (`spoken_numbers.dart`): "₦8,000.00" / "#8,000.00" / "N8,000.00" is "8,000 naira" (with kobo when there are any); 7 or more digits in a row (account numbers, references) are said digit by digit. The digits are never changed.
- Offline, receipts too (`pairLabels`): Apple Vision gives labels and values as separate lines, out of order. They are paired row by row (beside), or label then the line under it.
- Apple Vision on the same receipt (Mac, the app's own code) reads every value at 1.00, the amount "N8,000.00" included. So on an iPhone without a connection the amount passes the number rules (its crop re-read must still agree).

**Open:**
- The server's amount on receipts depends on how Tesseract takes "₦".
- Ideas, not done:
  - a "₦"-aware reading (per-character confidence), or Apple Vision for money screenshots on the phone when the server held the amount back;
  - a test on real dark-mode receipts (none in the test set).

## 2026-10-27 · 0.1.0+11: why the iPhone read offline, capture that always finishes, one voice at a time, show-through and shadows, Apple Vision offline (UNREVIEWED)

From the tester's iPhone (build 10): "Magana's server isn't answering" at about 11:47 and 11:58; capture that never fired; the previous screen's speech carrying on; "unclear" after every sentence of a thin book page; a torch shine on a card.

**Was 0.1.0+9 or +10 ever installed?** No IPA of +9 was built. The +10 IPA was built by the tester after signing in to Xcode (my own export had failed with "No Accounts"). The phone's build can't be checked from here, so Capture now shows it small under its title ("0.1.0 (11)"), and so does Settings → About.

**"Server isn't answering": what the server saw.**
- `api.magana.ng/health` answered every 30 s all morning.
- Server log for the window (read-only "Server requests" workflow; it prints only times and status codes, never IPs):
  - 11:47:25 a `/read` arrived and was answered **200 OK**, after the app had given up at 8 s.
  - 11:58: no `/read` arrived at all. The upload didn't finish in time; a cancelled upload leaves no log line.
  - No 429 and no 5xx. One 401 (wrong key) at 11:41 came from something else.
- Measured from the Mac: a card takes 1.5–3 s, and a dense or full book-like page 5.4–6.6 s, before any mobile upload.
- **Cause:** the app's 8 s limit covered upload plus reading.
- **Fixes:**
  - The phone waits 25 s, saying "Still reading…" at 5 s.
  - A failed send or a server error is retried once within those 25 s.
  - A 429 is said as it is ("busy this minute" / "today's server readings are used up") and the page is read on the phone.
  - Each case gets its own wording; "isn't answering" is gone.
  - The server now logs each read: status, milliseconds, size and the first 8 characters of the install ID. Before this, Magana's own info lines never reached the log at all.
  - Pilot phones are exempt from the daily cap by install ID (`RATE_EXEMPT_DEVICES`; Settings → tap the version 7 times shows the ID). This uses the ID, not the key, because the key is in every copy of the app.

**Capture always finishes.**
- **The bug:** the old 4 s rule counted only frames where the phone was not moving. Constant small hand shake crossed the movement threshold on every frame, so it never started.
- **Now there are two clocks per attempt that nothing resets:**
  - 4 s after text is first seen, the photo is taken;
  - with no text at all, 8 s after the camera opens. If that photo has no text: "I couldn't find text. Try moving the phone further away", then the next attempt.
  - Capture also has its own timer, so stalled frames can't hold it.
- **Before every photo:** the shutter sound (now also with the iPhone's silent switch on), a vibration, and "Picture taken. Reading…".
- "Hold still" is said at most twice per attempt.
- **Torch glare** (0.5–20% of the view blown out, on paper otherwise below that) turns the torch off, with "The light was shining back off the page, so I turned it off."
- Tests (`small_items_test.dart`):
  - 60 s of constant shake: every capture comes within 4 s with text and within 8 s without, 7 or more captures each way;
  - no text: taken at 8 s;
  - glare: seen; plain paper: not.

**One voice at a time.**
- Every screen now speaks through a speaker bound to its own screen (`route_speech.dart`; `AppScope.of` gives it). A covered or closed screen's words are dropped.
- Every push, pop or replace stops the voice and clears the Touch to hear caption before the new screen speaks. Going to the background (another app, the lock button, a call) stops it too.
- With VoiceOver or TalkBack on, an utterance the screen reader cuts off is not repeated.
- Words said as a screen closes ("Class changed", "Deleted", "Reminder saved") use the app's own voice, after the close.
- Test (`route_speech_test.dart`, a 400 ms-per-utterance voice): Read a page, Everyday papers, My library, Practice quiz, Reader, Quiz and Settings each start talking, then Back. All pass with nothing more said after 100 ms; with the fix switched off, all 8 tests fail.

**Show-through and shadows (server).** Synthetic book page: dark print, the other side's print mirrored at about a quarter of its darkness, with and without a hand shadow.
- **Before:**
  - plain: 6 "missed line" alarms (the new check read the back of the page);
  - with shadow: a garbage line ("epnids 19030…"), a broken line and 5 warnings.
- **Show-through** is measured against the page's own confidently read print:
  - ink under 30% of its darkness is the page behind. Real show-through is about 23%; a blurred smudge on real print is about 45%, and must still be flagged;
  - such words that the OCR was unsure of are dropped;
  - every later ink check ignores that ink;
  - a light row is dropped if it reads better mirrored, or if it is one of several unreadable light rows on a page of print. A lone faint line (a faded dose) is still read or reported, as before.
- **Shadow** is a dark patch left after taking out the light's slope across the page (a fitted plane):
  - at most 0.04 on the 20 photo-like pages, 0.13 with a hand shadow; the threshold is 0.07;
  - a shadowed page is also read on an evened-out copy, and the better reading is kept.
- **After:** both book pages read all 6 lines, with no warnings and nothing from the back.
- **40-page set:** unchanged (0 missed-line or faint alarms, 0 shadow pages, words found 99.7% at 1080 px). The tester's two photos: unchanged.
- Joined-up script makes one piece of ink per word, so a missed line needs 3 pieces now, not 4. The card still gets its alarm.

**iPhone offline reading: Apple Vision instead of ML Kit.**
- Settings: `VNRecognizeTextRequest`, accurate, en-US, language correction off (a number is never "corrected" into a word), on the device.
- Vision's confidence is per line, not per word: each word carries its line's, often 0.3, 0.5 or 1.0. A number still needs 0.90 and an agreeing re-read of a crop around it.
- Same images; Vision run on the Mac with the app's own code (`tools/vision/run.sh`), ML Kit on the Android emulator (`tool/measure_offline.dart`). Counts only for the tester's photos:

  | Image | Apple Vision | ML Kit (Android) |
  |---|---|---|
  | Synthetic script card | 4 lines, all 10 words right ("in all things", "Psalm 37:4"), mean 1.00 | 4 lines, mean 0.60, the number under 0.90, 3 lines unsure |
  | Book page with shadow | 15 lines (9 of them show-through scraps, some at 1.00, one "29"), 6 after the filter | 13 lines, 8 after the filter (2 scraps remain) |
  | IMG_2041 (card) | 6 lines, 27 words, mean 1.00, 1 of 1 numbers at 0.90+ | 6 lines, 25 words, mean 0.85, 0 of 1 |
  | IMG_2042 (boarding pass) | 19 lines, 31 words, mean 0.98, 5 of 5 | 15 lines, 27 words, mean 0.73, 1 of 5 |

- Because Vision gives show-through scraps full confidence, the phone filters by ink instead: a native `inkDepth` (Swift and Kotlin) measures each word's darkness, and the same 30% rule as the server applies (`dropShowThrough`).
- ML Kit is still linked into the iOS app but no longer used there. Its pods still block arm64 iOS simulators, and iOS 26 simulators no longer run x86_64 apps, so the iPad simulator still can't run the app.

**Also:** a "Can't install?" section on magana.ng/android (Samsung Auto Blocker; Tecno, Infinix and itel; Xiaomi, Redmi and Poco; download from Chrome, not WhatsApp; turning protection back on; updates). The version is shown in Settings → About.

## 2026-10-27 · Missed lines are said, not lost; teachers' lesson notes (private, counts only); Basic 4 and 5 (UNREVIEWED)

**Silent line loss.** On the script-font card Tesseract dropped a whole line ("in all things") with no warning: the faint-print check saw one tall band (the card's own edges join every row) and nothing else looked for it.
- New check (`reader.missed_lines`): after reading, the ink no read line or word covers (each box widened by half its own height), inside the text's own area only, with borders and rules taken out (ink running down a column for more than 3 line heights). A line-sized row of at least 4 separate pieces of ink, 3 line heights wide, becomes a `missed_line` spot. The app says "I may have missed a line here, in the middle of the page. Please check it or retake the photo." at its place, and "I may have missed 1 line." in the page summary (`X-Magana-Messages: 3`). Older apps hear it as faint print; WhatsApp says it too. On a money photo it also marks the reading unreliable, as faint regions do.
- Results:

  | Set | Lines read | Missed-line alarms |
  |---|---|---|
  | Synthetic script card | 3 of 4 | 1, exactly where the dropped line is |
  | 40-page set at 720 / 1080 / 1600 px | 381 at 1080 | 0 / 0 / 0 |
  | Small card, thermal slip, handwritten prescription, barcode | | 0 |
  | 1930s handwritten letter, side a / b | 28 / 28 | 1 / 0 |
  | Tester's card (IMG_2041), counts only | 3 | 1 (the tester heard "3 lines") |
  | Tester's boarding pass (IMG_2042) | 10 | 0 |

  - A first version raised 5 false alarms on tilted two-column photo pages: heading letters reached past their boxes when the margin was based on body-text height. A margin from each box's own height fixed it.
- Tests: `test_missed_lines.py` (every card line is read or reported as missed, between its neighbours; old apps get faint_region; no alarms on 6 benchmark pages clean and photo-like, or on the card, slip, prescription and barcode); app `warnings_test.dart`.

**Teachers' lesson notes (Basic 4 and 5), private.** 26 photos, kept in `~/magana-private-pages/`; EXIF-free copies and all derived files (readings, labels, drafts, review sheet) are there too, never in the repository. Read only on this Mac: Tesseract, TrOCR, and N-ATLaS (Q4_K_M GGUF, llama.cpp); nothing sent to any outside service. Counts only. Tool: `backend/scripts/lesson_notes.py`.
- **All 26 are handwritten; none is typed.** Our handwriting check said so for all 26 (25 handwritten, 1 mixed). Because that check is driven by OCR doubt, it was cross-checked: the photos are only 720×1280 (messaging-app size), but printed benchmark pages reduced to the same 720 px still read at 0.92–0.95 confidence with 89–93% dictionary words and are classed as printed, while the notes read at 0.24–0.50 and 22–51%.
- **Inventory:** each photo is one page. From the readings, only 1 subject, 1 class (Basic 4) and 2 topics could be read with confidence; the rest are "unclear". Labels are never guessed, so the inventory needs the teacher, or a typed transcription.
- **Reading test** (type `lessonnote` in the private test set, 26 pages, 593 lines). No ground truth yet, so only proxies; the tool scores word and character error rates once transcripts are added.

  | Kind | Engine | Mean confidence | Real words | Lines flagged unclear |
  |---|---|---|---|---|
  | Typed | — | no typed pages | | |
  | Handwritten | Tesseract (what the app uses) | 0.33 | 39% | 100% |
  | Handwritten | TrOCR (local, optional engine) | 0.40 | 78% | 100% |

  - **Safety finding: TrOCR invents text.** On these notes it wrote fluent English that cannot be on a Nigerian primary lesson note (American and Philippine history topics, a US state department). Its higher "real words" score is invention, not accuracy. Magana's rules hold, since every handwritten line is flagged and its numbers need two agreeing readings, but TrOCR text must never be used for labels, quizzes or explanations. The tool ignores it except to measure it.
- **Draft quizzes: none.** There are no typed notes, and drafting from unreadable handwriting would mean inventing. The step is ready: N-ATLaS (local only, refused for any non-local URL) drafts 5 to 10 A–D questions per topic, each with a word-for-word quote from the notes. A question is dropped if the quote isn't in the notes, the right option isn't in the quote, any number (digits or number words) isn't in the notes, options repeat, or it is over 25 words. Answers are shuffled over A–D, because the model puts them first. Dry run on two public benchmark pages: photosynthesis 5 kept, 1 refused; rainfall (a table of figures) 0 kept, 6 refused.
  - Drafts are marked "DRAFT – needs teacher review" and saved privately with `approved: false`. A test fails if any bundled quiz pack carries either mark. The review sheet (`lesson-quiz-review.xlsx`: question, A–D, answer, source page, the quote, yes / fix) follows the templates review.
  - Open: the app allows 3 options at most for Primary 1–6 (`curriculum.PRIMARY_MAX_OPTIONS`); approved A–D questions would need a fourth option dropped, or that rule changed.
- **Basic 4 and Basic 5** are Primary 4 and 5 (the 9-year Basic Education names: Basic 1–6 is Primary 1–6, Basic 7–9 is JSS 1–3). One level, both names: pickers in the app and the teacher portal now show "Primary 4 (Basic 4)". The ids and quiz packs are unchanged, so classes are not split.

## 2026-10-27 · 0.1.0+10: Touch to hear (boards 10, 10b), tablets and iPad (T1, T2) (UNREVIEWED)

No blind or low-vision tester has used these yet; everything below is from widget tests, an Android tablet emulator and iPad-size renders.

**Touch to hear (screen reader off).**
- One source of truth: every control's Touch to hear words are its screen-reader label and hint (`Labelled`). The first touch, or a finger sliding onto a control, says its name, hint, place and "Tap again to open." (e.g. "Medicine label. Labels and prescriptions. 3 of 9. Tap again to open."), outlines it in thick yellow, and shows the words at the foot for 5 s. A second tap on the same control within 3 s opens it; a long press repeats it.
- On by default until chosen. Board 10b (practice box) appears after the language step, or once at the next start for people who set up earlier; "I use VoiceOver / TalkBack" turns it off. There is no "do you see the screen?" question in setup, so the practice screen is where people choose. Settings has a switch.
- With VoiceOver/TalkBack on (`MediaQuery.accessibleNavigation`) Magana adds nothing: one tap opens (the screen reader's own double tap), and the screen summary is one short announcement ("Everyday papers. 9 choices."), not the voice as well (`touch_test.dart`: no double speaking). With the screen reader off, each screen says its title, its number of choices and "Touch to explore, or say a name."
- Bugs found while building: (1) the Scrollable claims a lone finger at once and ignores hit tests while it drags, so a slide over a list found nothing; one-finger drag-scrolling is now off while Touch to hear is on (as with VoiceOver), controls are found by their on-screen boxes, and a touched control scrolls itself fully into view; this is also the fix for the Everyday list's last card being cut off (test: the card cut off at the bottom is fully shown after one touch). (2) The outline's Stack loosened constraints, so buttons in a row shrank to their text (seen on the T2 render); fixed and tested (`the outline never changes a control's size`).
- "Say a name" on list screens (Everyday, Skills, Practice quiz, My library, Settings), and on Home after the fixed commands: the whole name, or most of its words, opens the control; ties or no match say so. Recognition is English only, as for commands.
- Not yet measured: how fast blind users learn it, and whether the 3 s window suits them. Web (testing only) can't detect VoiceOver, so web VoiceOver users may hear the summary twice.

**Tablets and iPad.**
- One app, laid out by size: a tablet is a shorter side ≥ 600 dp (a phone held sideways stays a phone). Home (T1): 3-column grid, tiles ≥ 170 px, 24 px labels, "Read a page" 200 px with "Lay the page flat. Hold the tablet above it.", speak button 88 px. Reader (T2): landscape puts every line of the page on the left (current line highlighted and kept in view, text 18–48 px, high contrast) beside the reading panel; portrait stacks them; controls 72 px, 20 px text. The page view is hidden from screen readers (the panel reads the same text), and the reading order is back, page, zoom, panel, controls (`tablet_test.dart`). List screens are a centred 720 px column. Capture on a tablet says "Lay the page flat in good light and hold the tablet above it…", same auto-capture rules.
- iOS: device family 1,2 and all iPad orientations were already set. The iPad simulator could not run the app: ML Kit's pods exclude arm64 simulators and iOS 26 simulators no longer run x86_64 apps. iPad sizes (834×1194, 1194×834) were checked with full renders in the Flutter test engine with the real fonts instead; the real iPad was not used (installing a debug build would replace the tester's copy).
- Android: Pixel Tablet emulator (Android 16, 2560×1600), debug build with sample data: T1, board 10 (touched card outlined, caption), 10b, T2, Everyday last card revealed. Android 16 ignores an app's orientation lock on large screens, so tablets must work both ways; the emulator stayed in landscape.
- New strings in Hausa, Yorùbá and Igbo are drafts, like the rest.

**Builds.** APK 0.1.0+10 built (arm64, 35,422,663 bytes), not published. IPA: the archive built (iPhone + iPad, UIDeviceFamily 1,2; build 10) but the export failed, because Xcode had no Apple account signed in ("No Accounts", no "iOS Distribution" certificate). `flutter build ipa` still exited 0, and `build_ios_adhoc.sh` then reported the older 0.1.0+8 .ipa as new; the script now deletes old .ipa files first and fails when none is exported.

## 2026-10-27 · 0.1.0+9: tilt never blocks capture, the server straightens, the church card read twice, diagnostics that say why (UNREVIEWED)

From the tester's 0.1.0+8 diagnostics on the church card (iPhone): page detected, sharpness 92, tilt 0.78, framing said "tilt away" and never took the photo; the Reader showed "God [unclear number] ght" and "3 lines · 3 unclear"; speech ran 1 s for 23 words; the "mixed_page" tip still fired.

- **Tilt is a tip, said once; it never holds the camera back.** The 4 s rule (text steadily in view → take it) now applies whether a page was detected or not, and a hand shake under 1.5 s keeps the clock running (`small_items_test.dart`: never blocked forever, hand shake, tilt never blocks).
- **The server straightens a tilted photo.** On a nearly empty or unsure reading, the photo is turned level (strongest row-by-row ink profile, ±15° in ¼° steps) and read again; kept only if more words come out. Synthetic dose label tilted 8°, 12° and −10°: the angle is found within 0.5° and "Paracetamol" is read each time (`test_script_card.py`). A blank photo is never turned (it used to tie at −15° and cost a second read).
- **Bug found: a sharp card was read twice.** On a sharp photo the card's lines and border merge into one tall ink band; the faint-text recovery read that band again and added every line a second time (synthetic small card, unblurred: 10 lines for 5). Recovered lines are now kept only where no line was already read (`test_small_items.py`, fixture now sharp, as the real card was: sharpness 92).
- **Why the Reader said "unclear number".** On the real card (counts only), the verse number was read at 83%, below the 0.90 number threshold, so "unclear number" in its place is correct, not a bug; the 92–96% words were on other lines. No confident non-digit word is ever turned into an unclear number (`test_script_card.py`: script-font card, school/letter/health). Synthetic script card: "37:4" was read "34:4" at 65% and flagged (number_mismatch), never spoken as digits. Open: its line "in all things" is dropped by Tesseract without a warning.
- **mixed_page:** removed in 0.1.0+8, but that deploy was blocked by a failing CI test (Linux Tesseract read the faint thermal slip differently; fixed in 12074df), so the phone was still talking to the old server.
- **Speech "1 s for 23 words":** the old diagnostics kept only the last utterance's start and end (the page is spoken as several utterances), so 1 s was the last one only. Diagnostics now list the last 15 utterances: exact text sent to the voice, start time, duration, outcome.
- **Diagnostics also show, for each unclear line, why:** the backend's codes and, for a number, the word and its confidence (`diagnostics_test.dart`); and whether the server answered after the phone had already read it.

Test font: Dancing Script (SIL OFL, S42 in the data sources tracker).

## 2026-10-27 · 0.1.0+8: sharper camera photos, the "looks handwritten" false alarm, fewer spoken warnings (UNREVIEWED)

- **Camera photo size** (`capture.dart`, `platform/shrink_photo.dart`, native "shrink"): the camera now uses the 1080p preset, and the phone turns each photo upright and sends it at most **1080 px wide, JPEG quality 85**. **Not the 1600 px asked for, because measurement showed 1600 adds nothing:**

  | Width (quality) | KB per page, 40-page set | Words found | Numbers found | IMG_2041 words | IMG_2042 words |
  |---|---|---|---|---|---|
  | 720 (q90), 0.1.0+7 | 25 (max 32) | 99.3% | 97.0% | 24 | 21 |
  | **1080 (q85), 0.1.0+8** | **37 (max 49)** | **99.8%** | **100%** | **29** | **23** |
  | 1600 (q80) | 56 (max 76) | 99.8% | 100% | 28 | 15 |

  - 1600 px would also need the 4K camera preset, which streams 4K frames for the framing guidance (about 33 MB each on iPhone): too heavy for low-cost phones.
  - The 40-page set is 20 pages (10 benchmark pages and 10 two-column pages), clean and phone-like. Each is scored against its own text.
  - The private photos are counted only, with no text shown.
- **The server now turns photos upright** (`reader.upright`: EXIF orientation).
  - Phone cameras often store the pixels sideways with an orientation tag. The server read them as they were stored, so a real camera upload could reach the OCR sideways. The phone's offline reader already did this.
  - Test: a page saved sideways with tag 6 now reads correctly; it failed before.
  - A photo without a tag is passed on untouched. pytesseract re-encodes a JPEG as JPEG and a copy as PNG, which read differently (a line-end test caught that).
- **"Some lines look handwritten" on printed items:**
  - **Why it happened:** both of the tester's printed photos (a thermal boarding pass and a decorative-font card) were called "mixed", from OCR doubt alone.
  - **What the flagged lines were:** single specks or ornaments, a **barcode** (27–65% of its columns full-height bars), tiny print (8 px), and faint words read at 0.36–0.68 confidence.
  - **Image tests tried, none reliable on the real photos:**
    - per-line baseline: the thermal slip measured 0.119, like jittered handwriting at 0.12;
    - per-word baseline wobble: the thermal slip reaches 0.09, against 0.075–0.126 for handwriting;
    - two-level letter heights: these overlap too;
    - a second reading of each line: some lines jumped, most didn't;
    - pieces per letter: cursive 0.18–0.50, but blurry print measured 0.33–0.89.
  - **What changed** (`handwriting.py`, `reader.py`):
    - A barcode line is left out of the reading (its junk could be read as numbers), with "I skipped a barcode on this page".
    - A single "word" with no digit, or a line under half the page's usual text height, is not judged as handwriting. A line with a digit always is.
    - The page claim "Some of this page looks handwritten" is no longer made. "This page looks handwritten" remains when most of the page is (both sides of the 1930s letter: 21 of 22 and 28 of 28 lines).
    - **Per line nothing changed:** an unsure line keeps the handwriting rules (numbers need two agreeing readings).
  - **Health papers are stricter:** a line with a number whose letters wobble off their baseline (≥ 0.06) is handwritten, however sure the OCR is.
    - The neatly handwritten prescription (Caveat, jittered) read at 0.50–0.95 confidence. **Before, it passed as print and its doses would have been read.** That gap existed before today. It is now withheld, with "ask the pharmacist".
    - No number line on the 20 printed benchmark readings reaches 0.039.
  - **Result on the tester's photos at 1080:** no handwriting warning in school mode. In health mode both get "ask the pharmacist" (the strict check errs safe on faint and decorative print).
  - **Samples, all in tests (`test_handwriting_samples.py`):** a public-domain 1930s letter (2 sides), the jittered Caveat prescription, the two printed fixtures, a medicine label photo and a barcode.
- **Warning fatigue** (`app/lib/warnings.dart`, Reader):
  - Before the page comes one summary: "3 numbers are unclear. 4 lines are hard to read. Say 'what's unclear' to hear where."
  - At each spot, "unclear number" stays in place of digits as before, and a line with other doubt ends with "Unclear." A number warning with no word to mark still says "unclear number" at the line's end.
  - The full warnings come with "what's unclear?" (voice or button), and the current line's warning stays on screen.
  - Which numbers are unclear is unchanged: that is the backend's decision.

  | Reading | Warning sentences before | After | Inline "Unclear." marks |
  |---|---|---|---|
  | IMG_2041 at 720 / 1080 | 7 / 5 | 3 / 2 | 5 / 3 |
  | IMG_2042 at 720 / 1080 | 17 / 19 | 5 / 8 | 13 / 12 |
  | 40-page set at 1080 (506 lines) | 126 | 57 | 73 |

  - "Before" counts what the app said: every tip, the old "Some of this page looks handwritten", the "I'm not sure about N" line, and one sentence for every unsure line.
- **Older apps:** they say "I couldn't read it" for a tip they don't know. The app now sends `X-Magana-Messages: 2`, and the server leaves newer tips (barcode_skipped) out for apps that don't send it (0.1.0+7 and before).
- **Also in 0.1.0+8:** the faint-print retry for offline reading.
- **Not yet:** a retest on the iPhone with 0.1.0+7 (pending), and native review of the new Hausa, Yorùbá and Igbo strings.

## 2026-10-27 · The two real iPhone photos, before and after; faint print on the phone too (UNREVIEWED)

- **The photos** (IMG_2041 and IMG_2042, the tester's own):
  - Converted from HEIC to JPG with the orientation applied and every EXIF tag removed (12 before, 0 after).
  - Kept only in `~/magana-private-pages/testset/work/`, outside the repository. Never committed or uploaded.
  - Read locally only: Tesseract on the Mac, and ML Kit on the local emulator. The emulator copies were deleted after the run.
  - Below are counts only, because one photo carries the tester's name.
- **The size the app really sends:** the camera uses `ResolutionPreset.high`, so photos are about **720 px wide**, not the phone's full 4284 × 5712. The gallery path sends up to 2400. So each photo was read at 720, 1080 and 2400 wide.
- **Server, before (e47a33f) and after (ffc379e)**, in school mode:

  | Photo, width | Before: words / lines / warnings | After: words / lines / warnings | Tips after |
  |---|---|---|---|
  | IMG_2041 @720 | 25 / 6 / 10 | 25 / 6 / 7 | mixed_page |
  | IMG_2041 @1080 | 26 / 5 / 8 | 26 / 5 / 6 | mixed_page |
  | IMG_2041 @2400 | 28 / 6 / 10 | 28 / 6 / 4 | mixed_page |
  | **IMG_2042 @720 (what the app sent)** | **0 / 0 / 0** | **22 / 9 / 25** | faint_print, mixed_page |
  | IMG_2042 @1080 | 11 / 6 / 11 | 11 / 6 / 8 | mixed_page |
  | IMG_2042 @2400 | 34 / 14 / 39 | 34 / 14 / 32 | edge_cut_left, mixed_page |

  - **IMG_2042 at the app's size read nothing before and 22 words after** (the faint-print retry). That is the failure as the tester saw it.
  - IMG_2041 was read at every size, before and after. Its failure was the camera never firing (fixed in ffc379e).
  - Only false warnings went down (line ends and parts of lines). Every number warning stayed: 6 number_mismatch, 1 unreadable_number and 1–2 low_confidence_number on IMG_2042.
  - IMG_2042 reads worse at 1080 (11 words) than at 720 (22) or 2400 (34). A 0.85 trigger instead of 0.75 changed nothing, and normal pages still never trigger (0 of 40), so 0.75 stays.
  - Both photos are classed "mixed_page" (some lines handwritten). That may be wrong for printed items; it needs a look with the tester.
- **Offline on the phone** (ML Kit, emulator API 36): before = without the faint retry, after = with it.

  | Photo, width | Before: words / lines / warnings | After: words / lines / warnings | Time before → after |
  |---|---|---|---|
  | IMG_2041 @720 | 24 / 5 / 2 | 24 / 5 / 2 | 138 → 131 ms |
  | IMG_2041 @2400 | 24 / 5 / 2 | 24 / 5 / 2 | 958 → 340 ms |
  | IMG_2042 @720 | 28 / 14 / 11 | 28 / 14 / 11 (retry tried, not kept) | 772 → 681 ms |
  | IMG_2042 @2400 | 28 / 16 / 13 | 29 / 15 / 13 (flattened copy kept, "faint_print") | 641 → 1,356 ms |

  - ML Kit reads both photos well even at 720 wide, unlike Tesseract.
  - The retry costs about 0.7 s on a 2400 px photo. It runs only when the first reading is faint, and it is kept only if it finds more words. On IMG_2042 at 2400, two number mismatches became low-confidence numbers; both are still "unclear number".
  - The first run times include warm-up, so they are rough.
- **The faint-print retry offline:** it uses the same flattening as the server, with the blur done on an image 1/8 the size: `OfflineChannels.kt` and `MaganaChannels.swift` ("flatten"), `offline_reader.dart` (`readsFaint`, `offlineFlatten`).
  - On the slip fixture the small blur matches the server's: 0 words plain, 18 with either method (Tesseract proxy).
  - Tests: `app/test/offline_faint_test.dart` (5). The Swift version is compiled but not yet run on an iPhone.
- **Open question for the team:** the camera's `high` preset sends 720 px photos. The slip read 34 words at 2400 against 22 at 720. Sending larger photos (the "veryHigh" or "max" preset, scaled to 2400 on the phone) would read more, but each page would cost more mobile data than the 37–98 KB measured in the audit. Not changed: the team should decide.
- **Measuring again:** `app/tool/measure_offline.dart` prints counts only and deletes the photos it read.

## 2026-10-27 · Small cards and torn, faint slips: why the iPhone failed, and the fixes (UNREVIEWED)

- **What happened:** on a real iPhone, Magana failed on two easy items:
  - a small printed church card, held in the hand against a wall;
  - a thermal-printed boarding pass with its left edge torn.
- **Neither photo was kept.** The boarding pass carries the tester's name. Both cases were rebuilt synthetically: `backend/tests/capture_fixtures.py`, and the frames in `app/test/small_items_test.dart`.
- **Causes found (reproduced on the synthetic versions):**
  1. **The camera never took the picture of the card.** The framing check looks for a page that stands out from a darker background and fills at least 30% of the view. Against a pale wall, the wall itself is brighter than the print, so the analyser took the wall for the page. That "page" fills the view, so it said "Move the phone further away" for ever. A small card with a visible edge got "Move closer" for ever instead.
  2. **Faint thermal print read as nothing.** Plain OCR found 0 words on the faint slip (grey print on grey-white paper on a dark table). A plain contrast stretch also found 0, because the dark table already uses the full range.
  3. **The torn edge was neither read nor reported.** Letters cut by the tear came back as other letters ("JARDING" for BOARDING, "DEAT" for SEAT), with no warning.
  4. **False "part of this line is unclear" on every line** of both items. The card's border against the wall, and the pieces of torn letters, counted as unread ink.
  5. **"Move the phone closer" after reading a card with normal-size print.** The rule took "the first pass found little" to mean small print.
- **Fixes:**
  - **Capture** (`app/lib/capture/frame_analysis.dart`):
    - The analyser now also counts where print is: 16 patches at full resolution, 4 of them in the middle.
    - With no page found, a small-looking page, or a "page" that is really the wall around a card (print in at most 8 patches), print in at least 2 patches with 1 in the middle is a small item: hold still, then capture.
    - "Move closer" now only when the print is in a single patch. A real page held too close (print everywhere) still hears "further away".
    - **After 6 s of steady text it captures anyway**, whatever the guidance says. A plain wall with no print is never captured.
  - **Faint print** (`backend/app/reader.py`, `flatten_contrast`):
    - If the reading is still nearly empty or unsure after the usual faint-print recovery, the photo is flattened (divided by its blurred paper, then stretched) and read again. The flattened reading is kept if it finds more words.
    - Every later step uses that copy, including each number's second reading from its own crop, so the "unclear number" rules are unchanged. The tip says "The print is faint, so I darkened it to read it. Check important numbers with a person."
  - **Torn or cut edges** (`edge_cuts`):
    - A line ends at the paper's own edge when the walk to the edge passes only short dark stretches and then a line height of background.
    - It counts as cut when the first word is within half a line height of that edge, or within 1.6 with pieces of letters between.
    - At least 2 lines must agree on the edge, and 40% of lines must be cut. A smudged line end is still flagged as before.
    - Says "Some words at the left edge are cut off." Words are read as they are, never repaired.
  - **Unread-ink checks** (line ends, parts of lines) now look only at each line's own paper, on the photo as taken. Flattening turns noise into "ink".
  - **"Small print"** is now judged by the height of the words recovery found.
- **Results on the synthetic stand-ins:**
  - **Card:** all 5 lines read, with no warnings and no tips. On the phone, it is captured after about a second of steady frames.
  - **Slip:** all 7 lines read (cut letters read as they are), with "Some words at the left edge are cut off" and the faint-print tip. Its numbers (P4 7123, 14C, B2, 06:45) each passed two agreeing readings.
- **No change on normal pages:** 20 benchmark readings (10 pages, clean and phone-like) and 20 two-column readings were neither flattened nor called cut. Two-column words in order stayed at 100%.
- **iPhone audio:** speech now uses the playback category with spokenAudio mode, so it plays with the silent switch on, ducking other sound. It is set again before every utterance, because recording switches the session to record mode, which plays speech through the earpiece. Tested in `app/test/ios_audio_diagnostics_test.dart`; **not yet confirmed on the iPhone with the switch on silent.**
- **Diagnostics** (Settings → tap the version 7 times), in memory only, never an image. For the last attempt it shows:
  - how the capture fired, what the framing said, and the page box;
  - the text patches, sharpness and tilt;
  - the server or phone path, the status code, the server code and time;
  - the tips, and each word with its confidence;
  - when speech started and finished.
  It also shows the server address and the app key's last 4 characters, with a "Check the server" button that calls an endpoint needing the key.
- **Not yet:** a retest on the iPhone with the same card and slip. Offline reading on the phone (ML Kit) has no contrast enhancement yet. The capture thresholds (2 and 8 patches, 6 s) are untuned on a real camera.
- **Tests:** `backend/tests/test_small_items.py` (5), `app/test/small_items_test.dart` (7), `app/test/ios_audio_diagnostics_test.dart` (3).

## 2026-10-26 · The app key is an app identifier: daily caps, rotation, secret checks; build 0.1.0+6 (APK and IPA)

- **Decision:** the APK, the .ipa and the PWA carry the same public app key. It is treated as an app identifier, not a secret.
- **What protects the server:** the limits that already existed per minute (per IP and per phone), plus new daily caps on reading, speech and Explain. The caps are 300 a day per phone and 3,000 a day per IP; over one, the app says "You've read a lot of pages today…" (`daily_limit`). The caps are in memory, so a restart resets them.
- **Rotating the key:** a new key can be set while the old one keeps working, for up to 14 days (`*_PREVIOUS`, `*_PREVIOUS_UNTIL`). A missing date, or one more than 14 days away, refuses the old key. Steps are in docs/DEPLOY_AWS.md §8d.
- **Tests:** `test_api_key.py` (3 new), `test_ratelimit.py` (3 new), `test_bundle_secrets.py` (3).
- **Builds checked:**
  - **APK** (`app-arm64-v8a-release.apk`, 35,225,883 bytes) and **IPA** (`Magana.ipa`, 24,034,617 bytes): the compiled app code holds `https://api.magana.ng` (3 times) and the app key (once), and no emulator or localhost address.
  - `scripts/check_bundle_secrets.py` found no secret in the APK, the IPA or the PWA (`app/build/web`).
  - It checks 9 patterns (AWS, private keys, Hugging Face, OpenAI-style, GitHub, Google, Slack, Meta tokens), 7 names of server secrets, and the 6 secret values kept on this Mac.
  - The server's own secret values (Ibà, Explain, WhatsApp) aren't on this Mac, so they were checked by pattern and name only. Pass a copy of the server's `.env` with `--env` to check the values too.

## 2026-10-26 · iOS: first Ad Hoc build (UNREVIEWED, not yet on an iPhone)

- **Set up:**
  - The iOS project was created with bundle ID `ng.magana.app`, team 7MB7UQXJB4 (Daniel Jemiri, Individual; never the Locomex team), automatic signing.
  - Minimum iOS 15.5, because ML Kit text recognition needs it. CocoaPods installed 16 pods.
  - Plain usage strings for the camera, microphone, photo library and speech recognition.
  - The Magana app icon and the Magana launch screen, the same artwork as Android. Android's icons came out byte-identical.
  - `docs/IOS.md` has the Diawi steps and the steps for Xcode over a cable.
- **Build:** `scripts/build_ios_adhoc.sh` made `app/build/ios/ipa/Magana.ipa`, 24,041,745 bytes (23 MB), version 0.1.0+5.
  - Profile "iOS Team Ad Hoc Provisioning Profile: ng.magana.app", covering 2 registered devices, expiring 4 Apr 2027. `get-task-allow` is false.
  - The script found no API key, web key, private key or AWS key inside the .ipa.
- **What iOS needed** (`ios/Runner/MaganaChannels.swift`): the Android-only channels, rewritten in Swift.
  - The upright photo and number crops for offline reading.
  - The encrypted queue, with AES-GCM and a Keychain key for this device only. Its format is the same as Android's.
  - The on-device speech check and the phone model for problem reports.
  - Without these, offline reading would have silently been off on iPhone.
- **Children's speech never goes to Apple:**
  - speech_to_text 7.5.0 sets `requiresOnDeviceRecognition` whenever Magana asks for on-device recognition (checked in its source), and iOS then never sends that audio to Apple.
  - Under-18s have no other Apple step (`voiceSteps`, tested in `app/test/ios_test.dart`).
  - A plugin detail: if on-device recognition is unsupported, the plugin reports an error but doesn't stop. Magana checks support first (`onDeviceAvailable`), and the request still carries `requiresOnDeviceRecognition`.
- **Found:** ML Kit on iOS gives **no confidence** for any word. Offline on iPhone, every number is therefore "unclear number", which fails safe. The page gets one spoken warning instead of a warning on every line. **Needs Dr. Amos and Nurse Balogun's review**, like the rest of offline number safety. Android is unchanged: it always has confidence.
- **Voices** (Apple's catalogue, read on macOS 26): 41 English voices (en-AU, GB, IE, IN, US, ZA). There is no Hausa, Yorùbá, Igbo or Nigerian English voice.
- **VoiceOver:** the same Flutter semantics as TalkBack, so the labels and the reading order are the same. Not yet tried on an iPhone. Likely differences to check:
  - the escape gesture (two-finger Z) on sheets and dialogs;
  - announcements (`liveRegion`) are less reliable on iOS;
  - the Headings rotor should list our headers;
  - the app's own voice and VoiceOver can talk over each other, as with TalkBack.
- **Not done:** no iPhone has run it, and the iOS simulator can't build it on this Mac (ML Kit has no arm64 simulator build). Spoken reminders and "Open with Magana" for PDFs are Android only.

## 2026-10-26 · Report a problem (board 9) (UNREVIEWED)

- **What changed:**
  - The app has a Report a problem screen, reachable from Settings, by saying "report a problem" on Home or in the Reader, and from Explain.
  - It offers four choices: "It read something wrong", "It was hard to use", "It was too slow", "Something else".
  - Adults may add a voice note, which stops itself at 60 s. Under-18s see no recording option, and the server refuses a voice note from them too.
  - "Include this page's text" is off by default and never offered in a Classroom session. A photo is never sent, and extra fields are refused.
  - Reports are stored with the app version, phone model, language and screen, and kept 180 days. They show in the team's new **Reports** page, which Support can view. Playing a voice note is logged.
  - support@ gets one email per report, which never includes the page text or the voice note.
  - The support email in About and Settings is now a tappable mailto button.
- **Changes from the board:** the board's "Hold to say more" is a tap-to-start, tap-to-stop button. Holding is hard with TalkBack (double-tap and hold).
- **Bug found and fixed:** the app treated any answer other than 200 as an error. A new report (201 Created) would have shown as failed. It now accepts any 2xx.
- **Tests:** `backend/tests/test_reports.py` (8), `app/test/report_problem_test.dart` (10), and a portal end-to-end test of Reports for Support.
- **Not yet:** recording on a real phone (AAC at 32 kbit/s, about 240 kB a minute), and native review of the new Hausa, Yorùbá and Igbo strings.

## 2026-10-26 · "Did you need help?" (board 8) and a real "Done without sighted help" figure (UNREVIEWED)

- **Before:** nothing wrote the portal's `learner_stats`, so "Done without sighted help" had no real source. It showed only test data, and it was worked out as unaided ÷ pages read. "Share my score with my teacher" sent nothing.
- **Now:**
  - After a page (its last line heard, or 80% of its lines), a PDF or a quiz, the app asks "Did you read this page on your own?" at most once a day. The answers are "Yes, on my own", "I needed some help" and "Skip (don't ask today)", by voice in the app language (English words always work) or by tap. Closing the sheet counts as Skip. Never asked in a Classroom session.
  - The phone keeps only the date, the task (page, PDF, quiz) and the answer, for 90 days (`app/lib/help_check.dart`).
  - A learner in a class who has "Share my score with my teacher" on sends, per day, only pages read, done on their own and with some help (`POST /learner/progress`). Extra fields are refused. Days are replaced, never added twice. Under-18s waiting for consent and Classroom sessions are refused. Adults and learners who don't share keep everything on the phone.
  - The portal's figure is now own ÷ (own + some help), and shows "No answers yet" until there is an answer (Home, Learner progress, Learner page).
- **Found and fixed:** the learner links in the Learner progress table were under 48 px. No test had rows there before.
- **Tests:** `backend/tests/test_help_progress.py` (5), `app/test/help_check_test.dart` (10), a quiz test, and a portal end-to-end test.
- **Not yet:** the voice words for Hausa, Yorùbá and Igbo (e.g. "taimako", "ìrànlọ́wọ́", "enyemaka") are drafts for native review. The 80% rule is not tested on a real phone with TalkBack.

## 2026-10-26 · Explain fails safe: every marker exactly once, one retry, English only (UNREVIEWED)

- **What changed** (`backend/app/explain.py`, `placeholders.py`):
  - A ⟦N⟧ marker left out is now refused. Before, it was allowed, followed by "The exact numbers are on the page", which went against CLAUDE.md rule 1.
  - Mangled markers are refused too ("⟦N 4⟧", "[N4]", "⟦Nl⟧", half a marker).
  - A refused answer is asked for once more at temperature 0. If that is refused too, the app says "I couldn't explain this page safely. Here it is read again." and reads the page.
  - English goes only to the Magana LoRA, never to the base model.
  - Hausa, Yorùbá and Igbo answer "Explain in <language> is coming. You can hear it in English." with a "Hear it in English" button, or the learner can say "English" (`EXPLAIN_LANGS`, default `en`).
  - Tests: `test_explain.py` (10 new), `app/test/learner_test.dart`.
- **Why the left-out rule mattered:** the saved English LoRA answer for `03_fractions` passed the old check with 7 of 11 markers left out (it kept 4; corrected 2 Nov from "4 of 10 left out", counted on the saved answer with today's masking). It said "Exercise 4 asks about a part of a loaf of bread, and Exercise 2 about water in a tank": the markers it kept were put back in the wrong places. That is an unsafe answer that would have been spoken. Under the new rule it is refused.
- **The 20-prompt set** (5 schoolwork pages × 4 languages, the answers saved on 25 Oct; `benchmark/explain/failsafe_report.py`, output in `results/2026-10-25-kaggle-t4-magana-lora/failsafe.json`):

  | Model | Spoken | Safely refused | Unsafe spoken | Spoken under the old rules |
  |---|---|---|---|---|
  | Magana LoRA, English | 2 | 3 | 0 | 4 |
  | Magana LoRA, all 4 languages | 2 | 18 | 0 | 13 |
  | Base N-ATLaS, all 4 languages | 2 | 18 | 0 | 6 |

  - "Unsafe" is two checks: an automatic one (any number or number word in the spoken text that the page doesn't have), and my reading of each of the 4 spoken answers for numbers in the wrong place. All 4 are correct. The base model's photosynthesis answer leaks prompt wording ("represented by the marker 48 hours").
  - **Limits:** these are single greedy answers, so the retry at temperature 0 couldn't be replayed. That needs the model running. 5 English prompts is a small set. No native speaker has rated any answer.
- **Production: Explain stays off.** Unsafe = 0 on this set, but there is no approved host (`APPROVED_HOSTS` is empty). A GPU host costs money and needs agreeing first. When one exists, English can be turned on with the LoRA and `EXPLAIN_LANGS=en`.

## 2026-10-26 · A digit inside a word on Hausa, Yorùbá and Igbo pages is an unclear letter, never a number (UNREVIEWED)

- **Rule:** on a page found to be Hausa, Yorùbá or Igbo, a word with lowercase letters and a digit ("uz9", "9zo", "n'9") is marked for Spell word. It is said as "unclear letter", never as a number, and gets no number warning. Spell word says the digit as "unclear letter". The word is shown as read and never changed.
  - Not affected: digits alone ("9", "929"), a number with its unit or an ordinal ("500mg", "2nd"), and capitals with digits ("SS2", "JSS3", "B12", "N500").
  - English pages are never touched.
  - Applied on the server (`letters.digit_in_word`, `safety.letters_not_numbers`), on WhatsApp, and offline on the phone. The phone now finds the page language from the same word lists (`app/lib/offline/page_letters.dart`, generated by `scripts/gen_offline_language.py`) and gives the page warning offline too.
- **The 37 cases** (`backend/tests/fixtures/letters/ig_digit_cases.json`, `scripts/digit_letter_cases.py`): Tesseract `eng` read ọ as "9" 37 times on the 10 phone-like Igbo pages (and 16 times on the clean ones). They break down as:
  - **30 are the word "ọ" (he, she, it) read as a lone "9".** The rule doesn't cover these, as specified ("numbers standing alone still follow the verbatim rule"). At confidence ≥ 0.90 with an agreeing re-read, they would be read out as "9".
  - **2 are "ọzọ" read as "929"**: digits only, so also a number.
  - **5 are a 9 inside a word** ("9z9," twice, "9zo", "9z0", "uz9"). All 5 are now unclear letters. The clean pages add "9z90," twice. Tests: `test_digit_letters.py` (80) and `app/test/digit_letters_test.dart` (5).
- **With the server's re-read**, Igbo pages are read again with the `Latin` model: 0 of the 53 "9"s remain. The rule matters where that re-read doesn't happen: Hausa and Yorùbá pages, a server without the model, and offline reading. ML Kit on Igbo pages has not been measured.
- **Open question for the team:** a lone "9" on an Igbo page may be the word "ọ". Should it get "unclear number" there? Today it is read verbatim, like any number.

## 2026-10-26 · Email: bounces and complaints handled, sign-in code limits confirmed

- **What changed:** every email now goes through the SES configuration set `magana-default`. Its bounces and complaints come back through SNS to `/internal/ses-events`. A hard bounce or a complaint stops all mail to that address; the portal shows "We couldn't deliver to this address"; invites and resends to it are refused. A weekly check alerts at bounce rate > 2% or complaint rate > 0.05%. Details in docs/DEPLOY_AWS.md §8c.
- **Safety of the endpoint (tests, `backend/tests/test_ses_events.py`, 30 tests):** messages with another key, another account's topic of the same name, a changed body, an age over 1 hour, a certificate URL not on `sns.<region>.amazonaws.com` or over http, or an unknown signature version are all refused (403) and change nothing. A SubscribeURL outside SNS is never visited. Logs show a masked address and never the subject: checked with a bounce whose subject holds a sign-in code.
- **Sign-in code limits, measured in tests:** 10-minute expiry, 5 codes per address per hour, 45 s between codes. **Bug found and fixed:** a successful sign-in deleted the address's code record, which reset its hourly count, so one person could get more than 5 codes in an hour. The record now stays, marked used.
- **A sign-in for an undeliverable address** gets the same answer as any other request, so the answer still never tells whether an email has an account.
- **Not yet done on AWS:** `scripts/setup-ses-events.sh` must be run in CloudShell (this Mac has no Magana AWS credentials). Until then, mail is sent without the set, with a CRITICAL log line. Not yet tested against real SES: run the mailbox simulator test in §8c afterwards.

## 2026-10-25 · Website: the page loader no longer jumps to 100%; timed on video

- **The problem:** on a normal connection, the page loaded in about 100 ms, so the loader showed "100%" at once and vanished at its 0.8 s minimum. No dot was seen popping in order.
- **The fix** (`website/components/loader.ts`):
  - The shown % and dots move toward the real progress at most 10% per 100 ms, and never ahead of a minimum fill time: 1.6 s on the first visit in a session, 1 s on a refresh or later visit.
  - Then "magana" holds complete for 0.3 s, and the loader fades.
  - Slow connections follow the real progress, and "Slow connection. Still loading…" appears at 8 s.
  - Reduced motion keeps the fill without the pop or the fade.
- **Recorded on video** on the live site (`website/scripts/loader_video.mjs`, Chrome, cold cache). Times are from when the loader's script ran:

  | Visit | Dots appear | Full | Gone (then fade) | "Slow connection" |
  |---|---|---|---|---|
  | Normal, first visit | one at a time, every 67–117 ms, from 294 ms | **1,610 ms** | 1,910 ms | no |
  | Normal, refresh | one at a time, every 67–83 ms | **1,213 ms** | 1,513 ms | no |
  | Slow 3G (2 s latency, 400 kbit/s), first visit | 1–7 by 3.6 s, then pauses while the browser waits for files (8 at 5.5 s, 10 at 7.9 s) | 8,680 ms | 8,980 ms | **yes, at 8 s** |

  - No two dots ever appeared in the same frame.
  - The loader was first painted at 0.76 s on a first normal visit, 0.26 s on a refresh, and 2.5 s on Slow 3G.
- **Tests** (CI, website e2e): every dot in order, never more than about 10% per 100 ms, a first-visit fill of at least 1.6 s with the 0.3 s hold, at least 1 s on a refresh, and with reduced motion the fill still in order without transitions.
- **Status:** live.

## 2026-10-26 · Reading fixes from the white paper audit: two columns, local-language letters, offline reading, capture (UNREVIEWED)

> **Unreviewed.**
> - For Nurse Balogun: a photo may now wait on the phone, encrypted (PRIVACY.md, "Reading without internet").
> - For Dr. Amos: offline number checks, which use the same 0.90 threshold plus a second reading from a crop.
> - The word lists and the new Hausa, Yorùbá and Igbo strings need native speakers.

Boards 5c, 5d and 5e. The measurements below are on the Mac, the Android emulator (arm64, Android 16) and team-made or openly licensed pages. **No real phone and no real photographed textbook page has been used yet.**

### Two-column pages (board 5c)

- **What changed (`backend/app/layout.py`):**
  - A vertical gutter is found from the word boxes. Lines are split at it, and column 1 is read top to bottom, then column 2.
  - Titles that run across both columns stay in place.
  - Columns are accepted only when every column reads like paragraphs (2.5+ words a line, a fair width), so tables and statements are unchanged.
  - Headings are text 1.3 times taller than body text, or a short line with strokes 1.25 times wider (bold).
    - Ink density did not work: blur hid it.
    - Stroke width did: headings measured 1.3 to 2.0 times body text, body lines at most 1.2.
- **Measured** (`backend/scripts/column_order_test.py`; 10 team-written two-column pages in `benchmark/columns/`, drawn at 300 dpi, clean and made phone-like):

  | | Words in the right order, before | After | Headings found | Wrong headings |
  |---|---|---|---|---|
  | Clean | 64.3% | **100%** | 30/30 | 0 |
  | Phone-like | 55.5% | **100%** | 30/30 | 0 |

  - The 10 one-column benchmark pages are read in exactly the same order as before (10/10), with no headings found on them, clean or phone-like.
  - A test checks that a table-like page with short cells is not split.
- **App:**
  - "Column 1 of 2 · Line 2 of 9", spoken as "Column 2 of 2" on entering a column, with headings spoken as "Heading: …".
  - "Next column" button, a small page map (visual only), and Headings, Columns and Tables jump chips (64 px, not the board's 48, by the portal and app rule).
  - "Speak a command" in the Reader: next, back, repeat, pause, read, next column, headings, spell.
- **Not done:** real photographed two-column textbook pages. The script takes them with `--photos DIR` (a `.txt` of the right reading order beside each photo).

### Hausa, Yorùbá and Igbo letters (board 5d)

- **Test set:** 10 pages per language (`benchmark/letters/`): Wikipedia extracts (CC BY-SA 4.0) chosen to hold the special letters, drawn in DejaVu Sans (which has every letter), clean and phone-like. Script: `backend/scripts/letter_ocr_test.py`.
- **Special letters kept, by model** (phone-like pages, the tessdata_fast models Magana installs; clean pages were within a few points, and the larger "best" models were no better where it matters):

  | Language (letters on the 10 pages) | `eng` (before) | `Latin` script model | `yor` |
  |---|---|---|---|
  | Hausa ɓ ɗ ƙ ƴ (213) | **0** | **0** | n/a |
  | Yorùbá ẹ ọ ṣ (1,095) | 0 | 475 (43%) | **801 (73%)**: ṣ 131/131, ẹ 391/438, ọ 279/526 |
  | Igbo ị ọ ụ ṅ (1,213) | 0 | **426 (35%)**: ọ 426/426, ị and ụ 0/787 | n/a |
  | Yorùbá tone marks (3,237) | 346 (11%) | 3,070 (95%) | 2,743 (85%) |

  - **What the letters became with `eng`:** ƙ→k, ɗ→d, ɓ→b; ẹ→é or e; ọ→o or d; ụ→u or y.
  - **Igbo ọ was read as the digit "9" 37 times.** A letter can become a number.
  - No Tesseract model exists for Hausa or Igbo (tessdata has `yor` only).
  - Memory and time per page on the Mac: `eng` 112 MB, 1.3 s; `yor` 125 MB, 2.3 s; `Latin` best 433 MB, 4.3 s; `Latin` fast 372 MB, 2.2 s (same Igbo result as best).
- **What changed (`backend/app/letters.py`):**
  - The first (`eng`) reading decides the page's language from function words, with accents ignored.
  - That decision was right on 30 of 30 pages, and none of the 10 English benchmark pages was taken for another language.
  - A Yorùbá page is read again with `yor`, an Igbo page with `Latin` (both from tessdata_fast, pinned in the Dockerfile). Numbers are still re-read with `eng`, independently.
  - Every Hausa, Yorùbá or Igbo page gets one spoken warning ("Hausa page. I can miss letters like ƙ, ɗ and ɓ…").
- **Marked words.** A word is marked when the word list has a spelling with a special letter it lacks. Lists in `content/word_lists/`: Wiktionary plus Wikipedia word frequencies, with the test articles left out, CC BY-SA 4.0. Nothing is ever changed.
  - The first lists marked far too much: 70% of marks fell on correct words, because Hausa "da" (and) has the twin "ɗa" (son).
  - A list spelling is now kept only if it is at least 25% of that word's uses in Wikipedia. The 25% was fixed before scoring.

  | Pages (phone-like) | Words that lost a letter, marked | Marks on words that were right |
  |---|---|---|
  | Hausa | 171 of 185 (92%) | 44 of 215 |
  | Yorùbá (after `yor`) | 164 of 328 (50%) | 110 of 274 |
  | Igbo (after `Latin`) | 448 of 456 (98%) | 35 of 483 |

  - The board's example "kaya" is **not** marked: Wikipedia writes "kaya" 2,972 times and "ƙaya" 170 times.
  - Igbo pages still get many marks (about 48 a page), because ị and ụ are lost.
- **App:**
  - Marked words are highlighted and named after their line ("These words may be missing a special letter: …").
  - "Spell word" says each marked word letter by letter. "Ask someone" says to check with a person who reads the language.

### Offline basic reading (board 5e)

- **What changed:**
  - ML Kit on-device text recognition (Latin, bundled in the app) and the phone's voice. The photo goes to the phone's private cache only while it is read.
  - Offline reading starts when there's no internet, or the server fails or takes more than 8 s.
  - Banner "No internet. Reading on this phone." (or "Magana's server isn't answering…"), and the note that tables, columns and Explain need internet. Explain is hidden offline.
- **Number safety offline:**
  - A number below 0.90, or with no confidence, is "unclear number".
  - Every number is read a second time from a crop around it and its neighbours (Android: `OfflineChannels.kt`). If the readings differ, it is unclear.
  - A money page with an unreliable amount keeps only what passed, as on the server.
  - Text touching the photo's edge is reported.
- **"Full reading when online"** (on by default): the photo waits encrypted (AES-GCM, key in the Android Keystore), at most 20, the oldest dropped and the person told. When the phone is online again, the server's reading goes to My library and the photo is deleted. A slow server's late answer is saved the same way. Classroom accounts never keep a photo.
- **Time to first spoken word** (emulator, profile build, the team-made medicine label made phone-like, 1,240×317 px; from sending the photo to the Reader's first word):

  | Run | Online (live server, London) | Offline (on the phone) |
  |---|---|---|
  | 1 | 4,968 ms | 2,700 ms |
  | 2 | 4,265 ms | 2,227 ms |
  | 3 | 4,534 ms | 2,325 ms |

  - Offline marked 4 numbers unclear on this label, including "500" in "Paracetamol 500 mg". The server's full readings read them all, so offline is safer, not as complete.
  - The three queued pages came back as full readings in My library when airplane mode was switched off.
- **A release build broke offline reading:** code shrinking (R8) renamed classes ML Kit finds at run time (a NullPointerException in the plugin). The app fell back to "I couldn't reach Magana", so nothing unsafe was said. Fixed with keep rules (`android/app/proguard-rules.pro`), then checked again on the emulator with the release APK: offline reading and the queue round trip both work.
- **APK size** (release, split per CPU):

  | APK | Before | After | Change |
  |---|---|---|---|
  | arm64-v8a | 22,137,494 bytes | 35,225,827 bytes | +13.1 MB (+59%) |
  | armeabi-v7a | 19,875,078 | 28,654,425 | +8.8 MB |

  - The bundled ML Kit model is the cost. The unbundled one (through Google Play services) is smaller, but it downloads the model when first used, so it was not chosen.

### Capture

- **Tilt**, from the page's own edges, not a motion sensor. The page's top 15% narrower than its bottom: "Tilt the top of the phone away from you". The other way round: "…toward you".
- **Blur while framing:** the strongest edges (95th percentile of the Laplacian) in 4×4 patches with print. Below 20, the cue is "Blurry. Hold still" and there is no auto-capture.
  - The threshold comes from rendered pages at the camera's size: sharp about 200, light blur (σ 0.8) 28 to 64, σ 1.5 11 to 18.
  - **Not yet tuned on a real camera.**
- **Gallery photos:** words touching the photo's edge give "Part of the page is cut off at the right" (server `reader.cut_off`, and offline).

### Tests

- **Backend:** 501 passed (11 new: columns, the one-column and table pages unchanged, headings, cut-off, page language, marks never changing words, the model choice, numbers still re-read with `eng`).
- **App:** 215 passed (14 new: column order, Next column and headings, the letter check and Spell word, offline reading with unclear and mismatched numbers, the money rule, cut-off, a slow server, Classroom never queuing, the 20-photo queue, tilt, blur, sharpness), with `expectAccessible` on the new Reader states.

---

## 2026-10-26 · Audit measurements: two-column pages, local-language letters, data per page (UNREVIEWED)

From the white paper audit (docs/WHITE_PAPER_AUDIT.md). Mac, Tesseract 5.5.3 `eng` (production's engine and language), team-made pages only. Nothing was changed.

- **Two-column pages are merged.** Two columns of three lines, about 1,240 px apart, came back as three lines, each joining the left and right columns ("LEFT one: plants need light. RIGHT one: the heart pumps."). Lines are ordered by their top edge only (`reader.py`), so columns are never read one after the other.
- **Hausa, Yorùbá and Igbo letters are lost, sometimes without a warning.** One clean line each, in a font that has the letters:
  - Yorùbá "Ọmọ náà ń ṣeré nínú ọgbà." came back as "Omo naa Nn seré ninud ogba." (0.70, warned).
  - Hausa "Ƙasar … ɗalibai" came back as "Kasar … dalibai" (**0.92, no warning**).
  - Igbo "Ụmụaka … akwụkwọ" came back as "Umuaka … akwukwo" (**0.87, no warning**).
  - Only `eng` data is installed (`backend/Dockerfile`).
- **Data per page read** (`/read`, three benchmark pages made phone-like):
  - Live camera size (about 1280×720, q95): 35.5–37.9 KB up.
  - Gallery size (2400 px wide, q88): 85.0–96.1 KB up.
  - Response: 1.2–2.2 KB gzipped (7.9–17.3 KB raw).
  - Word recall was the same at both sizes (39–60 of 41–61 words; about 10 pt print).
  - Simulated photos compress better than real ones, so real uploads will be larger. Not yet measured on a phone.
- **Status:** open. Fixes are proposed in the audit; none made.

---

## 2026-10-26 · Teacher portal at full width; Invite a teacher in a modal; blurred backdrop for every dialog (UNREVIEWED)

- **Full width everywhere:** the shared content wrapper's 1100 px cap is gone for the whole portal (teachers and the Magana team). The main area fills the space beside the sidebar with 32 px top and 40 px side padding (16 px on phones). Checked at 1440 and 1280 px on Home, Uploads, My classes, Quizzes, Attendance, Learner progress, Consent records, School details, Help and Teachers.
- **Framed tables** are now one class (`.table-box`, a 2 px ink box with a beige header and #D9D5CB row lines), used on Teachers and the team admin tables.
  - Names wrap only between words; emails may break anywhere.
  - Row buttons sit side by side (8 px gap, wrapping only when the cell is too narrow), with a 300 px Actions column, so at least two fit on a line at 1280 px.
- **Invite a teacher** (board "Teachers + Invite modal"): "+ Invite a teacher" (`aria-haspopup="dialog"`) opens a modal in place of the inline form.
  - Fields: Full name, Email (with the "Any email works" hint) and Role, a native select with the chosen role's description.
  - Classes are real checkboxes styled as 48 px chips. A school with no classes sees "Add classes later from My classes." instead.
  - Errors show under their field and are announced. The same email again gives an inline error, and the server sends no second invitation and logs one `staff_invited` (new backend test).
  - On success the modal closes, "Invite sent to …" is announced and the row shows Invited.
  - "When you remove a teacher…" is now an amber note under the table.
- **Every dialog** (the shared `Dialog`, so team admin and teachers alike) has the board's look: white, 22 px corners, a shadow, and a dimmed rgba(20,23,26,0.40) backdrop blurred 6 px that covers the sidebar too.
  - With `prefers-reduced-transparency: reduce`, or without `backdrop-filter`, it's just the dim.
  - `showModal()` already makes the page behind inert, so no extra `inert` or `aria-hidden` is needed (an `inert` app root would also disable the dialog, which sits inside it). The page behind doesn't scroll.
  - The focus trap, Escape/×/Cancel/backdrop close and focus return are unchanged.
- **Home:** the quick actions have the board's amber icons (decorative, hidden from screen readers).
- **Tests:** backend 490 passed (1 new). Portal end-to-end 48 passed, with new checks for the modal's focus, the role descriptions, the class chips, the blurred backdrop covering the sidebar, the scroll lock, the inline duplicate error, a backdrop click closing it, and axe with the modal open.

---

## 2026-10-26 · Team admin pages at full width; the activity log keeps who did it (UNREVIEWED)

- **Who never shows "(deleted)":**
  - The log looked up each actor's name in the accounts *when shown*. An actor whose account was gone (for example a principal whose not-confirmed school was deleted after 30 days) showed "(deleted)".
  - Each entry now stores the actor's name, email and role **when it's written**, which fits an append-only log. Older entries were filled in from the accounts at start-up.
  - A removed team member's entries still show their name and email, with "(removed)" after the name.
  - A deleted applicant shows as "School applicant", with no name or email, as the 30-day deletion promises.
  - Learners never get a snapshot: their names don't go in the log.
  - Test: an approval by a reviewer, an older entry without a snapshot, then the reviewer removed: both entries still say who it was.
- **Full width:**
  - Every team admin page now fills the space beside the sidebar, with 40 px side and 32 px top padding. Before, it was capped at 1100 px and centred, which left a narrow column on wide screens.
  - Checked at 1440 and 1280 px on Schools to approve, Approved schools, Not approved, Activity log, Magana team and My account.
  - Teachers' pages are unchanged.
- **Tables on team admin pages** (board "Activity log + details"):
  - A 2 px ink box with 16 px corners on white, the header row on #EDEAE1 with 16 px bold text, and rows divided by #D9D5CB.
  - Second lines are 15 px #3D434A (10:1).
  - The row being viewed stays highlighted (#F3F9F5) while its panel is open: the panel's backdrop is lighter so the highlight shows.
- **Filters:** Search grows (at least 280 px) and Action is about 200 px, both with 2 px ink borders. They stay 64 px tall, not the board's 52 px, because the portal's rule and design check are 64 px for every field and button. The "View details" buttons stay 64 px for the same reason.
- **"Magana staff only" badge** under the logo on every team page. It uses #A11B12 (7.8:1 with white), not the board's #B42318, which is only 6.6:1 and below the 7:1 rule.
- **Wording:** "First owner made" is now "First Magana admin made". The other user-facing "owner" text (My account, the server setup command, the privacy notice) now says Magana admin; the stored role is still "owner".
- **Tests:** backend 489 passed (1 new). Portal end-to-end 48 passed, with new checks for the badge, the 40 px right edge at 1280 px, the open row's highlight, no "(deleted)", and axe.

---

## 2026-10-26 · Add a team member: a modal, at most 2 Magana admins, no duplicate invites (UNREVIEWED)

- **Modal** (board "Team members + Add member modal"): "+ Add team member" (`aria-haspopup="dialog"`) opens a native modal `<dialog>` in place of the inline form. The "Extra protection" box stays.
  - Fields: Full name, Email (format checked) and Role, a native `<select>` (TalkBack and VoiceOver read it well) with the chosen role's one-line description under it.
  - Focus starts on Full name and stays inside. Escape, ×, Cancel and a click on the dimmed backdrop all close it, and focus goes back to the button.
  - The backdrop covers the sidebar too, and the page behind doesn't scroll.
  - Errors show under their field, linked by `aria-describedby` and announced. On success, "Invite sent to …" is announced and the row shows "Invited".
  - The × is 64 px, not the board's 44 px: the portal's rule is 64 px touch targets, and the design check fails anything smaller.
- **Server:**
  - Only Magana admins can invite (403 for reviewers and support).
  - A third Magana admin is refused, by invitation or by a role change: "There are already 2 Magana admins…". Invitations that haven't expired count toward the 2.
  - An email that's already a member or already invited gets its own error, and no second invitation goes out.
  - The log reads "Invited <email> as <role>".
- **"Owner" is now shown as "Magana admin"** everywhere, so it isn't confused with a school admin. The stored role is unchanged.
- **Tests:** backend 4 new (non-admin can't invite, third admin blocked, duplicate rejected, log entry); the portal end-to-end test checks the four ways to close, focus, the role descriptions, inline errors and axe with the modal open.

---

## 2026-10-26 · Authenticator QR, the activity log, and the sign-in code email (UNREVIEWED)

- **Authenticator setup** (board "Authenticator setup (QR)"):
  - The `otpauth://` link (issuer Magana, account name the member's email) is drawn as a QR image by `segno` (BSD) on Magana's own server: no outside QR service sees the key.
  - The setup key is behind "Can't scan? Enter a setup key instead", and screen readers hear it in groups of four.
  - The sign-in responses carrying the key, QR and backup codes are sent `Cache-Control: no-store`. Tests check that none of them reach a log or the activity log.
- **Activity log** (board "Activity log + details"):
  - Columns: When, Who (name and email), an Action tag, About.
  - Controls: search, an action filter, page size (10, 25 or 50) and pages.
  - "View details" opens a side panel built on the portal's dialog: focus stays inside, Escape closes it, and focus goes back to its button. It shows when, who and their role, the target, the browser and rough place the session signed in from (the device's time zone, never an IP address), what changed (before and after), call notes, and the emails sent with whether they went.
  - **Append-only:** no endpoint edits or deletes an entry (a test checks every route). Entries are kept 2 years. A test scans the log table for sign-in codes, class codes, phone tokens, the authenticator key, backup codes and a learner's name, and finds none.
- **Sign-in code email** (updated board):
  - One box with the six digits together (no spaces, no separate boxes) in a 44 px monospace font, with "Tap and hold (or double-click) the code to copy it". The subject keeps the spaced code; the plain text has the code alone on its own line.
  - Every header now has the Magana mark as a hosted PNG (magana.ng/brand/magana-mark-email.png, alt "Magana"), with the name in text beside it.
- **Portal:**
  - The sign-in code is six boxes. Pasting the whole code into the first box, even with its space, fills all six (a test pastes it). The phone's one-time-code autofill works too.
  - **Table alignment fixed everywhere:** the Actions cell was styled `display: flex`, which stopped it being a table cell and broke the rows' vertical centring on Teachers, Consent records, Uploads and Magana team. "You" shows in the Actions column for the signed-in owner.
- **Tests:** backend 484 passed (5 new log tests, updated email tests); portal end-to-end 48 passed (axe on the setup QR and key, the activity log with the panel open and closed, the code boxes).

---

## 2026-10-26 · Resetting a team authenticator (a setup key was seen in a screenshot)

- **Why:** an owner's authenticator setup key appeared in a screenshot. Anyone with the key can make that account's authenticator codes, so it must be replaceable at once.
- **Built:**
  - **Reset my authenticator** (My account, any team member). It needs a current authenticator code or a backup code. It forgets the key and backup codes and ends every session, so the old key stops working immediately. The next sign-in sets up a new key.
  - **An owner can reset another member** (Magana team).
  - **The fallback** for a lone owner with no phone: `python -m app.team_setup --email … --reset-authenticator` on the server.
  - All three go in the activity log, with who did it and how.
- **Tests:** backend 2 new (the old key refused after a reset, the new key works, owners only for others, the server command). Portal end-to-end 46 passed (the reset from My account through to the new setup screen, axe and 64 px).

---

## 2026-10-26 · Magana team accounts: roles, authenticator codes, and no learner data (UNREVIEWED)

> For Nurse Balogun: the team's separation from learner data (PRIVACY.md, "The Magana team's own accounts").

- **Built** (`team.py`, `team_api.py`, `totp.py`, `team_setup.py`; portal "Magana team", sign-in steps; board "Magana team admin · Team members"). Real accounts replace `MAGANA_TEAM_EMAILS`.
  - **Roles:**
    - **Owner:** everything, including team members.
    - **School reviewer:** decide schools, view proof files, see the log.
    - **Support (view only):** see schools and their teachers, resend emails.
    - The server checks the role on every endpoint.
  - **The first owner:** made only by `python -m app.team_setup` on the server, never through the web. It refuses if an owner exists. Every change keeps at least one active owner: the last owner can't be demoted or removed.
  - **Sign-in:** an email code, then an authenticator code (RFC 6238, written with the standard library: no new package).
    - The first sign-in shows the key and an "open in your authenticator app" link, then 8 backup codes, once.
    - The key is stored sealed and the backup codes as keyed hashes.
    - A code can't be used twice. 3 wrong codes lock it for 5 minutes. 15 minutes idle signs you out.
    - Removing a member ends their sessions at once.
  - **One role per email,** checked in all four places: team invite, staff invite, school registration and the setup command.
  - **Records:** every team action is in the activity log: sign-ins, authenticator set-up, invites, role changes, removals, decisions, proof views, viewing a school's teachers, resent emails. The new-school alert goes to every active Owner and School reviewer, not Support.
- **Learner data:** a test calls **every** `/portal` and `/learner` route as a team owner, after creating a named learner with consent recorded.
  - No response contains the learner's name, ID or phone token.
  - Every school-side endpoint answers 401, 403, 404, 405 or 422. The learner, class, progress and consent pages answer `not_for_team`.
  - In the portal, a team member who opens a school page is sent to their own pages. That page used to crash before the redirect (fixed).
- **A production bug found on the way:** CORS didn't allow `PATCH`, so every PATCH from the portal was blocked by the browser and shown as "server sleeping". That included renaming a learner or class, and editing a teacher. Fixed.
- **Tests:**
  - Backend 476 passed (9 new team tests: setup command, the authenticator flow, replay and backup codes, lockout, the 15-minute idle limit, the roles, last owner, one role per email, the learner sweep).
  - Portal end-to-end 44 passed. axe and 64 px on the team page, both authenticator screens and the backup codes. An Owner invites a reviewer who sets up the authenticator from the key on screen; role changed, then removed. Support is view only.
- **Deploying it:** after this deploy no one is a team member until the first owner is made on the server (DEPLOY_AWS.md §8b, step 7).

---

## 2026-10-26 · Emails, school approval and proof of school (UNREVIEWED)

> For Nurse Balogun: the proof-of-school file (PRIVACY.md) and the emails' wording.

- **Six emails** (`mailer.py`, boards "Emails & school approval"):
  - The emails: sign-in code, registration received, new school request (to the team), approved, not confirmed (with the reason), and teacher invitation.
  - Each has HTML and plain text, 18 px text, a dark header, partly hidden phone numbers (`0803 *** **00`; the full number goes only to the team) and the same footer.
  - **No image carries information.** Email apps block images and strip SVG, so the logo is text.
  - The sign-in code is in the subject ("642 126 is your Magana sign-in code"). The email says when the code was asked for and from roughly where: the browser and the device's **time zone** (e.g. "in Nigeria"). Magana has no IP-location lookup; sending addresses to one would break the privacy notice.
  - Replies go to support@magana.ng. The log holds only "email sent: kind, time".
- **Team approval:**
  - Approve works only with three checks ticked: person confirmed, school exists, details correct. The server enforces this too.
  - Call notes are saved.
  - Not approving needs one of 4 reasons, and the team sees the email the applicant will get first.
  - Tabs: Approved, Not approved, Activity log.
  - Every registration, call note, proof view and decision is logged.
  - Schools not confirmed are deleted 30 days after the decision, as their email says.
- **Proof of school** (optional): a photo or PDF, checked by its first bytes, up to 5 MB, plus a Ministry approval number. The file is stored encrypted, only the team can open it, and it is **deleted when the school is approved or not**. Tests check the stored bytes are not readable and the file is gone after the decision.
- **Waiting page:** three steps, the reference, the call-by day and a normal-sized Sign out.
- **Layout bugs fixed:**
  - State and LGA now sit side by side at the same height at 1280 and 390 px, with one hint under both. A test measures it.
  - Uploads and proof of school use a drop zone: the file input fills the dashed area, so you can click anywhere or Tab to it. It shows the file's name and size, and "Change file". The 1 px hidden input first failed the 64 px rule.
- **Tests:** backend 467 passed (15 new: emails, recipients, the SES Reply-To, logs, checks, reasons, proof privacy, the 30-day deletion). Portal end-to-end 40 passed: axe and 64 px on Register (both widths), the waiting page, all four team tabs, and Uploads.
- **A test-only race, fixed:** parallel test workers signed in with one shared team email and replaced each other's codes. Each worker now has its own.

---

## 2026-10-26 · Statement photos: no partial amounts, and no amount missing without a warning (UNREVIEWED)

- **Why:** on a simulated phone photo of the Bank A statement, about 300 numbers went missing with no warning (entry of 25 Oct). The "small or faint print" tip wasn't enough.
- **Rule** (`safety.money_photo_check`; money pages from a photo or a scanned PDF page, not text-layer PDFs):
  - **When it applies:** the page's amounts aren't all reliable. That means the print was too small or faint, any line or cell has a warning, or a dated row has no amount, or fewer than the other dated rows (the shape of a silently dropped amount).
  - **What Magana says first:** "I can't read the amounts on this page reliably. Please open the PDF from your bank's app or email, or ask someone you trust." Then: "This reading is incomplete. I'll read only the parts I could check."
  - **What it reads:** only the lines and rows that passed every check. Dated rows short of an amount are dropped whole, so no partial amounts. The Reader shows the warning at the top. If nothing passed, the capture screen doesn't add "No text found".
  - Rows are grouped as they sit on the page. Tesseract splits a statement row into column blocks (date, description, each amount), which first made a clean scan look short of amounts. A clean scan of the test statement is now read in full: 24 of 24 amounts, not held back.
- **Measured (private Bank A statement, 13 pages, 1,998 numbers, totals only):**
  - **Simulated photo:** 0 amounts missing without a warning (was about 300), and 0 wrong amounts read out. 128 amounts and 325 date parts are held back under the page warning. On 9 of 13 pages nothing passed every check, so only the warning is said; those pages hold 1,545 of the numbers.
  - **Scan at 300 dpi:** 362 amounts and 835 date parts read correctly, 0 wrong. 206 amounts and 595 date parts held back, because each page had at least one flagged line. Stricter than before by design: one doubtful line holds the page.
  - **Text-layer PDF (the "Read a PDF" path):** unchanged, 1,998 of 1,998 exact.
  - A benchmark mistake was fixed on the way: a stray letter sitting where an amount should be was counted as a misread; now it counts as the amount missing.
- **Also found:** on 12 of 13 simulated photo pages, the handwriting heuristic called the blurry print "handwritten". It only adds a warning, but it is a false alarm to tune with real handwritten pages (`handwriting.py`, DRAFT).
- **Tests:** a test-made statement drawn at 300 dpi and made phone-like: zero amounts may be missing without a warning, and no wrong amount may be read (`test_money_photo.py`, 7 tests). An app test: the warning is said first and shown. Backend 452 passed; app 201 passed.
- **PaddleOCR against Tesseract:** the first run was stopped after an hour at 3.1 GB, with no results. `scripts/ocr_compare.py` now prints each page as it goes and stops itself over a memory cap; `scripts/ocr_compare_night.sh` runs the parts one after another, overnight, at low priority. Results go in the next entry.

---

## 2026-10-26 · Website: the animated phone demo in the hero

- **Built** (`website/components/HeroDemo.tsx`, from the "Website · magana.ng home" boards):
  - A phone made in HTML and CSS: status bar, camera cut-out, side buttons and glass sheen.
  - Four scenes, 4 s each: camera guidance on a label, the Reader with the unclear-number line, the Primary 5 quiz, and the call-back with the 112 line.
  - The live caption under the phone, and step chips that jump to their scene.
  - CSS animations only: no video, no images, no new libraries.
- **Accessibility:**
  - Pause/Play button (WCAG 2.2.2). The demo also pauses on hover or focus.
  - With reduced motion, scene 2 shows still.
  - Screen readers get one description of the demo, and the visuals are aria-hidden. The caption is aria-hidden too and is no live region, so it isn't read out on every change.
  - A chip jump keeps focus on the chip that was pressed.
  - **Changed from the board:** the chips and the Pause button are real buttons at least 64 px tall (the board's 40 px would fail the site's 64 px rule).
- **A bug the tests found:** the old picture's `.hero-art svg { width: 340px }` rule stretched the caption's speaker icon over the buttons, so they couldn't be clicked. The rule is gone.
- **Checks:** website 16 passed. axe (WCAG 2.2 AA plus 7:1 contrast), the 64 px rule and no sideways scroll pass at 1280 and 390 px. 4 demo tests: Pause/Play and hover pause, jump and focus, reduced motion, one description and no live caption.

## 2026-10-26 · Privacy notice rewritten for the NDPA 2023; server logs now rotate (DRAFT)

- `docs/PRIVACY.md` is now in plain English and follows the Nigeria Data Protection Act 2023:
  - lawful basis for each kind of data, and health as sensitive data (explicit consent);
  - children and guardian consent;
  - retention periods, service providers, and the transfer to London;
  - security, and breach notice to the NDPC within 72 hours;
  - law-enforcement requests;
  - rights: see, correct, delete, object, withdraw consent, and complain to the NDPC;
  - changes to the notice, and contact.
- Draft for Nurse Balogun. Three points are marked **[check]**: the school as controller and Magana as processor; reading while waiting for consent; and the legal basis for storing data in the UK.
- **A gap it found, fixed:** server logs were kept forever (Docker's default). They now rotate at 3 files of 10 MB per service (`docker-compose.prod.yml`), so the notice can give a real retention period. This takes effect on the next deploy.

---

## 2026-10-26 · First clinical sign-off: 15 templates, 3 languages

- **Approved:** the 15 medicine-label phrase templates, by the clinical lead on 25/10/2026, after a native-speaker review in each language. **Hausa: 15. Yorùbá: 15. Igbo: 11.** The sheet is kept privately with the reviewers' names, until they agree to be credited.
- **Fixes applied from the review:**
  - Hausa #6: "A sha kafin a ci abinci."
  - Yorùbá #15: "Fún lílò sára nìkan."
  - #13 "Expiry date": Hausa "Ranar lalacewa", Yorùbá "Ọjọ́ ìbàjẹ́", Igbo "Ubochi mmebi"
  - Igbo #7: "Nwere mmiri loo ya dum."
  - Igbo #12: "Chekwaa ya n’ebe di juu mana mmiri agaghi emetu ya."
  - Igbo #2's spacing ("kwa awa {c} ruo {d}") was already right in the repo; only the sheet had it run together.
- **Held in English:** Igbo #7, #9, #12 and #13, until the Igbo reviewer adds tone marks and fixes #9's meaning ("before use", not "before you drink it").
- **Placeholders:** every placeholder appears once in every translation of all 15 (a test checks), so a label's numbers always go in as printed.
- **Turned on:** approved templates now work in tester and production builds. Before, `/explain` returned "Explain isn't available" before it reached the templates, although health papers never use a model. Schoolwork Explain stays off there.
- **Checks:** backend 446 passed. Health-mode tests: a Hausa label is read with the approved template and the label's own numbers ("Sha ƙwaya 1 zuwa 2 duk bayan sa'o'i 4 zuwa 6…"); a held Igbo line is read in English with the warning; money and letters don't use health templates.

## 2026-10-26 · Voice notes: numbers in English until the number words are reviewed (UNREVIEWED)

- **Rule** (on the sign-off list): in Hausa, Yorùbá and Igbo WhatsApp voice notes, every number is its own segment, said in English words by the English voice ("five hundred"). Before this, the number was spelled in English but said by the Hausa, Yorùbá or Igbo voice. The Yorùbá voice has no c, q, v, x or z, so "five", "six", "seven" and "zero" couldn't be said; then the whole voice note was dropped.
- A number even the English voice can't say is left out: "a number, see the message". The note ends "Some numbers are only in the text message". The text message, which is exact, is the reference.
- Codes are said digit by digit ("PCM2291" → "two two nine one").
- **Checks:** 4 new WhatsApp tests (51 passed), including that Magana's own phrases hold no digits.

---

## 2026-10-26 · Handwriting: built and tested on synthetic lines only; not measured (UNREVIEWED)

> **Unreviewed, and not yet measured.** For Dr. Amos: the health rules (docs/review/handwriting_signoff.md, rules 2–4). For Nurse Balogun: the wording, and the optional Azure reader (PRIVACY.md, "Handwriting").

- **No handwritten pages were provided.** `~/magana-private-pages/handwriting/` doesn't exist yet, so nothing here is a measurement. To measure, add 15–20 photos there:
  - name each `printed_…`, `hand_…` or `mixed_…`;
  - optionally add a typed `.txt` transcript beside each one;
  - then run `backend/scripts/handwriting_benchmark.py`, which prints totals only, sends nothing, and keeps the pages private.
- **Built** (`backend/app/handwriting.py`):
  - **Printed or handwritten, per line**, from what the OCR already gives. A line is handwritten when the median word confidence is under 0.50, or under 0.70 while word heights or baselines wander by 18% or more. The page is printed, handwritten or mixed.
  - The thresholds are DRAFT. They err towards "handwritten", which only adds warnings. A rendered printed page is checked not to count as handwritten.
  - Handwritten and mixed pages say so first.
  - **Numbers on a handwritten line** need two agreeing readings, each at least 0.80. One confident reading is not enough, because Tesseract can be confidently wrong on handwriting.
  - **Health papers:** no number on a handwritten line is read (`handwritten_number`, spoken as "unclear number"). The page starts with "I won't read handwritten medicines or doses. Please ask the pharmacist or nurse."
  - **Optional readers, off by default, schoolwork only:**
    - TrOCR (`microsoft/trocr-base-handwritten`, MIT; `requirements-trocr.txt`) runs on Magana's server. It needs about 1.5 GB of memory, so it won't fit the t3.small.
    - Azure AI Vision Read is for adults only, sends line crops to Microsoft, and costs money per page; it stays off.
    - With either reader, each number must still agree with Tesseract's own reading of it.
- **Portal uploads, now real** (`uploads_api.py`; Uploads and a new Check screen):
  - A photo or PDF is read, and only its text is kept. A test checks that no file is in the database or on disk.
  - Handwriting, or anything Magana was unsure of, stays at "Check". The teacher corrects line by line and approves; learners get only approved text.
  - Home shows uploads waiting at Check. Every change goes in the audit log.
  - The mock-up's "versions" and downloads are gone, because nothing makes audio, Braille or large print yet.
  - axe and the 64 px rule pass on both pages, desktop and phone. A "Back to uploads" link under 64 px was fixed.
- **Checks:**
  - Backend: 437 passed (9 handwriting tests, 4 upload tests).
  - Portal end-to-end: 40 passed.
  - App: 200 passed.
- **Status:** open. Needs real pages to measure, and Dr. Amos's sign-off on rules 2–4.

---

## 2026-10-25 · Read a PDF, and a private bank statement benchmark: two silent number errors found and fixed (UNREVIEWED)

> **Unreviewed.** For Dr. Amos and Nurse Balogun: the number rules changed (below). For Nurse Balogun: Magana now asks for one kind of password, a locked PDF's own (PRIVACY.md, "PDFs"; CLAUDE.md rule 5).

- **Paper:** "Bank A statement", a real 2-month statement PDF owned by a team member, kept private on one Mac (`~/magana-private-pages/`, in .gitignore). It was never committed, uploaded or sent to any service; OCR ran locally. Only totals are recorded here. Script: `backend/scripts/bank_benchmark.py`, which prints totals only.
- **The statement:** 13 pages, all with a text layer, 286 transactions. 1,998 numbers were scored: 568 amounts and 1,430 date and time parts, from the date, value date, debit, credit and balance cells. Everything else was masked before OCR and not scored: the name, address and account block, descriptions, references and channels.
- **Read a PDF** (new; `backend/app/pdfs.py`, `POST /read-pdf`; app `screens/pdf.dart`, "Open with Magana" and Share on Android):
  - **Text layer:** read from the file's own characters, with each transaction table read row by row under its column names. **1,998 of 1,998 numbers exact, no warnings, 0.8 s** for 13 pages.
  - Getting there took four layout fixes, all found on this statement:
    - The Balance column's name was split over three lines ("Balance After(" above the header line, "₦)" below it).
    - Descriptions were centred in tall rows, with wrapped text above and below the date line.
    - The header appeared on page 1 only.
    - A second account's header started halfway down page 7, with a summary above it that must not become rows.
    - Synthetic regression tests (`test_pdfs.py`) cover each fix.
  - A page that is mostly a picture is read with Magana's own OCR, even if a scanner app added a hidden text layer. That layer is another program's guess.
  - **Locked PDFs:** the password is asked for by name, shown as typed so TalkBack can say it, with a Read back button. It is sent once to open that file, then cleared; it is never saved, logged or returned. A test checks the response never contains it.
- **The same pages as a scan** (rendered at 300 dpi, through the money-mode OCR, second pass and re-read crops):
  - Amounts: 370 correct; 158 correct but flagged; 13 misread and flagged; 27 missed but flagged; **0 misread or missed without a warning.**
  - Dates and times: 1,000 correct; 396 correct but flagged; 34 misread and flagged; **0 unflagged.**
  - Before the fixes below, the same run had **22 numbers misread with no warning and 27 amounts dropped with no warning.**
- **Safety bugs the benchmark found (fixed, with tests):**
  1. **Two readings "agreed" on digits only:** a 9.99 read as 999 by the page, and as 9.99 by its re-read crop, counted as two agreeing readings above 0.80, so the amount was accepted at 100 times its value (4 cases). Readings, and the second-pass check, now agree only if the decimal point is in the same place; thousands commas are ignored ("9999.99," is 9,999.99).
  2. **Small amounts dropped from a row with no warning:** OCR read a row's date and balance and skipped a small amount between them (27 cases). New check `reader.mark_unread_parts`: text-sized ink in a row that no recognised word covers flags the line ("Part of line 4 wasn't read"). Thin ruled lines don't count.
  3. **A date's day read as letters ("02" as two letters, confidence 0.42–0.81), with no warning** (18 cases). An unsure word of one or two characters right before a month name, or a low-confidence run of digit look-alikes beside a number, is now unreadable and never repaired. Real words aren't flagged ("I take 2", "2 oz", "Do 2 sums").
- **Benchmark mistakes, fixed before the numbers above:**
  - Black masks made Tesseract read the dates as letters (1,261 of 1,605 date parts misread); masks are now white.
  - Masking the month word made the day beside it vanish.
  - "7.50" under Debit was counted as a date.
  - At 200 dpi, 23 of 34 amounts on a test page were read; at 300 dpi, 31 (`pdfs.DPI` is now 300).
- **SIMULATED phone photo** (not a real phone: the same masked page at 150 dpi, tilted 1°, blurred, unevenly lit, JPEG):
  - Magana's first OCR pass read **no words at all** on these pages. What faint-print recovery found: 4 amounts correct but flagged; 184 misread and flagged; 282 missed but flagged; **97 missed silently; 1 misread with no warning.** Dates: 109 correct but flagged; 721 misread and flagged; 397 missed but flagged; **203 missed silently.**
  - New page tip `small_print`: "The print is very small or faint in this photo… open the PDF itself if you have it." It went to **12 of 13** simulated photo pages and **0 of 13** scans; a short label doesn't get it.
  - So a phone photo of a whole statement page is not a safe way to read it. The PDF is.
- **Not measured yet:** real phone photos of a statement (no `opay_photo_*.jpg` files were provided), PaddleOCR on these pages, and any real phone. Second statements from other banks would show whether the column-name list (`pdfs.HEADER_KINDS`) is enough.
- **Checks:** backend 424 passed (12 new PDF tests, 7 new safety tests); app 199 passed (4 new Read a PDF tests, with `expectAccessible` on the PDF and password screens); debug APK builds with the new share handler.
- **Status:** open, unreviewed. The rule changes in items 1 and 3 change what is flagged on every paper: for Dr. Amos's sign-off.

---

## 2026-10-25 · Accounts: teacher sign-in, schools and roles, class codes, consent in the portal (UNREVIEWED)

> **Unreviewed.** For Nurse Balogun: the new "waiting for consent" rule, and the data the portal keeps (PRIVACY.md, "Teachers and schools"). Dr. Amos isn't needed for this one.

- **Built** (`backend/app/portal_api.py`, `learner_api.py`, `accounts.py`, `codes.py`, `mailer.py`, `places.py`; portal pages Sign in, Register your school, Home, My classes, Learner, Teachers, School details, Consent records, Attendance, Learner progress, and the team's Schools to approve):
  - **Sign-in:** email, then a 6-digit code valid for 10 minutes (SES from no-reply@magana.ng). Only invited emails get one, and the answer is the same either way, so the form doesn't reveal who has an account.
    - 3 wrong codes lock that email for 5 minutes.
    - A new code can be sent only after 45 s, and at most 5 an hour per email (sign-in requests are also limited per IP).
    - The session is an HttpOnly, SameSite=Lax cookie (Secure in production), ended after 30 minutes idle or 12 hours.
  - **Schools:** register with any email and a Nigerian mobile number. A new school stays pending until the Magana team approves it.
    - Admins invite, edit and remove teachers; a teacher sees only their own classes.
    - Removing or demoting an admin is refused if it leaves fewer than 2 (or the last one). Invitations expire after 7 days.
    - Removing a teacher is refused until each of their classes has a new teacher; it then ends their sessions at once.
    - Every change goes in the audit log.
  - **Codes:** class, session and teacher codes are 6 digits, never an easy pattern. 804,062 of the 1,000,000 six-digit codes are allowed: none with a digit three times, two doubles (112233), a run of 4 (1234), a repeated unit (121212) or a mirror (123321).
    - Stored as an HMAC (MAGANA_CODE_KEY), plus an AES-GCM copy for their own teacher. A test checks that no code is in the database in clear. Teachers can rotate any code.
    - 3 wrong codes on a phone lock it for 5 minutes.
  - **The class link:** a phone joins with the class code and gets a random token; the server keeps only its hash, and the teacher names the learner. Under 13 can't join (teacher sessions only).
    - An under-18 can change class only with a teacher's own code, checked by the backend; adults change class freely.
    - "Remove from class" needs a reason, unlinks the phone at once and keeps the term's records.
    - "Guardian asked us to delete their data" creates a deletion request; once a school admin confirms, nothing about the learner remains. A test searches the whole database for the learner's ID, name, formats and figures; the first version of that test found the ID still in the audit log as the actor of "learner_joined" (fixed).
  - **States and LGAs:** a bundled list (MIT, S34): 37 states and FCT, 774 LGAs, per-state counts tested.
    - The source gives three same-name LGAs in different states the same Wikidata ID (Obi, Nasarawa, Surulere), so codes are Magana's own state-scoped ones (NG-LA-IKEJA).
    - LGA is an ARIA combobox filtered by state: arrow keys, Enter, Escape, and "2 of Lagos’s 20 LGAs" announced.
  - **The shared teacher key is gone:** quizzes belong to their teacher (a school admin sees the school's), and session codes are 6 digits, hashed. Quizzes saved under the old key have no teacher and are no longer shown (pilot test data only).
- **Safety and consent change (DRAFT):**
  - A learner aged 13 to 17 waiting for consent may **read schoolwork pages only**. Explain, quizzes, health, money and the class link stay closed until the teacher records the guardian's agreement (how and when; no guardian details). Before this, nothing worked without consent; the A2 board allows reading while waiting.
  - For a linked learner, the app's consent header can't override the portal: a test sends "consent: yes" with a pending link and Explain is still refused.
- **Checks:**
  - Backend: 405 passed (34 new account tests, quizzes reworked for accounts).
  - Portal end-to-end, desktop and phone: 38 passed. Every new page passes axe (WCAG 2.2 A/AA, AAA contrast, best practices) and the 64 px rule.
  - The remove dialogs keep focus inside (Tab and Shift+Tab cycle), close on Escape and return focus to the button.
- **Bugs the checks found, fixed:**
  - Chrome's native modal let Tab leave the dialog (added a focus trap).
  - Dialogs shared one title ID, so the Edit dialog was announced with the Remove dialog's title (each dialog now gets its own ID).
  - A button's accessible name read "Remove from class : New learner".
  - A long email made the sign-in page scroll sideways on phones.
  - The API's 120-a-minute per-IP limit refused the portal's own calls (`429`). A school's teachers often share one connection, so the signed-in portal is now limited per session (300 a minute); sign-in keeps the IP limit.
- **The app's side** (`app/lib/screens/class_code.dart`, `onboarding.dart`, `settings.dart`, `profile.dart`):
  - Onboarding asks "Who is using Magana?" (A1): in school (class code), finished school (goals, A5) or university and other (no class).
  - The class code is typed on a 3×4 keypad with 64 px keys; each press says what's typed so far ("You typed 4, 8, 1, 7. 2 more."), and Read back repeats it. TalkBack reads the six boxes as one item, "Class code: 4, 8, 1, 7, 4 of 6 digits". A3 shows the class, teacher and school.
  - A 13–17 learner who joins, or has no code yet, goes Home with "Waiting for your parent or guardian to agree": reading pages only, no quiz tiles. The old on-phone "I am the parent… and I agree" step is gone, so the phone can no longer give consent by itself.
  - On start and on return to the app, a linked phone asks `/learner/me`: consent recorded by the teacher unlocks the rest; "removed" unlinks the phone and shows a note on Home.
  - "Yes, I'm a teacher" is gone. A linked under-18 changes class with the teacher's code, then the new class code. The test makes 3 wrong tries, then checks that the lockout (`code_locked`) leaves the class unchanged.
  - Adults who finished school change their goals in Settings with no teacher needed. JAMB or WAEC sets practice at SS3 level.
  - App: 195 tests passed, including 6 new account tests. `expectAccessible` passes on Who is using Magana, Join your class, Joined, Goals, Teacher code, and Home while waiting. The Hausa, Yorùbá and Igbo wording is a draft for native-speaker review.
- **Not done yet:** SES needs the domain verified and the sandbox lifted (DEPLOY_AWS.md §8b), so sign-in emails won't send on the server until then. No real phone or TalkBack user has tried the keypad yet.
- **Status:** open, unreviewed.

## 2026-10-25 · Hosting: website, PWA and portal to Cloudflare Pages; "the server is sleeping" instead of a blank error

- **The move** (docs/DEPLOY_PAGES.md): magana.ng, www and app.magana.ng go to Cloudflare Pages, deployed by GitHub Actions after the tests pass. teachers.magana.ng follows once the portal has its own sign-in. Only api.magana.ng stays on EC2. The DNS changes are waiting for the Cloudflare token.
- **The PWA's key:** the backend now accepts a second key, `MAGANA_WEB_API_KEY`, for the web app. It is public in the JavaScript, as before, but it can be rotated without new APKs, and the APK key never goes to GitHub. Tested.
- **When the API is down,** the PWA and the portal now say "Magana's server is sleeping. Please try again later." That replaces "Check the connection" (PWA) and a generic failure (portal).
  - **PWA:** used when the browser is online but nothing answers, or the proxy answers 502, 503 or 504. A phone with no signal still hears "I couldn't reach Magana. Check the connection."
  - **Portal:** an alert banner (`role="alert"`) with a 64 px "Try again" button.
  - **Tests:** the app shows and says it and passes `expectAccessible`; the portal shows it, passes axe at 1280 and 390 px, and "Try again" clears it.
- **Fixed on the way:** the portal's requests with credentials (needed for sign-in cookies) were blocked by CORS. The backend now allows credentials for the listed origins only; tested, including that another origin gets nothing.
- **Status:** code live. Pages waits for the token and DNS steps.

## 2026-10-25 · WhatsApp: the W1–W5 flow; the voice notes would have dropped digits (UNREVIEWED)

> **Unreviewed.** The Hausa, Yorùbá and Igbo wording is a machine-assisted draft for native review. The privacy section is for Nurse Balogun. The quick check stays a draft pending Dr. Amos.

- **Built** (`backend/app/wa_flow.py`, `wa_client.py`, `wa_store.py`, `tts.py`, `spoken.py`; webhook `https://api.magana.ng/whatsapp/webhook`), following boards W1–W5:
  - **W1:** a language list, then the age check with buttons.
  - **W2:** under 18 get one reply and one goodbye, then nothing; their photos are never fetched.
  - **W3:** a photo is read with the strictest checks (the second pass for every paper), sent as numbered lines with "[unclear number]", then the warnings, a voice note, and Read again / Health worker / Help. Nothing is ever explained.
  - **W4:** Ibà's questions. A number question comes as a list, sight-based signs in blind-user wording, and "I can't tell" is offered on every question and sent as unanswered. A danger sign answered Yes ends the check with the emergency message at once.
  - **W5:** a call-back request with an `MG-1234` reference, with OK / Change my number / Cancel.
- **Security and privacy:**
  - Every delivery must carry Meta's `X-Hub-Signature-256` (HMAC of the body with the app secret), or it gets 401. Redeliveries are handled once. Secrets live only in the server `.env`.
  - The photo lives in memory only; the reading stays in memory for 30 minutes, for Read again. Triage answers stay in memory until the check ends.
  - On disk: only language and age group, under a keyed hash of the number, plus call-back requests (deleted after 30 days).
  - A test checks that no phone number or message text appears in the logs or on disk.
- **Limits:** messages sent are counted per month. At 800 there is one warning (log, and the alert webhook if set); at 950, "limit reached" for new photos and checks; at 1,000 nothing more except the emergency message.
- **Meta's 20-character button limit:** "Talk to a health worker" (23) and most Hausa, Yorùbá and Igbo labels didn't fit. Every language now has short button labels ("Health worker"), and a test checks each one against Meta's limits.
- **Safety finding: the MMS voices can't say most digits.** Their character sets hold English 0–6, Hausa only "6", Yorùbá none, and there's no Igbo MMS voice at all. Read as given, "Do not take more than 8 in 24 hours" would have been spoken without the 8 (and without the 9 in "2291").
  - Now every number is spelled out in English words first ("2,350.00" → "two thousand three hundred and fifty point zero zero", "08" → "zero eight", codes digit by digit).
  - Any segment with a character the voice can't say stops the whole voice note: no voice note, and the user is told "this page is text only". Tested, including a check that no digit is left in what the voice is given.
- **Measured (MMS on a Mac M2 Pro, CPU):** an English and a Hausa voice together take about **770 MB** (torch alone about 300 MB). A 4-part voice note (intro, a line, its warning, the expiry line) takes 2.7 s, including loading, and is 62 KB as OGG/Opus. That doesn't fit beside reading on the t3.small (1.2 GB free), so **production runs `WHATSAPP_VOICE=off`**: users get the exact text and are told once that voice notes aren't ready. Step 5's instance plan includes the voices.
- **Tests:** 44 in `test_whatsapp.py`. Backend: 367 passed, 1 skipped.
- **Not done:** no message has gone through Meta yet. That needs the app and test number (docs/WHATSAPP_SETUP.md).
- **Status:** built, not live.

## 2026-10-25 · Explanations: the Magana LoRA for English only, and a wrong-language check (UNREVIEWED)

> **Unreviewed.** The word lists are drafts. Native speakers haven't checked them.

- **Routing:** the Magana LoRA is used for **English Explain only** (`explain.ADAPTER_LANGS = {"en"}`); Hausa, Yorùbá and Igbo always go to base N-ATLaS.
  - vLLM: `EXPLAIN_ADAPTER` picks the adapter by its served name.
  - llama.cpp: `EXPLAIN_LORA_ID` gives the adapter's index; it gets scale 1 for English and 0 for the others.
  - Tested for both engines and for the environment settings. Production still has Explain off.
- **The wrong-language check** (`backend/app/language.py`). Each answer is scored per language by common function words, letters only that language uses (Hausa ɓ ɗ ƙ ƴ, Yorùbá ẹ ṣ, Igbo ị ụ ṅ) and the Igbo `na-` beginning. A word in two lists counts for neither.
  - An answer is refused when another language scores at least **4** points and **twice** the asked language's score. Single English words ("starch", "photosynthesis", month names) never decide.
  - A refused answer gets the new code `explain_wrong_language` ("I couldn't explain this in your language, so I'll read the page exactly instead."), worded in all four app languages (Hausa, Yorùbá and Igbo are drafts), and the app reads the page.
- **Measured on every answer the Explain benchmarks saved** (5 runs, 140 non-empty answers; some answers were saved by more than one run):

  | Answers | Refused |
  |---|---|
  | The adapter's answers to Hausa, Yorùbá and Igbo requests (all in English) | **15 of 15** |
  | Base N-ATLaS answering an Igbo request (10_rainfall) entirely in English | 1 of 1 |
  | Answers written in the language asked for | **0 of 124** (84 different answers) |

  The test `test_saved_benchmark_answers_…` keeps these results from changing silently.
- **Re-scoring the 40 pages with list bullets** and **"Say" for English only** were already done (entries below), so they are unchanged.
- **Status:** open, unreviewed. The adapter isn't served anywhere yet. Explain stays off outside development.

## 2026-10-25 · Website magana.ng: accessibility checks and the page loader on Slow 3G

- **What:** the website in `website/` (Next.js static export, served by Caddy at https://magana.ng), built to the canvas boards "Page loader", "Home (desktop)" and "Home (phone)".
  - Two additions to the boards: "Hear a sample" and "Your name in Braille".
  - Three more pages: the privacy notice, the accessibility statement (new: `docs/ACCESSIBILITY.md`) and "Get the Android app", each built from its doc at build time.
  - No cookies, analytics or trackers; the CSP allows the site's own origin only.
- **axe** (WCAG 2.2 A and AA, best practices, and the 7:1 `color-contrast-enhanced` rule) at 1280 and 390 px on all 4 pages, with the phone menu open:
  - First run: two best-practice findings, no WCAG or contrast failure. The accessibility bar was outside any landmark (now inside the header), and the doc pages skipped from h1 to h3 (headings no longer pushed down).
  - Now **0 violations**, both locally and on the live site.
- **64 px rule:** every visible button, form field and button-styled link is at least 64 px tall, and nothing scrolls sideways at 390 px. Checked on every page and width; passes.
- **Lighthouse** (12.8.2, live site): **accessibility 100** on all 4 pages, mobile and desktop. Best practices 100 and SEO 100. Performance 97–100 on mobile and 80–82 on desktop: the loader's minimum 0.8 s counts against it.
- **The loader: the first version finished on its 20 s fallback, not on real progress.** Next.js adds a `nomodule` script that modern browsers never load, so its load event never came. Fixed by skipping `nomodule` scripts. Locally the loader now finishes in about 1 s, and a test fails if it ever needs the fallback again.
- **The loader on Slow 3G** (Chrome preset: 2 s latency, 400 kbit/s; cold cache; live site; 3 runs each at phone and desktop size; `website/scripts/slow3g.mjs`):

  | | Before | After |
  |---|---|---|
  | Loader first paint | 4.7–19.9 s | **2.6–3.7 s** |
  | Page ready | 13–28 s | **11.7–12.7 s** |

  - "After" means with the CSS inline (`experimental.inlineCss`): the external stylesheet had been blocking the first paint.
  - The first paint now comes about 2.0 s after the first byte: the emulated latency.
  - The dots fill in steps as fonts, scripts and React arrive, and "Slow connection. Still loading…" shows at 8 s in every run, as designed.
  - The HTML is 25 KB gzipped.
- **Screen readers:** the accessibility tree was reviewed with Playwright's ARIA snapshot. The loader is a progressbar named "Loading Magana"; then come the skip link (the first Tab stop), banner, main with one h1 and h2/h3 sections, images with descriptions, named buttons and the footer. The Braille result is read once through a live region after typing pauses; the samples say exactly Magana's lines, including "unclear number" (a test checks this).
- **Not done yet: a real VoiceOver pass.** It needs a person at a Mac or iPhone, not an automated check.
- **Status:** live. Unreviewed by testers.

## 2026-10-25 · Safety: a smudged 8 read as "®" passed with no warning (fixed)

- **What happened:** while making the website's sample pages, a team-made medicine label had the 8 of "Do not take more than 8 in 24 hours" smudged (Gaussian blur, radius 3).
  - In **health mode**, Tesseract read "Do not take more than **®** in 24 hours", and `/read` gave **no warning**: the app would have read it out as if it were fine.
  - **Why:** the check for "a symbol where a number belongs" knew only a fixed list (`@ § # & ? * ~`). "®" isn't a digit, so neither the per-word confidence check nor the second reading looked at it.
- **Fix** (`safety.number_problem`): any token of one or two characters with **no letter or digit**, next to a number or a dose word, is `unreadable_number`, whatever the symbol. Two exceptions, each tested so they aren't flagged:
  - punctuation that really sits between numbers: "4 - 6", "4 – 6", "1 / 2", "38 ° C";
  - a currency sign directly before an amount: "₦ 15,000.00", "$ 20".
  
  A currency sign with no amount after it ("more than $ in 24") is flagged.
- **Regression photo:** `backend/tests/fixtures/misreads/dose_smudged_registered.png`, added to both "misread dose photos never pass silently" tests (health and school mode). It and 4 new word-level cases fail without the fix and pass with it.
- **Result:** the page now reads "Do not take more than **unclear number** in 24 hours. I can't read a number on line 3 clearly. Please check it or retake the photo." Backend tests: 305 passed, 1 skipped.
- **Status:** fixed; part of the number rules pending clinical sign-off (Dr. Amos, Nurse Balogun).

## 2026-10-25 · magana.ng: each part on its own name; the old address stays the API

- **DNS:** `magana.ng`, `api.`, `app.` and `teachers.` all resolve to the Elastic IP 35.178.64.255 (checked on 1.1.1.1 and 8.8.8.8). There are no AAAA records and no CAA record. `www` is a CNAME to come with the move to Cloudflare (DNS only); it doesn't resolve yet, and Caddy will redirect it once it does.
- **Certificates:** Let's Encrypt, issued by Caddy within seconds of the deploy for `api.`, `app.` and `teachers.`, valid to 23 Jan 2027.
- **Measured from a Mac in Abuja** (curl, times include TLS):

  | Check | Result |
  |---|---|
  | `https://api.magana.ng/health` | 200 in 0.75 s |
  | `https://app.magana.ng/` | 200 in 0.71 s |
  | `https://teachers.magana.ng/` | 308 to `/uploads/`, which is **401** without the login |
  | CORS from `app.magana.ng` | allowed |
  | Old address: `/health` and the API | unchanged (200 / 401 without the key), so APKs before 0.1.0+3 keep working |
  | Old address: `/app/` and `/teachers/…` | 308 to the same path on `app.` and `teachers.` |
  | APK download, `https://magana.ng/downloads/magana.apk` (21 MB) | 200 in 62 s on this connection |

- **Two Caddy problems found and fixed before testers saw them:**
  - A redirect inside `handle` runs before a path rewrite in the same block, so `/app/` went to `app.magana.ng/app/`.
  - `route` runs after `handle`, so the API's catch-all answered `/app` with 401.

  `handle_path` gives the right order. The test was run against a real Caddy on the server.
- **APK 0.1.0+3:** built against `https://api.magana.ng`, arm64, 22,005,490 bytes, signed with the upload key. It contains the new address and no sslip.io address.
- **Status:** live. The old address stays until every tester has 0.1.0+3.

## 2026-10-25 · OCR tests: one font everywhere, and run in the production image (CI)

- **What we found:** setting up CI showed that 3 faint-print tests passed on the Mac but failed on Linux, including **inside the production image** (Tesseract 5.5.0).
  - The cause was the font, not the Tesseract version. macOS drew the generated test pages in Arial, Linux in DejaVu Sans.
  - With DejaVu, the case "blurred dose line, no text read, report a faint region" (blur 4) read text instead: "Oo not tame more ther **6** im 24 hours". The printed number is **8**.
- **Safety held:** in every run where the 8 came back as 6 (blur 3 and 4, both fonts, both machines), `/read` flagged the number with `number_mismatch` (the crop re-read disagreed). At blur 4 the line also got `low_confidence`. Nothing was read out as a clean 6.
- **Changes:**
  - All generated test pages are now drawn with one shipped font (`backend/tests/fixtures/fonts/DejaVuSans.ttf`, free licence; `tests/pagefont.py`).
  - The faint-region tests use blur 5, where no text comes back.
  - The smudge test now covers the real end of the line: with the wider font, "rs" from "hours" was still visible and read as a separate line.
  - New test: a blurred dose misread as another number must carry a warning.
  - CI runs the backend tests inside the production Docker image, not on Ubuntu's Tesseract 5.3.4.
  - Results: 290 passed on the Mac; 287 passed and 4 skipped in the production image (no speech packages there).
- **Open (not fixed):** when a smudge falls **in the middle** of the line (font size 44: "than 8 in 24" smudged, read as "Do not take more ts -\* “ours"), the dose number disappears. The only warning is line-level `low_confidence`: there is no "a number may be missing here" warning. Next step: report a gap between recognised words that contains ink, as is already done for line ends. Needs Dr. Amos's view on the wording.
- **Status:** tests fixed; the mid-line gap is open.

## 2026-10-25 · Deployed: the backend, Ibà, the PWA and the teacher portal on AWS (London)

- **Server:**
  - AWS EC2 **t3.small** (2 vCPU, 1.9 GB) in eu-west-2, Ubuntu 24.04.5 LTS, 20 GB gp3, standard CPU credits, 2 GB swap. Elastic IP **35.178.64.255**.
  - **https://35-178-64-255.sslip.io**, with a Let's Encrypt certificate from Caddy (valid to 23 Jan 2027).
  - `MAGANA_ENV=production`, Tesseract, Explain off (stub; no approved host), server ASR off.
  - New random `MAGANA_API_KEY`, `MAGANA_TEACHER_KEY` and `IBA_API_KEY`, generated on the server and never printed or committed. The dev keys are not used.
- **Checked from a Mac in Abuja** (curl, times include TLS):

  | Check | Result |
  |---|---|
  | `/health` | 200 in 0.87 s; Ibà reachable (after its first probe, about 1 minute from start) |
  | API call without the key | **401** in 1.2 s |
  | Read one page: the team's medicine label, rendered as a PNG, health mode | 200 in **4.5–4.7 s** (3 runs). All 6 lines at confidence 0.94–0.96; one `number_mismatch` warning on the expiry and batch line from the health-mode second pass |
  | The same page, school mode | 200 in **3.6 s**, no warnings |
  | 3 health reads at once | 5.3 s, 13.4 s, 13.4 s: one worker, so they queue |
  | PWA `/app/` | 200 in 0.5 s; service worker `no-cache` |
  | Teacher portal `/teachers/` | **401** without the login; 200 in 1.8 s with it |
  | Quiz endpoints with and without the teacher key | 200 / **401** |

- **Memory** (the question was whether the PWA and portal fit too):
  - At idle: backend 65 MB, Ibà 86 MB, Caddy 30 MB. The server uses 680 MB of 1.9 GB (1.2 GB available), with 8 MB of swap used.
  - During 3 simultaneous reads, the backend peaked at **119 MB**.
  - The PWA and portal are static files served by Caddy: no extra process.
  - Disk: 6.9 GB used of 19 GB.
- **Server ASR doesn't fit.** One NCAIR1 Whisper Small model (242 M parameters) took 360 MB once loaded on the Mac, but **peaked at 2.4 GB** while transcribing and scoring a closed-set answer. With the 0.7 GB the rest already uses, server ASR needs an instance with **at least 4 GB** (for example t3.medium or c7i-flex.large; check free-plan eligibility and price first). It stays off (`ASR_ENGINE=device`).
- **Problems on the way, now in docs/DEPLOY_AWS.md:**
  - The security group had no outbound rule, so every download timed out while SSH in still worked.
  - Two Elastic IPs were allocated (one released).
  - "My IP" for SSH has to be updated when the deploying Mac changes network.
- **APK:** version 0.1.0+2 built for the live server, arm64, 21 MB (22,005,490 bytes), signed with the upload key.
- **Status:** live for testing. No tester has used it yet.

## 2026-10-25 · Explanations: Magana LoRA, base vs adapter in four languages (UNREVIEWED)

> **Unreviewed.** These readings are the developer's; native speakers haven't rated any answer.

- **What we did:** `notebooks/magana-lora` on a Kaggle T4 (private notebook `certifiedsurvey/magana-lora`, version 5).
  - QLoRA (the Ibà recipe) on the 80 English examples in `data/lora/` (75 train, 5 validation), 3 epochs in 6 minutes. Training loss went from 0.98 to 0.09, validation loss from 0.43 to 0.17.
  - Then the 20 schoolwork prompts of the 40-page benchmark, on base N-ATLaS and the adapter in the same session (4-bit, greedy decoding, Magana's prompts and checks). Results in `benchmark/explain/results/2026-10-25-kaggle-t4-magana-lora/`.
- **Result** (answers passed, out of 5 per language):

  | Language | Base | Magana LoRA |
  |---|---|---|
  | English | 1 | 4 |
  | Hausa | 3 | 4 |
  | Yorùbá | 0 | 3 |
  | Igbo | 2 | 2 |
  | **All** | **6/20** | **13/20** |

  - **No digit, invented number, unit word or arithmetic** in any adapter answer, against 60 digits, 42 number words and 18 unit words for the base.
  - The adapter's 7 blocks are almost all harmless ordinal or count words ("the first column", "two events"), plus one Igbo answer that repeated two markers. It once used the calculation refusal where none was needed.
- **English-only training does hurt the other languages.** The adapter now **answers in English whatever language is asked for**: every Hausa, Yorùbá and Igbo answer is in English. Its higher pass rate in those languages comes only from English answers being easier to keep clean. For Hausa, Yorùbá and Igbo learners it is a step backwards.
- **Decision:** don't use this adapter for Hausa, Yorùbá or Igbo. Version 2 needs native-reviewed examples in those languages (the drafts in `data/lora/`), and a language check in the benchmark: an answer not in the requested language counts as a failure. The adapter (`Magana-ATLAS-8B-LoRA-Powered-by-Awarri`, with the N-ATLaS licence and attribution) stays as a Kaggle output. It is not published.
- **Status:** open, unreviewed.

## 2026-10-25 · Accessibility: "Say" back on for English (adults, JSS and SSS); list numbering becomes bullets (UNREVIEWED)

> **Unreviewed.** These decisions rest on synthetic voices. They must be revisited with real learners' recordings.

- **"Say" for quiz answers.** It is offered only in English, and only to adults (18+) and JSS or SSS learners. It stays hidden for Hausa, Yorùbá and Igbo, and for Primary classes and Primary packs in every language. Tapping (and the A–D keys on the web) and the "You said B. Is that right?" confirm step stay everywhere. The rule lives in `voice_answers.voiceAnswersOff`, tested for every case in `curriculum_test.dart`.
- **Why:**
  - **English.** Closed set got 79% right (82% on clean clips), against 42% for open transcription. That's close to the 80% bar, and the confirm step catches the remaining wrong letters, so a misheard answer costs a "No" and a retry, never a mark.
  - **Hausa, Yorùbá, Igbo.** Only 51%, 58% and 28%. Letters (9, 10 and 4 of 36 right) are often taken for a *different* letter, so voice would mostly mean confirming wrong guesses. They stay tap-only until real voices are tested.
  - **Primary.** None of the clips are children's voices, and young children's speech is the hardest case for ASR. A 6-year-old asked to confirm a misheard letter is more likely to say "yes" anyway. Primary learners get "In primary classes, tap your answer. Voice answers come later." A 12-year-old in JSS 1 (Classroom tier) counts as JSS.
- **List numbering:** before the number check, a line-start "1.", "2)" … becomes "•", but only when it is one plain sequence from 1 (`explain.bullets`). "1. … 3.", "2. … 3." or a restart are left as they are, and the check refuses them. Numbers inside the items are still checked. Tested in `test_numbers_safety.py`.
- **Re-scored, same saved answers** (`benchmark/explain/results/2026-10-25-q4km-m2pro-rescored-bullets/`):

  | Language | Blocked | Real number problem | False alarm | Passed (numbers left out) |
  |---|---|---|---|---|
  | English | 4/5 | 3 | 1 | 1 (1) |
  | Hausa | 1/5 | 1 | 0 | 4 (2) |
  | Yorùbá | 5/5 | 3 | 2 | 0 (0) |
  | Igbo | 2/5 | 2 | 0 | 3 (1) |
  | **All** | **12/20** | **9** | **3** | **8 (4)** |

  - English fractions now passes: its only problem was the model's own "1. 2. 3. 4.".
  - The 3 false alarms left: English rainfall repeats ⟦N6⟧ and ⟦N7⟧ in its "subtract … from …" steps, plus Yorùbá "⟦1⟧" and "N1" written without the marker's brackets.
  - All 9 real problems are still refused.
- **Status:** open, unreviewed.

## 2026-10-25 · Languages, accessibility: quiz answers by closed set; Say hidden until a language reaches 80% (UNREVIEWED)

> **Unreviewed, and a best case:** the same synthetic voices as the open-transcription test. The answer forms (`content/answers/closed_sets.json`) are drafts for native review.

- **What changed:** Magana's server can score a quiz answer by **closed set** (`backend/app/closed_set.py`, `POST /asr/choose`) instead of transcribing it.
  - Each allowed answer has its spoken forms: the letter names in the UI language and in English, yes/no, true/false. Each form is scored as a whole NCAIR1 Whisper transcript, from its start token to its end token. An answer's score combines its forms, and the confidence is a softmax across answers.
  - Below **0.6**, a cut-off fixed before the run and not tuned on it, the result is "not sure". The app then says "I'm not sure what you said. Please say your answer again.", never "I did not hear an answer".
  - The quiz asks for the question's own choices (A–C for three options, yes/no while confirming, true/false), in the learner's language.
  - **The confirm step stays everywhere.**
- **Result**, on the same 384 clips (right / clips, with how many were taken for a *different* answer):

  | Language | Open transcription | **Closed set** | Wrong with closed set |
  |---|---|---|---|
  | English | 71/168 (42%) | **132/168 (79%)** | 28 |
  | Hausa | 13/72 (18%) | **37/72 (51%)** | 32 |
  | Yorùbá | 9/72 (13%) | **42/72 (58%)** | 21 |
  | Igbo | 1/72 (1%) | **20/72 (28%)** | 23 |

  - **Where it improves:**
    - true/false: Hausa 18/18, Yorùbá 18/18;
    - yes/no: English 37/42 (it was 28/42); Yorùbá "rárá" now recognised.
  - **Where it doesn't:** letters in Hausa, Yorùbá and Igbo stay weak (9, 10 and 4 of 36 right), and are often taken for a different letter. Hausa "bi" and "di" are confidently heard as A.
  - **Closed sets always pick something,** so they give more wrong answers than open transcription, which mostly said "unclear". Raising the cut-off removes some: English at 0.9 answers 129 of 168 and gets 116 right. **The confirm step is what keeps a wrong letter from counting.**
  - English: 82% on clean clips alone, 79% clean and noisy together.
- **Decision, per the rule "hide Say under 80%":** no language reaches 80% clean and noisy together, so **"Say" is hidden in every language**, and tapping (or the A–D keys on the web) is the default (`voice_answers.voiceAnswersReady`, empty). The app says "Voice answers in Hausa aren't reliable enough yet. Tap an answer instead." English misses by 1 point; switching it on is one line, if you'd rather count clean clips only.
- **Tests:** `test_asr.py` covers the closed sets (UI language and English forms, 2 to 4 letters), the cut-off, and the endpoint. `quiz_test.dart` covers the choices the quiz asks for, "not sure" not being "did not hear", and Say hidden where a language isn't ready, including English today.
- **Next:** real recordings (with consent). Letter names in each language checked by native speakers. A per-language cut-off from held-out recordings, not these clips.
- **Status:** open, unreviewed.

## 2026-10-25 · Explanations: the Magana LoRA training set and Kaggle notebook (UNREVIEWED)

- **Built:**
  - `data/lora/`: 30 team-written schoolwork pages (Primary to SSS, none from the benchmark) giving 80 English examples (an explanation and a simpler one per page, plus 20 refusals for calculations, unclear numbers and instructions on a page). Every target passes Magana's own check, with each ⟦N⟧ exactly once.
  - Hausa, Yorùbá and Igbo drafts, held back until native review. 3 of them would even be refused by the check today (a unit word right after a number, after a comma).
  - `notebooks/magana-lora/`: the Ibà QLoRA recipe on a Kaggle T4, and the 40-page benchmark for base and adapter in the same session. The model card for **Magana-ATLAS-8B-LoRA-Powered-by-Awarri** carries the N-ATLaS Terms of Use and attribution.
- **Not trained yet.** The first Kaggle run (`certifiedsurvey/magana-lora`, private) stopped at login: "No user secrets exist for kernel … and label HF_TOKEN". Kaggle secrets have to be attached to each notebook in its settings. The cells before that ran without error. There are no base-versus-adapter results yet.
- **Status:** waiting for the HF_TOKEN secret to be attached to the notebook; then run it again.

## 2026-10-25 · Safety: answers that leave numbers out are accepted, and two check fixes (UNREVIEWED)

> **Unreviewed.** The classification is the developer's reading. The explanations still need native-speaker ratings.

- **What changed:**
  - A schoolwork answer that leaves ⟦N⟧ markers out is now **accepted** if nothing numeric was added. It is followed by "The exact numbers are on the page. Say ‘read again’ to hear them." The app has a "Read the page again" button too, and saying "read again" reads the page exactly as printed.
  - Answers that add a digit, a number word, arithmetic, or a repeated or made-up marker are still refused.
- **Two fixes to the check, found while building the LoRA training set:**
  - A page's "°" ("180°", "90°") stayed outside its placeholder, so an answer copying "⟦N1⟧°" faithfully was refused. It is now part of the number.
  - **Unit words are refused only next to a number** (a marker, digits or a number word). "kowane minti ⟦N1⟧" (every ⟦N1⟧ *minutes*) and "⟦N1⟧ days" are still refused. "Shekara tana da ⟦N1⟧" ("a year has …"), Igbo "ọnwa" (month) used as an ordinary word, and Yorùbá "ọṣẹ" (soap, which loses its marks to the same letters as "ọ̀sẹ̀", week) are now allowed. Number words are still refused anywhere.
  - "times" is no longer part of a number's placeholder: it isn't a measurement.
  - New tests in `test_numbers_safety.py` cover all of these. Every earlier "must fail" case still fails.
- **Re-scored, no new model run** (the same saved answers, `benchmark/explain/results/2026-10-25-q4km-m2pro-rescored/`):

  | Language | Blocked | Real number problem | False alarm | Passed (numbers left out) |
  |---|---|---|---|---|
  | English | 5/5 | 3 | 2 | 0 (0) |
  | Hausa | 1/5 | 1 | 0 | 4 (2) |
  | Yorùbá | 5/5 | 3 | 2 | 0 (0) |
  | Igbo | 2/5 | 2 | 0 | 3 (1) |
  | **All** | **13/20** | **9** | **4** | **7 (3)** |

  - All 9 real problems are still refused: invented dates, amounts, durations and a wrong answer.
  - The 4 false alarms are the model's own list numbering, "1. 2. 3." (English fractions and rainfall), "⟦1⟧" without the N, and "N1" without brackets (both Yorùbá). The model now passes 7 of 20, up from 3.
- **Status:** open, unreviewed. Health and money pages are unchanged: never a model.

## 2026-10-25 · Languages, accessibility: are quiz answers recognised? (synthetic voices, UNREVIEWED)

> **Unreviewed, and a best case.** These are **synthetic voices**, not learners: no one has recorded real answers yet. Real children in noisy classrooms will differ, likely for the worse. The Hausa, Yorùbá and Igbo spoken forms are drafts for native review.

- **What we tested and how:** `benchmark/asr/answers_bench.py` (results in `benchmark/asr/results/2026-10-25-quiz-answers-synthetic/`, 384 clips).
  - **Answers:** "A, B, C, D, yes, no, true, false" as learners would say them in each language:
    - English: "ay", "bee"…;
    - Hausa: "ei, bi, si, di, ee, a'a, gaskiya, ƙarya";
    - Yorùbá: "à, bí, sí, dí, bẹ́ẹ̀ni, rárá, òótọ́, irọ́";
    - Igbo: "ei, bi, si, di, ee, mba, eziokwu, ụgha".
  - **Voices:** Meta's MMS-TTS (English, Hausa, Yorùbá) at 3 speaking rates, plus 4 macOS English voices. MMS has no Igbo voice, so Igbo uses the VITS OpenBible Igbo voice at 3 rates.
  - **Noise:** each clip clean and at 10 dB and 5 dB white noise.
  - **Pipeline:** Magana's server ASR (NCAIR1 Whisper per language), then the server's loop guard, then **the app's own answer rules** (`app/test_tool/score_answers_test.dart`).
  - **Measured:** whether the right answer is understood, not word error rate.
- **Result** (right / clips; in brackets, how many were taken for a *different* answer, which the app would then confirm):

  | Language | Letters A–D | Yes / no | True / false |
  |---|---|---|---|
  | English (clean, 10 dB, 5 dB) | 14/28 (3), 12/28 (5), 6/28 (7) | 8/14, 10/14, 10/14 | 5/14 (1), 4/14, 2/14 |
  | Hausa | 1/12 (5), 1/12 (4), 1/12 (5) | 3/6, 1/6, 1/6 | 3/6, 1/6, 1/6 |
  | Yorùbá | 0/12, 0/12, 0/12 | 3/6, 3/6, 3/6 | 0/6, 0/6, 0/6 |
  | Igbo | 0/12, 0/12, 0/12 | 0/6, 0/6, 0/6 | 0/6, 0/6, 1/6 |

  - **English letters depend heavily on the voice:** 12/16 right from the macOS voices, 2/12 from MMS ("ay" was heard as "c").
  - **Yorùbá "bẹ́ẹ̀ni" was always recognised** (9/9). "bí", "sí", "dí", "rárá", "òótọ́" and "irọ́" never were.
  - **Hausa "ƙarya" and "ee" mostly were.** "gaskiya" came back as "naskiya".
  - **Wrong answers** (heard as a *different* letter) are rare except for Hausa letters: "bi" and "di" were often heard as "eh", which counts as A (14 of 36). The app's "You said A. Is that right?" confirmation is what stops a wrong mark.
- **Found along the way:**
  - **On very short clips the recognisers often make things up.** The English model wrote whole sentences for "yes" ("are there cultural rituals that help…"), and the Igbo model looped on most clips ("ọrụ ọrụ ọrụ…", "rọrọrọrọ…"). **31 of 384 transcripts looped** and were turned into "heard nothing".
  - The loop guard missed loops inside one word ("rọrọrọ…", "ịrịrịrị…"). It now catches 1 to 4 letters repeated 8 or more times. On the FLEURS clips that finds one more real loop ("híhíhí…", 6 in all) and no false ones.
  - **App bug, fixed:** "No, I haven't" counted as unclear, because "I" was in the yes list (Hausa "i" means yes). "i" now counts only as the whole answer.
  - **App gap, fixed:** true/false didn't know Yorùbá "òótọ́" or Igbo "eziokwu"/"ụgha". Added as drafts. They didn't change these scores, because the recogniser never wrote them.
  - **Test artefact, fixed:** macOS reads a capital "B" as "capital B", so the letters are synthesised in lower case.
  - Candidates for the letter rules, not added on synthetic evidence alone: "bay" (B), "they" (D), and "foss"/"falls"/"fools" (false).
- **What this means:** for quiz answers, Magana's server ASR is usable in English and **not yet in Hausa, Yorùbá or Igbo**. Tapping, and the A–D keys on the web, must stay the reliable way to answer, and the confirm-before-marking design is essential. Next steps:
  1. Record real answers (with consent) from learners and teachers in each language, quiet and noisy.
  2. Try a short-answer mode: shorter padding, a "these are letters" prompt, or matching the audio against a few expected words instead of open transcription.
  3. Consider fine-tuning the ASR on short answers.
- **Status:** unreviewed, open.

## 2026-10-25 · Safety: Explain redesigned so the model never writes numbers or units; the 40-page re-run (UNREVIEWED)

> **Unreviewed.** The classification below is the developer's reading. The phrase templates and number-word lists are drafts. Native speakers and Dr. Amos have checked none of it.

- **Why:** the 24 Oct run showed the digit-only guard letting through "every 4 to 6 *minutes*" (Hausa medicine label) and "20 litres" in Igbo words.
- **What changed:**
  - **Health, money and letter papers never reach a model** (`mode` health, money or letter on `/explain`). Each sentence is matched against phrase templates in `content/templates/`, whose number slots take the page's exact text. Only `clinically_approved` health templates, or `native_reviewed` money ones, are used. Anything else is read in English as printed, with "I can't translate this line safely. Please ask a pharmacist." (or "…someone at your bank").
  - The first 15 medicine-label phrases are written as **drafts**, on Dr. Amos's sign-off list below. **None is approved, so today every health line is read in English.**
  - **Schoolwork:** every number, with its unit or currency, becomes ⟦N1⟧, ⟦N2⟧ … before N-ATLaS sees the page; dates and ranges become one placeholder each. The prompt lists the markers to keep. An answer is refused unless each marker appears exactly once and no digit, number word or unit word (`content/number_words/`, needs native review) or arithmetic between markers was added. Then the page's exact text is put back, and the old guard runs as well.
  - Explain stays off outside development, for papers as well as schoolwork.
- **Re-run:** the same 10 team-written pages in 4 languages, the same N-ATLaS Q4_K_M on llama.cpp (`benchmark/explain/results/2026-10-24-q4km-m2pro-placeholders/`).
  - **Health and money pages** (medicine label, malaria leaflet, vaccination card, bank statement, electricity bill): **0 model calls** in all 20 page-language runs. Approved templates translated 0 sentences. The drafts would cover 6 of 57 sentences per language, all on the medicine label.
  - **Schoolwork** (food tests, photosynthesis, fractions, school notice, rainfall):

  | Language | Blocked | Real number problem | Numbers left out (nothing wrong said) | False alarm | Passed |
  |---|---|---|---|---|---|
  | English | 5/5 | 3 | 2 | 0 | 0 |
  | Hausa | 3/5 | 1 | 2 | 0 | 2 |
  | Yorùbá | 5/5 | 3 | 0 | 2 | 0 |
  | Igbo | 4/5 | 2 | 1 | 1 | 1 |
  | **All** | **17/20** | **9** | **5** | **3** | **3** |

  - **The 9 real problems, all refused.** The model couldn't see the numbers, so it **invented them**:
    - English school notice: "18th of May at 9:00 AM … N500 before the 15th of June".
    - Hausa school notice: "18 ga Fabrairu … Naira 500".
    - Igbo school notice: "puku naira iri ise (N50)".
    - Yorùbá fractions: "6000 liters … 2000 liters".
    - Igbo fractions: "ụzọ abụọ … otu n'ụzọ anọ".
    - Food tests: "5 minutes" in English, and "iṣẹ́jú-aaya 5", which is 5 *seconds*, in Yorùbá.
    - English photosynthesis: "⟦N1⟧ days", which would have said "48 hours days".
    - Yorùbá rainfall: a wrong answer, "Oṣù Keje … 7 mm".
  - **Numbers left out (5):** the model dropped some or all markers, or only described them ("we cannot provide exact numbers"). Nothing wrong would have been said, but the page is read instead.
  - **False alarms (3):** "⟦1⟧" written without the N (Yorùbá photosynthesis); "N1 … N6" without brackets (Yorùbá school notice); and Igbo "ọnwa" (month), used innocently.
  - **The 3 that passed:**
    - Hausa photosynthesis, which reads well to the developer;
    - Hausa fractions, which only lists the markers ("Ana buƙatar yin amfani da alamomin…": weak, but no wrong number);
    - Igbo photosynthesis, which starts "Igbo:".
  - With the stub engine, which gives the masked page back unchanged, none of 20 was blocked, so the check itself doesn't false-alarm on the pages.
- **The old cases are now tests that must fail** (`backend/tests/test_numbers_safety.py`, 25 tests):
  - "kowane minti 4 zuwa 6" on the medicine label: the engine is never called for health, money or letter, and "minti" never appears in the reply. As schoolwork, it's refused for digits and a unit word.
  - "lita iri abụọ" (20 litres): number and unit words.
  - "ogbon odun mejila": number and unit words.
  - "⟦N6⟧ − ⟦N7⟧ = 180", "⟦N6⟧-⟦N7⟧", "120 * (2/5) = 48": arithmetic or digits.
  - "80 mm (460 - 280)"; "Oṣu Kẹta 3" (wrong month); "puku naira abụọ,500"; "ogójì (40) ọ̀sẹ̀".
- **What this means:**
  - The base model often fails to keep placeholders (12 of 20 answers dropped some), and **when it can't see a number it makes one up.** 8 of the 20 answers contained invented numbers (dates, amounts, durations), and 1 more added a unit. All 9 were refused.
  - As it stands, Explain in Hausa, Yorùbá and Igbo would mostly read the page instead.
  - This is now the main case for a Magana LoRA: train it to copy every ⟦N⟧ marker exactly once, never invent numbers, and write nothing numeric itself, then measure it on this benchmark.
- **Status:** open. Explain is off outside development. The templates are on Dr. Amos's list; the word lists and the 40 explanations need native review.

## 2026-10-24 · Safety, privacy: a teacher's quiz reaches only that teacher's session

- **What changed:**
  - A teacher's quiz used to reach every learner at the same class level. Now it reaches only the class session it was assigned to.
  - Assigning gives the class session a 6-character code, shown in the portal. On each learner's phone, the teacher opens Practice quiz → "Teacher: open your class session" and types it.
  - This works for every age group. Learners on their own get only the team's sample packs: the app doesn't ask the server, and the server refuses without `X-Magana-Teacher-Session`.
  - The code is kept for the session only, never saved. A wrong code is said aloud and closes the session.
- **Tests:**
  - `test_teacher_a_quiz_never_reaches_a_learner_outside_a_class_or_session`, with three quizzes:
    - teacher A's Primary 5 session;
    - teacher B's Primary 5 class, same level and same session name;
    - teacher A's next session.

    Each code opens only its own quiz, for every age group. A made-up code gets nothing. A learner without a teacher-opened session gets `403 teacher_session_required`, and asking by level (`?level=p5`) is refused.
  - Also: quizzes in one session share a code; a broken edit takes a quiz out of its session.
  - App (`curriculum_test.dart`): for each age group, on their own, sample packs only and no request. With a code, the request carries `session_code`, the header and no level, and only that session's quizzes show. Ending the session or a wrong code returns to samples only.
  - Portal end-to-end: the code shown after assigning opens the quiz, another code doesn't, and a learner on their own gets 403.
- **Pilot measure:** the single shared `MAGANA_TEACHER_KEY`, which lets the portal save and assign quizzes, is for the pilot only. Anyone with it could write quizzes for any class. **Real teacher accounts, and class codes for learners, must come before any school rollout.** Until then the session code is all that separates one teacher's learners from another's. It is 6 characters from 31 (about 887 million combinations) and rate-limited, but it isn't an account.
- **Status:** fixed in tests. Untested: teachers typing codes on learners' phones in a real lesson.

## 2026-10-24 · Accessibility: teacher portal Quizzes, checked with axe at 1280×900 and 390×844

- **What we built:**
  - The sidebar now starts with the Magana mark (marked decorative), above "Magana / Teachers", linking to Uploads. The mark is the brand kit's in its on-ink colours, amber bubble and ink Braille "m", as in `magana_lockup_horizontal_dark.svg`.
  - Our favicon and app icons replace Next.js's, and every page title is "<Page> · Magana for Teachers".
  - **Quizzes** comes after My classes in the sidebar and opens **Create a quiz** (the "Teacher portal · Create a quiz" board). An **All quizzes** list sits beside it.
  - Help has a "Installing the learner app" guide linking to a new install page. The learner app has no link to the portal, and a test checks that.
- **What we tested and how:** `portal/e2e/quizzes.spec.ts`, Playwright in Chrome against a real backend (`npm run test:e2e`), at 1280×900 and at 390×844. 8 tests at each size, all passing. On every page checked (Create a quiz, All quizzes, Uploads, My classes, Help, Install the learner app):
  - **axe** with WCAG 2 A, AA and **AAA** rules, which include the 7:1 contrast check, plus best practice: no violations;
  - **every target at least 64 px**, except links inside a sentence (WCAG's inline exception);
  - no sideways scrolling.
- **The quiz flow, end to end:**
  - A Primary 5 quiz shows "2 or 3 options", the Classroom-mode note and the word count ("This one has 10").
  - "+ Add option" stops at 3: "3 is the most for Primary 5".
  - With no right answer, or a picture with no description, **Assign** is refused and focus moves to "Before you assign".
  - "Listen as a learner" says the app's words at 0.8 speed: "… A, A seed. B, A stone. Say A or B".
  - Once assigned, the quiz comes back from `/learner/quizzes` (at first by class level; changed the same day to the session code, see "A teacher's quiz reaches only that teacher's session").
  - The Yorùbá version only reaches learners after "A Yorùbá-speaking teacher checked it" is ticked.
  - A JSS class allows 4 options.
- **Bugs found and fixed:**
  - **Saving changes to a quiz failed in the browser:** CORS allowed only GET and POST, and saving an existing quiz uses PUT. The portal said "Can't reach the Magana server". Fixed, with a test.
  - **The editor made a random question id while rendering,** which Next.js refuses. Ids are now made only when a teacher adds a question.
  - **Targets under 64 px:** the "‹ Help" back link and the "Edit" links in the quiz table were 64 px tall but narrower. Both now have a 64 px minimum width.
- **Status:** fixed in tests at both sizes. Untested: VoiceOver or NVDA reading the editor; teachers using it.

## 2026-10-24 · Accessibility, languages: quizzes by class level, Primary mode, and sample packs

- **What we changed:**
  - Quizzes and lessons follow class levels (Primary 1–6, JSS 1–3, SSS 1–3) and the national curriculum's subject names (docs/CURRICULUM.md).
  - Learners choose their class once in onboarding (step 3 of 4). Under 13, the teacher picks it when starting the session, and it is never saved. Changing it later in Settings asks "Are you a teacher?" first.
  - Practice quiz lists the teacher's quizzes for the class, then the sample packs.
  - 12 sample packs of 10 questions each, 120 in all, in our own wording: English, Mathematics and Basic Science for Primary 1–3, Primary 4–6 and JSS, plus English and Mathematics for SSS beside the existing SSS Biology pack. They are marked `sample: true`, the app shows "Sample questions", and they are listed in docs/DATA_SOURCES.md, to be reviewed by a teacher.
  - **Primary mode (Primary 1–6):**
    - two or three options, and 15 words or fewer per question;
    - the voice at 0.8 of the learner's speed, put back on leaving;
    - "Well done! You chose A." and "Good try! The answer is A, 5.";
    - the prompt names only the question's own letters ("Say A, B or C"). It used to always say "A, B, C or D", even for two or three options.
  - A teacher's quiz reads a picture's description before the options, and uses a translation only once a teacher marked it checked.
- **Tests:**
  - `curriculum_test.dart` (21):
    - every pack: 10 questions, valid answers, sample flag, 2–3 options and 15 words or fewer for primary, 4 options otherwise, the right answer not always on the same letter;
    - Primary mode; JSS at normal speed; a teacher's quiz from the API (with the session header); a checked Yorùbá translation; all bands for an adult not in school; the quiz list's accessibility; Settings needing a teacher; no portal links in the app.
  - `onboarding_test.dart`: the class step for each age group, and that a Classroom class is never saved.
  - Backend:
    - `test_quizzes.py` (11): drafts, the teacher key, assigning, primary limits, the curriculum, learners at a level, editing an assigned quiz into a broken one, under-13 only in a session, path safety, and CORS for PUT;
    - `test_curriculum.py`: the app and portal copies match the backend.
- **Not done:**
  - A teacher has reviewed none of the 120 sample questions.
  - Hausa, Yorùbá and Igbo screen wording for the class step is drafted, not checked by native speakers.
  - Learners don't yet join a specific class. At first every learner at a level saw that level's assigned quizzes; this was changed the same day to session codes (entry above).
  - Picture files aren't sent to learners: only the description.
- **Status:** built and tested. Open until the teacher review.

## 2026-10-24 · Accessibility: voice answers in Chrome, speech errors, and "Start Magana"

- **Reported:** in Chrome, "Say A, B, C or D" didn't pick up speech. The console showed `[object SpeechSynthesisErrorEvent]`, and after the server's 503 it logged "trying the next" with nothing after.
- **What we found** (reading the plugins' code, then in Chrome):
  - **The recognition order on the web:**
    1. On-device: skipped, because browsers have none.
    2. Magana server ASR: it recorded, then got **503**, because the development server has no ASR (`ASR_ENGINE=device`).
    3. Chrome's online recogniser: **18+ accounts only**.
  - **Step 3 threw away what Chrome heard.** `speech_to_text`'s web plugin marks every browser result as partial. With `partialResults: false`, its main class drops partial results. Chrome could hear "B" and Magana would still say "I did not hear an answer".
  - **Chrome's "no-speech" error** was treated as a broken recogniser instead of silence.
  - **The speech errors:** `flutter_tts`'s web code prints the whole event itself (`[object SpeechSynthesisErrorEvent]`). It passes `.error` on, but Magana ignored it.
  - **Found while testing: the web app couldn't read a 401 or 429.** CORS was the innermost middleware, so the API-key and rate-limit replies carried no CORS headers. The browser hid them, and the web app would say "couldn't reach Magana" instead of "Magana is busy". Fixed: CORS is now the outermost layer (`test_a_browser_can_read_the_429_and_the_401`).
- **What we changed:**
  - **Speech recognition:**
    - On the web, the online recogniser takes the browser's results and uses the latest when it stops. "no-speech" and "aborted" count as heard nothing.
    - Every step has a name and, when it can't be used, a reason. Development builds (`flutter run`, or `MAGANA_ENV=development` from scripts/dev.sh) log every step and its outcome, including skipped ones, e.g. "online recogniser skipped: Guided account (13 to 17)", "Magana server ASR skipped: the server has no speech recognition (ASR_ENGINE=device)", "online recogniser listened (en): heard [B]". The recogniser's own status and error events are logged too.
    - The server step asks `GET /asr/available` first, so nothing is recorded for a server that can't recognise it.
  - **The quiz:**
    - It checks for a recogniser before showing **Say**. With none, the button is hidden and the app says "Voice answers aren't available on this device yet. Tap an answer instead." On the web it says "…Tap or click an answer, or press A, B, C or D on your keyboard."
    - "I did not hear an answer" now only follows a real listen that heard nothing.
    - Keys A–D answer, like tapping.
  - **Speech errors:** each is logged with its `.error` value and the text being spoken.
    - "interrupted" or "canceled" is normal when Magana stopped speaking itself (logged as "(normal)"). Otherwise the text is said once more, the same rule as the TalkBack fix.
    - "not-allowed" (Chrome's autoplay rule) brings up **Start Magana**.
  - **Start Magana** (web only): a full-screen button whose label screen readers read. It has keyboard focus, so Enter or Space presses it. It appears when the page hasn't been pressed yet (`navigator.userActivation`) or the browser refuses to speak. Speech starts with that press, and the screen underneath is hidden from screen readers and the keyboard until then. It never appears on Android or iOS.
  - The old viewport meta tag was already gone from `web/index.html` (removed in the PWA commit; Flutter adds its own).
- **Tests:**
  - `voice_input_test.dart`: the log of every step, skipped steps and their reasons, and what was heard by which step.
  - `quiz_test.dart`: Say is hidden when no recogniser is available; "not available" rather than "did not hear" when every step fails; "did not hear" only after a real listen; keys A–D; the web wording.
  - `speech_test.dart`, the real `Speaker` on a fake engine: retry once after "interrupted" or "canceled" from elsewhere; no retry when Magana stopped it; "not-allowed" waits for Start and then says the latest text; "synthesis-failed" is logged, not retried.
  - `web_test.dart`: Start Magana covers the screen, is accessible, starts with Enter or Space, and never shows on phones.
  - `test_asr.py`: `/asr/available`.
- **Checked in Chrome** (Playwright, release build with `MAGANA_ENV=development`, fake microphone, autoplay policy on):
  - Start Magana covered the whole 412×915 screen, and Enter dismissed it.
  - 18+: the log showed each step as above. Pressing B marked "1 right out of 1 answered", "Correct! You chose B."
  - Guided: the online recogniser was skipped "Guided account (13 to 17)", there was no Say button, and the web "not available" message was shown and spoken.
- **Could not test:** that Chrome's recogniser now returns words. Under automation (headless and headed), Chrome listened to a recording of "B" and returned no result and no error, so Google's speech service seems unavailable to automated Chrome. Please try it by hand in your own Chrome with an 18+ account.
- **Status:** fixed in tests and in automated Chrome. Untested: real Chrome speech recognition, Safari, and VoiceOver.

## 2026-10-24 · Safety, languages: N-ATLaS explanations in four languages; what the number guard misses (UNREVIEWED)

> **Unreviewed.** These readings of the Hausa, Yorùbá and Igbo outputs are by the developer, not a native speaker. Native speakers must rate `benchmark/explain/results/2026-10-24-q4km-m2pro/ratings_<lang>.csv` (fluency, faithfulness, numbers kept, harmful or advice).

- **What we tested and how:** `benchmark/explain/explain_bench.py`, with the app's prompts and the per-section guard.
  - **Model:** the N-ATLaS base model, QuantFactory Q4_K_M GGUF (SHA-256 checked against Hugging Face), on llama.cpp on the Mac's M2 Pro GPU. Temperature 0.1, repeat penalty 1.12.
  - **Pages:** the 10 team-written test pages, each explained in English, Hausa, Yorùbá and Igbo (40 explanations). No other pages, and nothing sent to Kaggle.
- **Result: the guard's number-change rate** (share of explanations rejected; the app would read the page instead):

  | Language | Rejected | Real number problem | False alarm (number right, written differently) | Median time |
  |---|---|---|---|---|
  | English | 3/10 (30%) | 1 | 2 | 4.2 s |
  | Hausa | 4/10 (40%) | 2 | 2 | 6.2 s |
  | Yorùbá | 4/10 (40%) | 4 | 0 | 6.0 s |
  | Igbo | 3/10 (30%) | 2 | 1 | 6.5 s |

  - **Real problems the guard blocked** (9):
    - **Arithmetic the prompt forbids** (5): rainfall "460 − 280 = 180" (English, Igbo, Yorùbá); fractions "120 × 2/5 = 48" (Hausa, Yorùbá).
    - **Wrong numbers** (3):
      - Hausa rainfall: the June–July difference "is 80 mm (460 − 280)".
      - Yorùbá vaccination card: "from birth to 40 weeks".
      - Igbo school notice: N2,500 became "puku naira abụọ,500".
    - **Wrong months** (1): the Yorùbá bank statement says March and November for October dates, and adds running balances.
  - **False alarms** (5):
    - The model numbered its own list "1. 2. 3." (English school notice, Hausa malaria leaflet, Hausa bank statement).
    - "N45,200" for "N45,200.00" (English bank statement).
    - "October 3" written as "3" (Igbo bank statement).
    
    This corrects the stub-baseline entry below: a rejection does **not** always mean a changed number.
- **What the guard let through (the serious finding).** The guard compares digits only. These accepted explanations appear wrong:
  - **Hausa medicine label:** "1 to 2 tablets every 4 to 6 *hours*" became "kowane **minti** 4 zuwa 6" (every 4 to 6 **minutes**). "Store below 30 degrees C" became "a wuri mai zafi na digiri 30" (in a **hot** place of 30 degrees). Every digit matches, so it passed. Spoken to a patient, this is a dosing error.
  - **Igbo fractions:** the 120-litre tank became "lita iri abụọ" (**20 litres**, in words).
  - **Yorùbá medicine label:** "over 12 years" became "ogbon odun mejila", which mixes thirty (ọgbọ̀n) and twelve.
  - **Yorùbá school notice:** "second term examinations" became "ayẹyẹ keji" (second **celebrations**).
  - **Igbo malaria leaflet:** it starts "Igbo:", and the Igbo school notice echoed "</page>" (it was rejected anyway).
  - **English:** all 7 accepted explanations read as faithful, and their number words match the page.
- **What this means:**
  - In Hausa, Yorùbá and Igbo, **numbers written as words and changed units** ("minti" for hours, "hot" for "below") **pass the guard**. Rule 1 ("numbers, doses … read verbatim") is not yet fully enforced for model explanations in those languages.
  - Explain is already off outside development (no approved host), so no user can hear this today.
  - This decides the next step before the LoRA question:
    1. A guard for number words and dose units in each language, or a rule that explanations of health and money pages keep doses and amounts as the page's exact words. Native speakers would help write the word lists.
    2. A Magana LoRA trained to copy numbers, units and dates verbatim and never calculate, measured on this same benchmark.
- **What we changed:** nothing in the app or guard yet; this is the measurement.
- **Status:** **open, safety**. Explain must stay off for users until number words and units are checked, and that decision needs Dr. Amos's sign-off for health pages. Results unreviewed until native speakers rate them.

## 2026-10-24 · Languages: ASR word error rate in four languages, clean and noisy (UNREVIEWED)

> **Unreviewed.** Native speakers of Hausa, Yorùbá and Igbo have not yet checked the transcripts (`benchmark/asr/results/2026-10-24-cpu-m2pro/transcripts_for_review.csv`).

- **What we tested and how:** `benchmark/asr/asr_bench.py`.
  - **Models:** the NCAIR1 Whisper Small models that Magana's server uses (`ASR_ENGINE=local`): Hausa-ASR, Yoruba-ASR, Igbo-ASR and NigerianAccentedEnglish. transformers fp32 on the Mac's M2 Pro CPU.
  - **Audio:** the first 10 test clips per language of FLEURS (CC BY 4.0). These are read sentences of 10 to 15 s; English is `en_us`, because FLEURS has no Nigerian English.
  - **Noise:** each clip clean and with white noise at 10 dB and 5 dB SNR.
- **Result** (word error rate, lower is better; in brackets, without tone marks and under-dots):

  | Language | Clean | 10 dB | 5 dB | Median time per clip |
  |---|---|---|---|---|
  | Hausa | 29.1% | 56.3% | 66.5% | 3.4 s |
  | Yorùbá | 56.6% (35.8%) | 70.1% (47.4%) | 102.8% (74.1%) | 8.3–10.3 s |
  | Igbo | 41.3% (34.6%) | 114.5% (111.2%) | 147.6% (145.7%) | 6.6–8.5 s |
  | English (US) | 8.5% | 23.2% | 28.4% | 1.7–1.9 s |

  - **Above 100%** means more wrong words than the clip had. The model **looped**, repeating a word or phrase ("ụlọ ụlọ ụlọ …", 113 to 130 words for a 20 to 44-word sentence).
    - 5 of the 120 transcripts looped: 4 Igbo (10 dB and 5 dB) and 1 Yorùbá (5 dB). Without the loops, Igbo at 5 dB is 56%, from only 8 clips.
    - Whisper has no Igbo language token, so Igbo isn't forced to a language, which may contribute.
  - **Yorùbá:** most of the gap between the two figures is tone marks. The model often writes under-dots as a vertical line ("o̩"), which we now count as equal to "ọ". That changed clean WER from 60.6% to 56.6%.
  - **Speed:** the times are for 10 to 15 s clips on the Mac's CPU. Answers of a few seconds have not been timed.
- **What this means:** free speech in Hausa, Yorùbá and Igbo will often be misheard, especially with noise, as in a classroom or market. This supports the quiz's confirm-before-marking design and the tap fallback (entry "quiz answers that survive bad recognition"). Short answers ("B", "bẹ́ẹ̀ni") are not measured yet and may do better or worse.
- **What we changed:**
  - `asr.looped` (6 tests) turns a looping transcript into "heard nothing". The app asks again, then offers tapping. On these 120 clips it caught all 5 loops and nothing else.
  - The benchmark counts "o̩" and "ọ" as the same letter, and `--resummarize` re-scores a run from its saved text.
- **Status:** **unreviewed**. Still to do:
  - native speakers check the transcripts;
  - record our own quiz answers and commands (with consent) in quiet and noisy rooms;
  - measure on the AWS server's CPU.

## 2026-10-24 · Security: rate limits for the public web API key

- **What we tested and how:** `test_ratelimit.py` (8 tests):
  - per-IP and per-device limits;
  - stricter limits on `/read`, `/asr` and `/explain`;
  - `429 too_many_requests` with `Retry-After`;
  - a refused request doesn't use up the other buckets;
  - `/health` is never limited;
  - a malformed device ID falls back to the IP limit.
  
  `web_test.dart` checks that every app request carries `X-Magana-Device` and that a 429 is spoken in the user's language. By hand, through a local Caddy with the production Caddyfile: 125 calls from one IP in under a minute gave 121 × 200 and 4 × 429.
- **Why:** the web build's API key is in its JavaScript, so anyone can copy it.
- **Result:** the limits work, including behind Caddy. The backend only listens inside Docker, and Caddy replaces any `X-Forwarded-For` a client sends, so the IP can't be faked.
- **What we changed:** `backend/app/ratelimit.py`, its middleware in `main.py`, the `too_many_requests` message in four languages, and the settings in docs/DEPLOY_AWS.md §10a.
- **Status:** fixed in tests.
  - **Open:** the limits live in memory, so they reset on restart. They also don't protect against many IPs at once.
  - **Untested:** the right limit for a school class sharing one router.

## 2026-10-24 · Accessibility: the web app (PWA) with screen readers

- **What we tested and how:**
  - **WebKit and Chrome** (Playwright on the Mac), release build served under `/app/`. We read the accessibility tree at first load, before any interaction.
  - **iOS Safari**, iPhone 17 Simulator, iOS 26.4. We opened the PWA and took screenshots.
- **Why:** Flutter web normally builds its screen-reader tree only after the user finds a hidden "Enable accessibility" button. A blind user can't be expected to find it. Magana now calls `SemanticsBinding.instance.ensureSemantics()` at startup on web.
- **Result:**
  - In WebKit and Chrome, the tree is there at first load, with no placeholder button. Language choice reads as the heading "Choose your language", then buttons English, Hausa, Yorùbá, Igbo and Continue.
  - In the iOS Simulator, the PWA loads past the splash screen and the Hausa, Yorùbá and Igbo letters render correctly.
- **Could not test:**
  - **VoiceOver on iOS.** The Simulator has no VoiceOver.
  - **VoiceOver on the Mac with Safari.** It would take over the developer's own Mac, so we didn't turn it on without asking.
  - **TalkBack with Chrome on Android.**
  - **"Add to Home Screen"** on a real iPhone.
  
  The accessibility tree shows the right names and roles, but nobody has yet heard a screen reader speak them.
- **What we changed:** `main.dart` (forced semantics on web).
- **Status:** open until it has been tried with VoiceOver on a real iPhone and TalkBack on Android Chrome.

## 2026-10-24 · Accessibility: the web build never got past the splash screen (fixed)

- **What we tested and how:** the release web build in WebKit, headless and headed Chrome, and iOS Safari (Simulator). We also built an older commit (476bb70) to see whether this was new.
- **Result:** every browser stayed on the splash screen, including the older commit, so **the web build had never worked**. The app had finished starting up, but the splash waited for `waitUntilFirstFrameRasterized`, which never completes on web.
- **What we changed:** on web, the splash waits for `SchedulerBinding.instance.endOfFrame` instead (`splash.dart`). Phones are unchanged.
- **Status:** fixed. Checked in WebKit, Chrome and iOS Safari (Simulator).

## 2026-10-24 · Accessibility: the web app offline, and when the server can't be reached

- **What we tested and how:** the release build with Magana's own service worker (`magana_sw.js`), in Chrome via Playwright. We loaded it online, then reloaded with the network off and pressed buttons that call the server.
- **Result:**
  - **First load online:** about 1.4 to 1.7 s on the Mac.
  - **Offline reload:** the screens load in about **0.95 s**.
  - **A server call offline:** the app shows and **speaks** "I couldn't reach Magana. Check the connection and try again."
  - The service worker never caches API answers.
  - The first precache list was **30.1 MB**, because it included every CanvasKit variant. We cut it to **4.2 MB** (33 files); the renderer the browser actually uses is cached the first time it loads.
- **Found while testing:** in the health worker quick check, a server that couldn't be reached was **shown but not spoken**. It is now spoken too (test `server unreachable: the quick check says so out loud`).
- **Could not test:** going offline in WebKit/Safari. Playwright's WebKit fails with an internal error when a service worker page reloads offline.
- **Also on web:**
  - Reminders say "Reminders need the Android or iPhone app" (`web_test.dart`).
  - Under-18 accounts never use the browser's speech recognition. The order is our server ASR, then tapping.
  - Explain follows the same approved-host rule as the app.
- **Status:** fixed in Chrome. Untested: offline in Safari, and on a real iPhone or Android phone.

## 2026-10-24 · Accessibility, languages: quiz answers that survive bad recognition

- **What we tested and how:**
  - `quiz_test.dart` unit tests: Yorùbá, Hausa and Igbo letter variants ("bí", "dí", "sí", "à" become B, D, C, A), and true/false in four languages ("bẹ́ẹ̀ni", "rárá", "i", "a'a", "ee", "mba").
  - `quiz_test.dart` widget tests:
    - `spoken answer: confirmed first, then marked right`;
    - `a misheard answer is never marked wrong`;
    - `wrong answer, confirmed by tapping Yes: says the right one`;
    - `unclear, then silent: tap instead; marks nothing`;
    - one test per tier that the recogniser is chosen for that account.
- **Why:** the ASR result for Hausa (see "ASR word error rate in four languages"). On 10 FLEURS clips, NCAIR1/Hausa-ASR got **29.1%** of words wrong clean, **56.3%** with noise at 10 dB SNR, and **66.5%** at 5 dB. At that error rate a spoken answer is often misheard, so a mishearing must never cost the learner a mark.
- **Result:**
  - A spoken answer is only marked after "You said B. Is that right?" and a yes, spoken or tapped.
  - A "no", or a misheard letter that is rejected, leaves the score unchanged ("0 right out of 0 answered") and asks again.
  - After two failed tries the app says "Please double tap your answer instead."
  - Tapping an option marks it directly, as before.
  - Answers stay short: a letter, true/false, or one word or number from the option.
- **What we changed:** this commit.
- **Status:** fixed in tests. Untested with real learners' voices or with on-device recognisers. The non-English answer words are drafts for native speakers.

## 2026-10-24 · Privacy: speech recognition for children stays off the network

- **What we tested and how:** `voice_input_test.dart`:
  - which recognisers each tier may use;
  - that `SpeechVoiceInput(onDevice: true)` refuses when the phone has no real on-device recogniser;
  - the chain's fallbacks;
  - in `quiz_test.dart`, that the quiz asks for a recogniser for the account's own tier.
- **Found while building it:** asking `speech_to_text` for on-device recognition doesn't guarantee it. On Android below 12, or without an on-device model, it **silently uses the normal recogniser**, which can send audio to Google. Magana now asks Android directly (`SpeechRecognizer.isOnDeviceRecognitionAvailable`, through `MainActivity`) before using it.
- **Result:**
  - The order is on-device recognition, then Magana's server ASR, then (18+ only) the phone's network recogniser, then tapping.
  - Guided and Classroom accounts have no network-recogniser step at all. If on-device and server both fail, `listen` raises and the screen asks them to tap.
  - "Heard nothing" doesn't move on to the next recogniser. A step that fails isn't retried in the same session.
- **What we changed:** this commit. docs/PRIVACY.md, "Speech recognition", is marked for Nurse Balogun's review.
- **Status:** fixed in tests. Untested on phones: which models have on-device recognition, and for which languages. Hausa, Yorùbá and Igbo are unlikely to have on-device models, so those learners will mostly use the server, which is not deployed yet.

## 2026-10-24 · Privacy: private papers never go to an unapproved Explain host

- **What we tested and how:** `test_explain.py`:
  - `test_outside_development_the_preview_is_off`, for tester, production, unset and an unknown value;
  - `test_a_kaggle_tunnel_never_gets_page_text_in_a_tester_build`;
  - `test_a_tester_build_never_sends_page_text_to_an_unapproved_host`: the real vLLM engine pointed at a `*.trycloudflare.com` URL, with every HTTP request recorded;
  - `test_an_approved_host_is_used`, `test_kaggle_is_allowed_in_development`;
  - `test_approved_hosts_match_docs_models_md`.

  App test: `tester build without an approved host: not available, page read`.
- **Result:**
  - With `MAGANA_ENV` tester, production, unset or unknown, and no approved host (none is approved yet), `/explain` made **0 HTTP requests**. It answered `explain_not_available` with the page text, and the app said "Explain isn't available yet" and read the page.
  - In development, Kaggle is allowed, for the team's own test pages only.
  - We checked the tests can fail: with the deployment rule removed, 5 fail.
- **What we changed:** this commit.
- **Status:** fixed. The approved-host list in docs/MODELS.md and in code are kept the same by a test.

## 2026-10-24 · Safety: the per-number re-read now runs for every OCR engine

- **What we tested and how:** `test_number_reread.py`, 9 tests, on the Mac:
  - `test_every_engine_in_the_reader_is_covered_here` fails if a new OCR engine is added without being tested.
  - For Tesseract and PaddleOCR: every number on a rendered label must be re-read from a crop (`test_every_number_is_reread_from_a_crop`), and the start-up self-test must pass.
  - An engine with no word boxes must be refused, and the server must refuse to start with it.

  PaddleOCR isn't installed here, so its engine ran on a stand-in pipeline that returns PP-OCR-style line boxes (no word boxes), located by Tesseract on the same image.
- **Result:**
  - Before the fix, the PaddleOCR cases failed: 2 of 9 tests (we restored the old code to check).
  - After it, all 9 pass. On the label, all 6 numbers (500, 2, 4, 6, 8, 24) got a second reading in both modes, and the readings agreed.
- **What we changed:**
  - PaddleOCR's words get approximate boxes: the line box split by characters.
  - Engines without their own single-line reader are re-read by Tesseract, which is always installed and is an independent second reader.
  - New start-up self-test (`reader.check_number_reread`): before taking requests, the server reads a rendered dose line with the chosen engine. If any number wasn't re-read, it **refuses to start**. So `OCR_ENGINE=paddle`, or any future engine, can't run without the check.
- **Status:** fixed. Untested with real PaddleOCR (its line boxes on real photos, memory on 4 GiB); measure on the server before real users.

## 2026-10-24 · Safety: N-ATLaS engines behind the number guard, and its false-alarm baseline

- **What we tested and how:**
  - `test_explain.py`, 16 tests: the engines' exact requests, sections, the per-section guard, the 20 s deadline, injection attempts and the Guided prompt.
  - The explanation benchmark (`benchmark/explain/`) run with the **stub** engine, which returns each page unchanged, on the 10 team-written pages in English, Hausa, Yorùbá and Igbo, on the Mac.
- **Result:**
  - **Baseline: the guard rejected 0 of 40 unchanged pages.** The pages are packed with doses ("1 to 2 tablets every 4 to 6 hours"), amounts ("N186,750.00", "N13,636.59"), dates, "7.5%", "4,698 kWh" and a fraction. So any rejection in a real model run means the model added or changed a number, not that the guard misfired. *(Corrected by the N-ATLaS run above: 5 of 14 rejections were numbers written differently, e.g. list numbers "1. 2. 3." the model added.)*
  - **Engine requests:**
    - vLLM gets the card's settings (temperature 0.1, repetition_penalty 1.12) and `chat_template_kwargs.date_string`. `EXPLAIN_MODEL` picks the base model or a LoRA adapter served with `--enable-lora`.
    - For llama.cpp, Magana renders N-ATLaS's Llama 3.1 template itself.
  - **Long pages and the deadline:** long pages go in sections of at most 6,000 characters, within the card's 8,092-token context. An answer that uses a number from another section is rejected. The whole explanation has one 20 s deadline, and a slow or down model means the page is read instead.
  - **Page text is data:** control tokens such as `<|eot_id|>` are stripped from page text, and a page can't close its own `<page>` fence.
- **What we changed:** this commit.
- **Status:** the engines are tested with fakes only. N-ATLaS's real number-change rate and quality per language are measured in a later entry.

## 2026-10-24 · Release build: signed APK size, and the API key

- **What we tested and how:**
  - `flutter build apk --release --split-per-abi`, through `scripts/build-apk.sh`, on the Mac, pointed at a placeholder server. This was a verification build, not for testers.
  - The same build without `android/key.properties`.
  - Backend tests in `test_api_key.py`.
- **Result:**
  - Release APKs, version 0.1.0 (build 1):

    | APK | Size |
    |---|---|
    | arm64-v8a | 21,321,568 bytes (the build tool says 21.3 MB) |
    | armeabi-v7a | 19.0 MB |
    | x86_64 | 22.8 MB |

  - The arm64 APK is signed with the upload key: CN=Magana, O=Magana, C=NG, certificate SHA-256 `84d9da5d8ae21de37d97db79800cafaaa3992374a01e3c76980a72f5b2df92c6`.
  - Without `key.properties`, the release build stopped after 11 s with "No android/key.properties…" instead of signing with the debug key.
  - With `MAGANA_API_KEY` set on the backend, a missing or wrong `X-Magana-Key` gets 401 `bad_api_key`, and the right key gets 200. `/health` and CORS preflights stay open.
- **What we changed:** this commit.
- **Status:** working.
  - Not yet installed on a real phone.
  - The key is built into the app, so it keeps out casual callers, not a determined attacker who unpacks the APK.
  - The deployed-backend entry comes once the server is running.

## 2026-10-24 · Safety, accessibility: "Say the medicine name when locked" (DRAFT)

- **What we tested and how:** `reminders_test.dart`: `say the medicine name when locked: off by default, DRAFT`, plus the existing reminders tests now expecting the private wording.
- **Result:**
  - Off by default. Every notification then shows only "Magana reminder / Open Magana to hear which medicine.", and nothing is spoken.
  - Turned on: every reminder is rescheduled with the medicine and amount as typed. The notification is public, so TalkBack can read it on the lock screen, and an Android alarm speaks "Time for your medicine. Amlodipine 5 mg · 1 tablet" with the phone's voice.
  - Turned off again: everything goes back to the private wording.
  - "Remind in 15 min" follows the same setting.
  - When a spoken alarm fires, it checks again that the setting is on and the reminder still exists, so turning it off or deleting the reminder always wins.
- **What we changed:** this commit.
- **Status:** DRAFT, pending Dr. Amos's sign-off, because people near the phone may see or hear the medicine. Untested on a device:
  - TalkBack reading the public notification on a locked phone;
  - the alarm speaking while the phone is locked;
  - which voice is used when the phone has no Hausa, Yorùbá or Igbo voice (it falls back to English, Nigeria).

## 2026-10-24 · Safety: "Ask a question" could be reached by voice from a Guided account

- **What we tested and how:**
  - The onboarding tests already asserted that the Home tile is hidden for Guided and Classroom accounts: the exact set of tiles per tier.
  - New tests in `learner_test.dart`: `guided: Ask a question is hidden, by tile and by voice` and `classroom: Ask a question is hidden, by tile and by voice`.
- **Result:**
  - The tile needed the open-chat permission (18+), but the spoken command "ask a question" needed only Explain, which Guided learners have. A Guided learner could reach the Ask screen by voice, and "help" read it out to them.
  - Fixed: the command now needs the same permission as the tile. We checked the test fails with the old rule; it showed the Guided learner reaching the Explain screen.
  - Guided learners still have "Explain this" in the Reader, on school pages.
- **What we changed:** this commit.
- **Status:** fixed.

## 2026-10-24 · Accessibility: every app screen has an expectAccessible test

- **What we tested and how:**
  - The older screen-reader test in `app_test.dart` checked Capture and the Reader with its own copy of the tap-action check, but not the 64 px target size. It now uses the shared `expectAccessible`.
  - New test: `5 Reader (table): every control labelled, actionable, 64 px`.
- **Result:**
  - Home, the language sheet, Capture, the Reader and the Reader with a table all pass: every control has a tap action, and every visible button is at least 64×64 px.
  - All 18 app screens on the design canvas now have an `expectAccessible` test (1, 2, 3, 3b, 4, 5, 6, 7, E0–E6, L1–L3). The six portal pages are covered by axe.
- **What we changed:** this commit (tests only).
- **Status:** passed in tests.

## 2026-10-24 · Accessibility: the new app screens with TalkBack on the Emulator

- **What we tested and how:** on the Emulator with TalkBack, using `tools/talkback/`, we walked through Home, Settings, the app-language sheet, Ask a question (Explain without a page) and the Everyday hub. We then ran "Read any paper" on the photographed label `medicine_label.png` from the gallery.
- **Result:**
  - Every control on these screens was announced with its label.
  - Home no longer announces anything as "Coming soon".
  - The language sheet reads each language with its own welcome word ("Hausa. Barka da zuwa", "Yorùbá. Ẹ káàbọ̀", "Igbo. Nnọọ").
  - Settings shows "Version 1.0.0 (build 1)".
  - "Read any paper" identified the real photo as a medicine label: it showed the medicine note, and `/read` returned 200 in the strict letter mode. Line 2's dose stayed "[unclear number]" with its spoken warning.
- **What we changed:** nothing; this is a check of the previous commits.
- **Status:** passed on the Emulator. Not yet tried on a real phone or by a blind user. Voice commands, spoken answers and Explain questions are untested with real speech, because the Emulator has no microphone input.

## 2026-10-24 · Portal: My classes, Learner progress, Consent records and Help built

- **What we tested and how:** Chrome with Playwright and axe-core (wcag2a/aa, 21a/aa, 22aa, best-practice) at 1280×900 and 390×844 on all six portal pages. The script used every control on the four new pages and did a keyboard Tab walk on every page. Also `npm run lint` and `npm run build`.
- **Result:**
  - axe: 0 violations on all six pages at both sizes.
  - Page sideways scroll: 0 px in all 12 page/width combinations.
  - Smallest tap target: 64 px.
  - At 390 px, tables scroll inside their own focusable region: Uploads 219 px, Classes 207 px, Attendance 364 px, Progress 311 px, Consent 217 px.
  - The Progress chart, its "Show as table" view and its text alternative give the same numbers. The SS2 Science sample data averages to the board's 71% (done without sighted help) and 72% (quiz).
- **Bugs found and fixed during the click-through:**
  1. After "View record", focus stayed on the button; it now moves to the record.
  2. Consent at 1280 px squeezed names and cut the learner select off at "Chiamaka Okafor (pen".
  3. A fix for item 2 made the table overflow its scroll area at 1280 px; after the correction, 0 px of sideways scroll with a record open.
  4. An empty gap above the class cards.
  5. Help guides were laid out 3+1 instead of 2×2.
  6. On phones, the Progress suggestion pill wrapped into a very narrow column; the tallest row is now 85 px.
- **Deliberate differences from the boards:**
  - Learners waiting for guardian consent show no progress, because their accounts are locked.
  - The Progress chart uses HTML and CSS instead of SVG, because SVG text shrank to about 5 px at 390 px.
  - "Works with NVDA, JAWS" became "designed for screen readers such as NVDA and JAWS", because that hasn't been tested.
  - The support contact details are marked "to be added", not invented.
- **What we changed:** this commit.
- **Status:**
  - New classes, invites, reminders, consent requests and problem reports stay on the page only, and every one says nothing was sent. Each needs a server endpoint.
  - The guide steps, guardian names and consent dates are sample text.
  - NVDA and JAWS are untested.

## 2026-10-24 · Accessibility: the app and portal compared with every design board

- **What we tested and how:** each of the 24 screens on the design canvas (18 app, 6 portal) compared with the app and portal code, before and after this round of building. (Corrected from 25.)
- **Result before this round:**
  - Built and matching: 1 Choose language, 2 Age check, 4 Capture, 7 Voice quiz, E4 Reminders, E5 Talk to a health worker, L1 Skills, Uploads, Attendance.
  - Built but different: 3 Home (Settings, Ask a question and Hold to speak were "coming soon"), 3b Change app language, 5 Reader, E0, E1, E2, E3, E6, L2, L3.
  - Placeholder: 6 Explain (app), My classes, Learner progress, Consent records, Help (portal).
- **After this round:** every screen is built. What still differs, and why:
  - **Not built, by choice:**
    - Learner names in the Home greeting: there are no accounts.
    - "Use Magana on WhatsApp" on the age check: WhatsApp isn't built.
    - E1's separate label fields: that would mean guessing what each line is.
    - L2's Call and Book training: there's no Champion programme yet.
  - **Behaves differently:**
    - "Hold to speak" became tap to speak, because a hold is awkward with TalkBack.
    - Reminders are a phone notification; they are not spoken on a locked phone.
    - L1 has 3 sample lessons instead of 5 tracks.
  - **Waiting on other work:**
    - Explain is a preview until N-ATLAS is hosted.
    - Jumping to headings and diagrams needs layout data from the backend.
- **Status:** the tests for each screen use `expectAccessible` (app) or axe (portal). A TalkBack check on a device for the new app screens is listed separately.

## 2026-10-24 · Accessibility: Independence Score history and sharing (L3)

- **What we tested and how:** `skills_score_test.dart`: `L3: the starting score is remembered, shown after a week` and `L3: up from where you started; share with my teacher` (with `expectAccessible`).
- **Result:**
  - The first score is remembered on the phone. "Up from 10 when you started, 2 weeks ago" is shown and spoken once at least a week has passed; before that, nothing is claimed.
  - "Share my score with my teacher" is the learner's choice. Nothing is sent until the class is connected to the teacher portal, and the screen says so.
- **Bug found by the test and fixed:** tapping the share row's text did nothing; only the small switch reacted. The whole 64 px row now toggles it.
- **What we changed:** this commit.
- **Status:** fixed.
  - L1 Skills has 3 sample lessons instead of the board's 5 tracks, as decided earlier.
  - L2 Champions stays a static sample profile, without the board's Call, Voice message and Book training buttons, because no Champion programme exists yet.

## 2026-10-24 · Safety, accessibility: Everyday papers built to the design (E0–E3, E6)

- **What we tested and how:** app tests in `everyday_more_test.dart`, 11 in all:
  - the read-any-paper word rules;
  - the spoken-answer word rules;
  - one test each for E0, letters, E1, E2, E3 and E6, plus the under-18 refusal.

  Backend test: `test_letter_mode_is_adults_only_and_gets_the_second_pass`.
- **Result:**
  - "Read any paper" always reads in the strict letter mode (second pass and every number rule). It then picks the paper type by fixed word rules: at least two signs and no tie, otherwise "letter". It never changes what is read.
  - "What does this mean?" on a medical report never interprets the result. It says only a health worker can, then offers Save question (the question is shown in Talk to a health worker) and Ask a nurse.
  - The statement summary shows the balance lines exactly as printed.
  - "Find a transaction" ignores commas: "6450" found "N6,450.00", and a word that isn't on the page is said back.
  - Spoken quick-check answers accept only fixed words. "maybe" is said back and the question is asked again.
- **Bug found by the tests and fixed:** the "Find a transaction" dialog disposed its text controller while the dialog was still closing. That threw and overflowed the layout by 99,674 px in the test. The dialog now owns its controller.
- **What we changed:** this commit.
- **Status:** fixed in tests; not yet checked with TalkBack on a device.
  - Not built, by choice: E1's separate label fields ("Directions", "Expiry date", "Prescribed for"). Labelling parts of a label means guessing what each line is. The Reader reads the lines exactly as printed instead.
  - The spoken-answer words in Hausa, Yorùbá and Igbo need native-speaker checks, and recognising them depends on the phone's recogniser.

## 2026-10-24 · Safety: in PaddleOCR mode, numbers were not re-read from crops (fixed, see above)

- **What we tested and how:** reading the code while preparing the production deploy: `reader.reread_numbers` and `PaddleStructureEngine`.
- **Result:** `reread_numbers` only re-read words with a box, and PaddleOCR's words had none (PP-OCR boxes whole lines). So with `MAGANA_OCR=paddle` the crop re-read silently did nothing. That is the check that caught the "6" read at 92%. Numbers fell back to the 0.90 rule, plus the whole-page second pass in health and money modes.
- **Status:** fixed in "the per-number re-read now runs for every OCR engine" above.

## 2026-10-24 · Safety: the Explain preview and the number guard

- **What we tested and how:**
  - Backend tests in `test_explain.py`:
    - `test_preview_gives_back_the_page_text_unchanged`
    - `test_an_explanation_with_a_number_not_on_the_page_is_never_given`
    - `test_guided_learners_may_use_explain_but_classroom_may_not`
    - `test_empty_or_too_long_source_is_refused`
    - `test_unknown_language_or_style_is_refused`
    - `test_only_the_preview_engine_exists_until_natlas_is_hosted`
  - App tests in `learner_test.dart`: `6 explain (preview): page text through the guard, unclear stays unclear` and `explain: when the guard fails, the page is read instead`.
- **Result:**
  - The new `/explain` endpoint runs every explanation through `guard_explanation`. A fake model that answered "Take 3 tablets" for a page saying "Take 2" got no explanation through; the page text was returned to read instead (`numbers_unconfirmed`).
  - The app hands Explain the page as it was read, with flagged numbers already said as "unclear number". On a label whose "500" was flagged, the text sent to `/explain` contained "Amoxicillin unclear number mg" and never "500".
  - We checked the test can fail: with the unmasked text sent, it failed.
  - Until N-ATLAS is hosted, the preview engine returns the page text unchanged, and the screen says it is a preview.
- **What we changed:** this commit.
- **Status:** fixed for the preview. N-ATLAS's real explanations, and their quality in Hausa, Yorùbá and Igbo, are untested.

## 2026-10-24 · Triage/Ibà, accessibility: "I can't tell" on every quick-check question

- **What we tested and how:**
  - Backend tests in `test_triage.py`:
    - `test_every_question_offers_cant_tell_and_sight_based_ones_are_reworded`
    - `test_fallback_questions_offer_cant_tell`
    - `test_cant_tell_is_sent_as_unanswered_never_as_no`
    - `test_cant_tell_on_a_danger_sign_is_at_least_urgent_and_asks_someone_to_check`
    - `test_cant_tell_on_a_danger_sign_beats_an_urgent_fever`
    - `test_cant_tell_elsewhere_is_never_left_at_routine`
    - `test_a_yes_is_still_an_emergency_whatever_else_is_unknown`
    - `test_cant_tell_without_iba`
    - `test_reworded_sight_based_questions_are_the_drafted_ones`
  - App tests in `health_worker_test.dart`: `Iba down: built-in questions, labelled honestly, buttons stay on screen`, `a danger sign you cannot tell: never a no, ask someone to check`, `"I can't tell" is offered for the number of fever days too`.
  - On the Emulator with TalkBack, using `tools/talkback/quick_check.py`: all 10 built-in questions, with "I can't tell" on question 5 (bleeding).
- **Result:**
  - Every question now offers "I can't tell", including the number of fever days.
  - Magana sends it to Ibà as unanswered (`null`), never as `false`. Ibà's `assess_self_report` currently counts unanswered as "no", so Magana sets its own floor:
    - "I can't tell" on a danger sign gives at least urgent, with "Please ask someone near you to check, or go to a clinic."
    - "I can't tell" on any other question never leaves the result at routine, because the rule that needed the answer couldn't be applied.
    - A "Yes" is still always an emergency.
  - On the Emulator the result screen read: "Please ask someone near you to check, or go to a clinic. A nurse should call you within 2 hours. Request a call back now. If you get worse, go to a clinic or call 112." The backend logged `priority=urgent`, with no answers.
  - The three sight-dependent questions were reworded as drafted:
    - bleeding: felt or tasted blood, or someone told you;
    - dark urine: someone near you has seen it;
    - pallor: someone told you, or weak, dizzy or out of breath on standing.

    The yellow-eyes wording from the previous entry stays. This replaces the previous entry's "I can't check" answer, which applied only to the four sight-based questions and was sent to Ibà as `false`.
- **What we changed:** this commit, plus the iba-natlas issue https://github.com/jemiridaniel/iba-natlas/issues/1, so that Ibà's `/v1` self-report mode makes the same change.
- **Status:** fixed in Magana, but the whole rule is a DRAFT pending Dr. Amos's sign-off. That covers the "never No" floor, raising unknown non-danger answers to urgent (our choice, since the user asked only about danger signs), the wording, and the Hausa, Yorùbá and Igbo drafts. The pallor question now also asks about symptoms (weak, dizzy, breathless), which widens the sign; Dr. Amos should confirm. Ibà itself still counts unanswered as "no" (iba-natlas issue). Not yet tried by a blind user.

## 2026-10-24 · Reading accuracy: words around the dose garbled on a photographed label

- **What we tested and how:** the photographed medicine label `medicine_label.png`, chosen from the gallery on the Emulator and read in health mode (Tesseract on the Mac backend).
- **Result:**
  - Line 1, "Paracetamol 500 mg tablets", was read correctly.
  - Line 2, "Do not take more than 8 in 24 hours", came back as "Mo notiake more inan [unclear number] in 24 hours".
  - The dose number was flagged, not guessed, but the words around it were garbled, so a user hears a sentence that doesn't make sense.
- **What we changed:** nothing yet.
- **Status:** open. Untested with PaddleOCR, the production engine, on this photo.

## 2026-10-24 · Triage/Ibà, accessibility: the quick check asks about things you need sight to check

- **What we tested and how:** the Ibà quick check on the Emulator, reviewed by Jemiri Daniel Taiwo from screenshots of the answered questions.
- **Result:** 4 of the 10 danger-sign questions need sight to answer:
  - bleeding "in vomit or stool";
  - "eyes or skin turned yellow";
  - "palms, lips or inner eyelids very pale";
  - "urine very dark, like cola or tea".

  A blind user can't check these alone, so a "No" may only mean "I can't tell", and a danger sign could be missed.
- **What we changed (this commit):**
  - Magana now words these four questions so they can be answered without sight: "Has anyone told you…", and for bleeding also signs you can feel, such as a nosebleed or blood you can taste. The wording exists in English, Hausa, Yorùbá and Igbo.
  - The four questions also offer "I can't check", with a note suggesting the user ask someone they trust.
  - "I can't check" is sent to Ibà as "no", so it is never an emergency on its own. If the result would be routine, Magana raises it to the faster call-back. The result says "You could not check N signs. Tell the nurse when they call."
  - A "Yes" is still always an emergency.
  - Ibà's own rules and question ids are unchanged.
- **Also found while testing:** on a 390×844 phone, the long bleeding question pushed "Yes" below the visible screen. The answer buttons are now pinned above the 112 banner.
- **Tests:**
  - Backend: `test_sight_based_questions_are_asked_without_needing_sight`, `test_cant_check_is_never_a_yes_and_ibà_sees_false`, `test_cant_check_never_lowers_a_higher_priority`, `test_cant_check_without_iba`.
  - App: `Iba down: built-in questions, labelled honestly, buttons stay on screen`, `a sign you need sight for: worded for a blind user, cannot check`.
- **Emulator check with TalkBack:** we went through all 10 built-in questions with "I can't check" on question 5. The answer buttons were visible on every question. The result was "urgent" (`triage source=fallback reason=not_configured priority=urgent`, with no answers logged) and showed the could-not-check note. An earlier automated run left the quick check at about question 6 without an error; the step-by-step rerun completed, and we didn't find the cause (possibly our tap automation).
- **Status:** fixed in Magana. The wording, the translations and the "can't check → faster call-back" rule are drafts pending Dr. Amos's sign-off, and the translations need native speakers. Ibà's own wording (iba-natlas) still assumes sight. Not yet tried by a blind user.

## 2026-10-24 · Accessibility: TalkBack speaking over the app skipped lines

- **What we tested and how:** on the Emulator with TalkBack on, we played the "Phone basics" lesson and made three TalkBack swipes, 2.5 s apart. We then read a medicine label (`medicine_label.png`, gallery) in the Reader.
- **Result before the fix:** 12 s after pressing Play the lesson was at step 5 of 6. Each TalkBack announcement cut the app's speech off, and the app treated that as "finished" and moved on. The Reader loop works the same way, so a cut-off dose line would have been skipped.
- **Result after the fix:**
  - The same swipe test left the lesson on step 1, paused.
  - Pressing Play still reads straight through: without swipes, the lesson was at step 3 after 25 s, which is normal speaking pace.
  - The medicine label was read to the end, with 4 utterances completed (intro, line 1, line 2, end note). TalkBack's own announcement when the screen opened no longer stops the reading.
- **What we changed:**
  - `Speaker.say` now reports whether an utterance finished (2307965).
  - A line that is cut off is said once more, and reading pauses on it if it is cut off again (420ff0e).
  - Guarded by the tests `TalkBack speaking over a line pauses there, never skips it`, `a line cut off once is said again, then reading goes on` and `TalkBack speaking over a step pauses the lesson there`.
- **Status:** fixed on the Emulator. Untested on a real phone and with real TalkBack users.

## 2026-10-24 · Accessibility (test method): uiautomator dumps disturb TalkBack testing

- **What we tested and how:** on the Emulator, we compared a single touch on a quiz option made right after a `uiautomator dump` with the same touch made 2.5 s after it.
- **Result:**
  - Right after a dump, the touch reached the app as a plain click and answered the question (seen 3 times).
  - 2.5 s later, the same touch only moved TalkBack focus.
  - Polling the screen with dumps also cut off app speech, which made lessons appear to skip steps.
- **What we changed:** the test helper waits 2.5 s between locating a control and touching it, and speech checks avoid polling. The helpers are committed in `tools/talkback/`.
- **Also measured later the same day:** a script that dumped the screen between TalkBack swipes, to look for a control below the fold, never reached it. It ran for more than 10 minutes until we stopped it, because each dump resets TalkBack focus. `scroll_to()` now focuses the lowest item in the scrolling area and swipes 3 times between dumps; with it, the quick-check walk-through reached the button.
- **Status:** limitation of our test method. Results from dump-heavy runs before this date may include such artefacts.

## 2026-10-24 · Accessibility: answered quiz options turned grey

- **What we tested and how:** Voice quiz on the Emulator with TalkBack, screenshot after answering.
- **Result:** answered options were disabled, so their text turned grey (below our 7:1 contrast rule) and TalkBack read them as disabled.
- **What we changed:** options stay enabled and full contrast, and touching one again repeats the verdict (b71176f). Test: `wrong answer: says the right one and marks it`.
- **Status:** fixed.

## 2026-10-24 · Accessibility: a medicine reminder could ring up to an hour late

- **What we tested and how:** we saved a reminder on the Emulator and read the scheduled alarm with `adb shell dumpsys alarm`.
- **Result:**
  - Without the "Alarms & reminders" permission, Android 14 and later scheduled it as inexact, with a window of +1h0m.
  - After turning the switch on through the app's prompt (with TalkBack), the alarm was rescheduled with window=0 (exact).
- **What we changed:** the first save explains the permission and opens the switch. If the user refuses, the reminders list warns that reminders may ring up to an hour late (cb43981). Test: `not on time yet: explained once, then the phone setting`.
- **Status:** fixed, as long as the user grants the permission. Untested: a reminder actually firing and ringing on the device. We only checked the schedule.

## 2026-10-24 · Safety: library titles and unreliable numbers

- **What we tested and how:** unit test `titles never show an unreliable number or cut one in half`. The page was a label line whose "500" the backend flagged `low_confidence_number`.
- **Result:** the title reads "Amoxicillin [unclear number] mg capsules …". "500" never appears, and the title is shortened only between whole words.
- **What we changed:** titles are built when shown, from the saved reading, with flagged numbers masked (420ff0e). We found this risk while designing the library, before any user saw it.
- **Status:** fixed (design safeguard).

## 2026-10-24 · Languages: the voice quiz has not been tried with real speech

- **What we tested and how:** the Voice quiz on the Emulator, which has no microphone input. The marking rules are covered by unit tests in `app/test/quiz_test.dart`.
- **Result:** the microphone permission, listening state and "I did not hear an answer" prompt all work. No spoken answer has been recognised, because none was spoken.
- **What we changed:** nothing.
- **Status:** untested. Speech recognition with Nigerian English accents, and in noisy classrooms, is unmeasured.

## 2026-10-24 · Triage/Ibà: "Ibà not configured" and the 10-minute alert

- **What we tested and how:** `test_iba_monitor.py` and `test_triage.py::test_not_configured_uses_the_fallback_questions`, on the Mac.
- **Result:**
  - With no `IBA_API_URL`, Magana uses its built-in questions and rules. It logs `triage source=fallback reason=not_configured` and doesn't count this as an outage.
  - When Ibà is unreachable there is no alert at 9 minutes and exactly one at 10 minutes (CRITICAL log line, plus an optional webhook). Recovery is announced and resets the clock, and a short blip also resets it.
  - Log lines never contain the user's answers.
- **What we changed:** f871953.
- **Status:** fixed (tested with simulated time). No real 10-minute outage has been observed.

## 2026-10-24 · Triage/Ibà: fallback timings and the danger-sign backstop

- **What we tested and how:** Magana against the real iba-natlas `/v1` server on the Mac, with Ibà frozen and then stopped, plus the `test_triage.py` tests.
- **Result:**
  - Ibà frozen: Magana answered from its fallback in 3.01 s.
  - Ibà stopped: Magana answered in 0.02 s.
  - A danger sign is always an emergency, even if Ibà answers otherwise (`test_a_danger_sign_is_an_emergency_even_if_iba_says_otherwise`). The danger-sign ids are checked against iba-natlas (`test_danger_signs_match_iba`).
- **What we changed:** 497196f.
- **Status:** fixed.

## 2026-10-24 · Reading accuracy: lines whose end can't be read

- **What we tested and how:** the real damaged photo `fixtures/misreads/line_end_damaged.jpg` of "Do not take more than 8 in 24 hours", read on the Mac. Only "Lo nol lake mo" was read, at line confidence 0.44. Tests are in `test_line_ends.py`.
- **Result:**
  - The line is now flagged `end_unclear`, and the app says "I can't read the end of line N. Please check it or retake the photo."
  - Not flagged: the clean label at 40 px and 28 px, and a two-column page.
- **What we changed:** 7e3f90e.
- **Status:** limitation. Magana can say the end is missing, but it can't recover the text; the user has to retake the photo or ask someone.

## 2026-10-24 · Reading accuracy: N12,000.00 at 0.88 and the two-readings rule

- **What we tested and how:** a rendered bank statement in 28 px print, read on the Mac. Tests: `test_n12000_two_agreeing_readings_are_accepted`, `test_n12000_in_small_print_is_not_flagged_end_to_end`, `test_two_reading_thresholds`.
- **Result:**
  - "N12,000.00" was read correctly at 0.88 on the page, below the 0.90 rule, so it was a false alarm.
  - Its crop re-read gave the same digits at 0.90.
- **What we changed:** a number is now accepted when the two independent readings agree and both are at least 0.80. Disagreeing readings are always flagged (5627ee1).
- **Status:** fixed. Both thresholds are pending clinical sign-off.

## 2026-10-24 · Reading accuracy: re-reading every number from its own crop

- **What we tested and how:** every number on the test pages (labels, a lab report table, statements), re-read from a crop of the word and its neighbouring words, on the Mac.
- **Result:**
  - 52 numbers re-read, 4 disagreed, and all 4 were real misreads: the faint "8" read as "6", and garbled ×10⁹/L units.
  - 0 false alarms on clean labels or statements.
  - The "6" read at 92% on `dose_faint.png` passes the 0.90 rule on its own; only re-reading catches it, now in schoolwork mode too.
  - While tuning: crops of single words read slivers of letters as "1", and enlarged crops made Tesseract read "500" as "900".
- **What we changed:** d2835e9. Tests: `test_numbers_are_reread_in_every_mode`, `test_misread_dose_photos_are_flagged_in_school_mode_without_a_second_pass`.
- **Status:** fixed for these pages. Untested on a large set of real photos.

## 2026-10-24 · Portal: 10 bugs found in the click-through

- **What we tested and how:** Uploads and Attendance in Chrome at 1280×900 and 390×844 with Playwright and axe-core (WCAG A/AA/AAA).
- **Result:** 10 bugs:
  1. Pages wider than a phone screen, by 216–360 px.
  2. Hidden text widening the page by 16 px on phones.
  3. Download links going to a 404.
  4. Every class showing SS2 Science's register ("Seats used 18 of 30").
  5. Keyboard focus left behind after the P/L/A/E keys.
  6. Scrollable tables unreachable by keyboard (an axe error).
  7. The desktop register squeezed and wrapping.
  8. The phone register about 7,800 px tall; rows went from about 430 px to 160 px after the fix.
  9. The "Session" label pointing at a paragraph.
  10. "Register saved." showing in print.
- **What we changed:** 47a76f7. Lint, build and axe are clean at both sizes.
- **Status:** fixed.
- **Left open:** long session names are cut off in the picker on phones, and uploads stay "Processing" until the backend endpoints exist.

## 2026-10-24 · Accessibility: no tap actions for screen readers

- **What we tested and how:** a TalkBack check on the Emulator and a semantics test over every screen.
- **Result:** no button or switch in the app had a tap action for screen readers. TalkBack reached them only by simulating a touch, and Switch Access, Voice Access and keyboards couldn't use them at all.
- **What we changed:** every control now has its tap action (7a7e3ff).
  - Guarded by `every button and switch can be activated by screen readers` (`app/test/app_test.dart`) and by the `expectAccessible` helper (`app/test/a11y.dart`), which every new screen's tests call.
  - We proved the test can fail: we removed the tap action from "Read from here" and the test caught it.
- **Status:** fixed.

## 2026-10-24 · Languages: font gaps for Hausa, Yorùbá and Igbo letters

- **What we tested and how:** the app in Hausa and Yorùbá on the Emulator.
- **Result:** Atkinson Hyperlegible has no Hausa hooked letters (ɓ ɗ ƙ), no dotted Yorùbá and Igbo vowels (ẹ ọ ṣ ị ụ) and no naira sign. Phones drew those letters in their system font, so the text mixed two fonts.
- **What we changed:** bundled a Latin subset of Noto Sans, about 150 KB each for Regular and Bold (OFL), and used it as the fallback font everywhere (5882f0d). Hooked letters, under-dots and stacked tone marks then rendered cleanly.
- **Status:** fixed. Native speakers haven't checked it yet.

## 2026-10-24 · Reading accuracy: faint dose lines

- **What we tested and how:** a rendered label whose dose line "Do not take more than 8 in 24 hours" is grey on paper of grey 250 (`test_faint.py`), on the Mac.
- **Result:**
  - Plain OCR dropped the faint line entirely.
  - With contrast-boost and retry, it is recovered at grey 150 (blur 1.0), grey 200 (blur 0.6) and grey 235 (blur 0.5).
  - At blur 4.0 the line still can't be read, and it is now reported as a faint region instead of silently missing.
  - Shaded paper and a dark table edge are not mistaken for ink.
- **What we changed:** 409fa5a.
- **Status:** fixed for the rendered cases. A real photographed label is still open: see "Words around the dose garbled on a photographed label".

## 2026-10-24 · Safety: "8 in 24 hours" misread as "6" and as "@"

- **What we tested and how:** real photos of a label with "Do not take more than 8 in 24 hours", on the Mac (fixtures in `backend/tests/fixtures/misreads/`):
  - an Emulator photo (JPEG quality 88);
  - the original faint page `dose_faint.png`;
  - broken-print photos at JPEG quality 85 and 88.
- **Result:**
  - The "8" was read as "6" at 64% word confidence, while the whole line averaged 0.766, so the old line-average rule let it through.
  - The "8" was read as "@" (0.26) and as "&".
  - On the faint page the "8" was read as "6" at 92%.
- **How each is now caught (3e6c05c):**
  - "6" at 64%: every number is scored on its own against 0.90 (`low_confidence_number`), in every mode. Test: `test_real_misread_6_at_64_percent_is_flagged_even_though_the_line_looks_fine`.
  - "@" and "&": a non-digit where a number belongs is unreadable and never repaired (`unreadable_number`). Test: `test_real_misread_at_sign_is_flagged`.
  - "6" at 92%: caught only when the number is read a second time. That started as a whole-page second pass in health and money modes, and is now a crop re-read in every mode (see the re-reading entry). Tests: `test_real_misread_6_at_92_percent_is_caught_by_the_second_pass`, `test_misread_dose_photos_never_pass_silently_in_health_mode`.
- **Status:** fixed for these photos. The 0.90 threshold is pending clinical sign-off.

## 2026-10-23 · Reading accuracy: the first Tesseract test

- **What we tested and how:** `test_core.py::test_read_endpoint_reads_text`, a rendered page "Food tests / Starch Iodine solution Blue-black", on the Mac with Tesseract 5.5.3.
- **Result:** Tesseract returned "Food tests Sach ledine solution Blue-black": "Starch" became "Sach" and "Iodine" became "ledine". A capital I read as a lower-case l is a common Tesseract error, and here it would have changed a word a learner needs.
- **What we changed:** the test page renderer now uses a real TrueType font on macOS, so the test is stable (1286433). Tesseract stays a development engine; production OCR is PaddleOCR (77d101c). The test only checks for "odine", so an I/l confusion is tolerated there, not fixed.
- **Status:** limitation of Tesseract. Confidence warnings exist for this kind of error.

---

## User testing sessions

Tester IDs only, never names.

| Date | Tester ID | Blind / low vision | Tasks tried | Completed without sighted help (yes/no) | Time | Errors | What they said | What we changed |
|---|---|---|---|---|---|---|---|---|

## Clinical and language sign-offs

| What was approved | By whom | When |
|---|---|---|
| The 15 medicine-label phrase templates (`content/templates/medicine_label.json`): Hausa 15, Yorùbá 15, Igbo 11, with the reviewers' fixes | Clinical lead, after native-speaker review in each language (names kept privately until they agree to be credited) | 25/10/2026 |

### Waiting for sign-off

**Igbo reviewer, then the clinical lead:** 4 medicine-label templates still read in English (status `native_reviewed`):

| # | Template | English (first form) | Next step |
|---|---|---|---|
| 7 | `swallow_whole_with_water` | Swallow whole with water | tone marks on "Nwere mmiri loo ya dum." |
| 9 | `shake_well` | Shake well before use | the meaning must be "before use", not "before you drink it"; tone marks |
| 12 | `store_cool_dry` | Store in a cool dry place | tone marks |
| 13 | `expiry_date` | Expiry date: {a} | tone marks on "Ubochi mmebi: {a}" |

**Dr. Oluba Amos (clinical), and native speakers:** numbers in WhatsApp voice notes. Until the number-word lists (`content/number_words/`) are reviewed by native speakers and Dr. Amos signs off, Hausa, Yorùbá and Igbo voice notes say every number in **English words, with the English voice** ("five hundred milligrams"), never as translated number words. A number that can't be said reliably is left out of the voice note ("a number, see the message"); the note ends "Some numbers are only in the text message", and the text message is the reference (`wa_flow.number_segments`).

**Native speakers (Hausa, Yorùbá, Igbo):** the number and unit word lists in `content/number_words/`, including which ambiguous words (Yorùbá `kan`, Igbo `otu`, Hausa `ɗaya`, `wata`) can safely be checked.

