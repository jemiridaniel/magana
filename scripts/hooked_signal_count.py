#!/usr/bin/env python3
"""Hausa review pack: of the hooked letters in the source, how many does each reading leave as a
sign restoration can act on (docs/FINDINGS.md, 9 Dec 2026)? A sign is đ/Đ for ɗ/Ɗ, or a capital
K mid-sentence for ƙ/Ƙ (letters._hooked_k's rule: not the line's first word, not after . ! ?).
Each source word is aligned with the reading word by word (hooks and case folded), then letter by
letter where the two words are the same length.

The pack stays outside the repo. Run with python3 -I:
  python3 -I scripts/hooked_signal_count.py PAGES_JSON WORK_DIR [OUT_JSON]
  PAGES_JSON  for-brydl/pages_2nov.json: {page: {"source": text, ...}}
  WORK_DIR    the pack's work/ folder: server/<page>.json and offline/<page>.json, the readings
              as returned (lines, words), before any restore
  OUT_JSON    optional: every counted letter, with its source and read word (page text: keep it
              out of the repo)
2 Nov 2026 readings: server 29 of 351 (8.3%), phone 14 of 351 (4.0%)."""
import difflib
import json
import re
import sys
import unicodedata
from pathlib import Path

HOOKS = "ƙƘɗƊɓƁƴƳ"
FOLD = str.maketrans("ƙƘɗƊɓƁƴƳđĐ", "kKdDbByYdD")
WORD = re.compile(r"[^\W\d_]+(?:['’][^\W\d_]+)*")
END = re.compile(r"[.!?][\"'”’)\]]*$")
LETTER = re.compile(r"[^\W\d_]")

def nfc(s): return unicodedata.normalize("NFC", s)
def key(t):
    m = WORD.search(t.translate(FOLD))
    return m.group().lower() if m else t.lower()

pages = json.load(open(sys.argv[1], encoding="utf-8"))
work = Path(sys.argv[2])
out = {}
for reader in ("server", "offline"):
    total = signal = 0
    kinds = {"K": 0, "đ": 0, "hook kept": 0}
    by_letter = {}
    rows = []
    for name, p in sorted(pages.items()):
        src = nfc(p["source"]).split()
        total_page = sum(ch in HOOKS for t in src for ch in t)
        total += total_page
        r = json.load(open(work / reader / f"{name}.json", encoding="utf-8"))
        toks = []  # (text, mid_sentence)
        for line in r["lines"]:
            ws = [nfc(w["text"]) for w in line.get("words") or []] or nfc(line["text"]).split()
            prev = None
            for t in ws:
                mid = prev is not None and not END.search(prev)
                toks.append((t, mid))
                if LETTER.search(t): prev = t
        sm = difflib.SequenceMatcher(None, [key(t) for t in src], [key(t) for t, _ in toks], autojunk=False)
        for tag, a0, a1, b0, b1 in sm.get_opcodes():
            if tag == "equal" or (tag == "replace" and a1 - a0 == b1 - b0):
                pairs = zip(range(a0, a1), range(b0, b1))
            else:
                continue
            for i, j in pairs:
                s, (t, mid) = src[i], toks[j]
                ms, mt = WORD.search(s), WORD.search(t)
                if not ms or not mt: continue
                sw, tw = ms.group(), mt.group()
                if len(sw) != len(tw): continue
                for c, (a, b) in enumerate(zip(sw, tw)):
                    if a not in HOOKS: continue
                    kind = None
                    if b in HOOKS: kind = "hook kept"
                    elif a in "ɗƊ" and b in "đĐ": kind = "đ"
                    elif a in "ƙƘ" and b == "K" and c == 0 and mid: kind = "K"
                    by_letter.setdefault(a.lower(), [0, 0])[0] += 1
                    if kind:
                        signal += 1; kinds[kind] += 1
                        by_letter[a.lower()][1] += 1
                        rows.append((name, s, t, kind))
    out[reader] = {"source_hooks": total, "signal": signal, "kinds": kinds, "aligned_by_letter": by_letter, "rows": rows}
    print(f"{reader}: {signal} of {total} ({100 * signal / total:.1f}%)  {kinds}  aligned per letter: {by_letter}")
if len(sys.argv) > 3:
    json.dump(out, open(sys.argv[3], "w", encoding="utf-8"), ensure_ascii=False, indent=1)
