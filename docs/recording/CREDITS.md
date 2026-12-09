# Recorded prompts: credits and licence

English prompts voiced by Dr. Oluba Amos, used with permission (consent dated 9 Nov 2026, on file).

## Licence for the recordings

The recordings are **not** under an open licence, and **not** under the code's Apache License 2.0.

All rights reserved by the speaker; licensed to Magana for use in the app, website and demonstration videos. Not for reuse, and not for voice cloning or training.

This covers every audio clip in `app/assets/voice/` (`*.m4a`) and any copy of them, in any build of the app or on the website. `phrases.json` and `clips.json` in that folder are code and data made by the team, and stay under the Apache License 2.0.

## What is in the app

- **English, 45 prompts** (app version 0.1.0+15, 9 Dec 2026), listed in `app/assets/voice/clips.json`.
  - Recorded by Dr. Amos on 6 Nov 2026. noteMedicine, touchIntroBody and stillReadingPleaseWait were re-recorded on 19 Nov 2026.
  - Converted with `scripts/import_clips.py`: trimmed, two-pass loudness to −16 LUFS, peaks limited. Every clip is at or below −1 dBTP (true peak).
- **Not used:**
  - doseTaken: the phone's voice says it until someone has listened and confirmed the recording is clear.
  - stillReading: that phrase is no longer said.
- **Hausa, Yorùbá and Igbo:** none recorded yet. The phone's voice says every prompt that has no clip.

The original recordings are kept outside the repository and are never committed.
