# Fonts

| File | Font | Licence |
| --- | --- | --- |
| `atkinson-hyperlegible-*.woff2` | Atkinson Hyperlegible, © Braille Institute of America | SIL OFL 1.1, `OFL.txt` |
| `noto-sans-*.woff2` | Noto Sans, © The Noto Project Authors (subset) | SIL OFL 1.1, `OFL-NotoSans.txt` |

Atkinson Hyperlegible is the site font. Noto Sans is used for every element marked `lang="ha"`, `"yo"` or `"ig"` (`app/globals.css`), because Atkinson has no dot-below letters (ẹ ọ ṣ ị ụ) or hooked letters (ɓ ɗ ƙ ƴ): a letter from one font with a tone mark from another leaves the mark beside the letter.

The Noto files are subsets of the app's `app/assets/fonts/NotoSans-Regular.ttf` and `-Bold.ttf`, made with fontTools, keeping all layout features (`mark`, `mkmk` stack the tone marks):

    pyftsubset NotoSans-Regular.ttf --unicodes="U+0020-007E,U+00A0-024F,U+0253,U+0257,U+0299,U+02BC,U+0300-036F,U+1E00-1EFF,U+2010-2027,U+20A6,U+25CC" --layout-features='*' --flavor=woff2 --output-file=noto-sans-regular.woff2
