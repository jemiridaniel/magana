import 'package:flutter/material.dart';

/// Magana look: Atkinson Hyperlegible, high contrast, big targets.
abstract final class MaganaColors {
  static const green = Color(0xFF0A6B4B);
  static const amber = Color(0xFFFFC94A);
  static const ink = Color(0xFF14171A);
  static const ground = Color(0xFFFBFAF6);
  static const muted = Color(0xFF3D434A); // 9.6:1 on ground
  static const chip = Color(0xFFEDEAE1);
  static const camera = Color(0xFF0E1113);
  static const warnFill = Color(0xFFFFF1D6);
  static const warnBorder = Color(0xFF8A4B00);
  static const warnInk = Color(0xFF4A2800);
}

/// The app font: Atkinson Hyperlegible.
const atkinson = 'AtkinsonHyperlegible';

/// The bundled Noto Sans subset (assets/fonts/README.md).
const noto = 'NotoSans';

/// Atkinson has no Hausa hooked letters (ɓ ɗ ƙ ƴ), no dotted Yorùbá/Igbo letters
/// (ẹ ọ ṣ ị ụ) and no combining dot below, but it does have the combining tone marks. Used as a
/// fallback, Noto drew "ẹ" and Atkinson the acute of "ẹ́", and the mark sat beside the letter
/// (docs/FINDINGS.md, 9 Dec 2026). So text in these languages is all Noto Sans: each letter and
/// its marks come from one font. English stays Atkinson.
const notoLanguages = {'ha', 'yo', 'ig'};

/// A letter Atkinson lacks or a combining mark: Latin Extended-B, IPA, spacing modifiers,
/// combining marks (U+0180-036F) and Latin Extended Additional (U+1E00-1EFF). ₦ (Atkinson
/// lacks it too) has no marks to misplace, so it alone doesn't switch the font.
bool needsNoto(String text) => text.runes.any(
  (r) => (r >= 0x0180 && r <= 0x036F) || (r >= 0x1E00 && r <= 0x1EFF),
);

const _notoFont = TextStyle(fontFamily: noto, fontFamilyFallback: [atkinson]);
const _atkinsonFont = TextStyle(
  fontFamily: atkinson,
  fontFamilyFallback: [noto],
);

/// The font for text in [lang] (a language code): Noto Sans for Hausa, Yorùbá and Igbo, or
/// for any [text] with a letter or mark only Noto has; Atkinson Hyperlegible otherwise.
TextStyle fontFor(String? lang, [String text = '']) =>
    notoLanguages.contains(lang) || needsNoto(text) ? _notoFont : _atkinsonFont;

/// The font for Magana's own words (the app language).
TextStyle uiFont(BuildContext context) =>
    fontFor(Localizations.localeOf(context).languageCode);

/// [style] in the font for [lang] / [text] (page lines, answers, captions).
TextStyle inFont(TextStyle style, String? lang, [String text = '']) {
  final f = fontFor(lang, text);
  return style.copyWith(
    fontFamily: f.fontFamily,
    fontFamilyFallback: f.fontFamilyFallback,
  );
}

/// Every control is at least this tall and wide (CLAUDE.md: touch targets >= 64 px).
const double minTarget = 64;

/// The theme for the app language [lang]: its font is [fontFor] that language.
ThemeData maganaTheme([String? lang]) {
  final font = fontFor(lang);
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: font.fontFamily,
    fontFamilyFallback: font.fontFamilyFallback,
    scaffoldBackgroundColor: MaganaColors.ground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: MaganaColors.green,
      primary: MaganaColors.green,
      secondary: MaganaColors.amber,
      surface: MaganaColors.ground,
      onSurface: MaganaColors.ink,
    ),
    materialTapTargetSize: MaterialTapTargetSize.padded,
    // Desktop browsers default to compact density, which shrinks buttons by 8 px.
    visualDensity: VisualDensity.standard,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: MaganaColors.ink,
      displayColor: MaganaColors.ink,
    ),
    // A thick, visible focus ring for keyboard and switch-access users.
    focusColor: MaganaColors.amber.withValues(alpha: 0.6),
  );
}

/// Outlined white tile/button used across screens.
ButtonStyle outlinedTile(
  BuildContext context, {
  double radius = 18,
  Color fg = MaganaColors.ink,
  Color bg = Colors.white,
  Color border = MaganaColors.ink,
}) {
  return OutlinedButton.styleFrom(
    minimumSize: const Size(minTarget, minTarget),
    backgroundColor: bg,
    foregroundColor: fg,
    side: BorderSide(color: border, width: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
    textStyle: uiFont(
      context,
    ).copyWith(fontSize: 18, fontWeight: FontWeight.w700),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  );
}
