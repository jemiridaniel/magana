# Fonts

| File | Font | Licence |
| --- | --- | --- |
| `AtkinsonHyperlegible-*.ttf` | Atkinson Hyperlegible 1.006, © Braille Institute of America | SIL OFL 1.1, `OFL-AtkinsonHyperlegible.txt` |
| `NotoSans-*.ttf` | Noto Sans, © The Noto Project Authors (subset) | SIL OFL 1.1, `OFL-NotoSans.txt` |

Atkinson Hyperlegible is the app font for English. Hausa, Yorùbá and Igbo text is all Noto Sans (`lib/theme.dart`, `fontFor`): the app in those languages, and page lines, answers and captions in them or with a letter Atkinson lacks (Hausa ɓ ɗ ƙ ƴ, Yorùbá and Igbo ẹ ọ ṣ ị ụ, combining marks). Each letter and its tone marks then come from one font. In English text, Noto Sans is still the fallback for a lone letter Atkinson lacks, such as ₦.

The Noto files are static Regular (400) and Bold (700) instances of the variable font `NotoSans[wdth,wght].ttf` from github.com/google/fonts (ofl/notosans), subset with fontTools to Latin, Latin-1, Latin Extended-A/B, IPA, spacing modifiers, combining diacritics, Latin Extended Additional, general punctuation and currency symbols (U+0020-007E, U+00A0-02FF, U+0300-036F, U+1E00-1EFF, U+2000-206F, U+20A0-20CF, U+2122, U+2190-2193, U+2212).
