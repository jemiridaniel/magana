// Hausa, Yorùbá and Igbo text is drawn in Noto Sans, so each letter and its tone marks come
// from one font; English stays Atkinson Hyperlegible (theme.dart, fontFor; docs/FINDINGS.md,
// 9 Dec 2026).
import 'package:app/api.dart';
import 'package:app/screens/reader.dart';
import 'package:app/theme.dart';
import 'package:app/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

/// Every letter Atkinson lacks, with stacked tone marks.
const sample = 'ẹ́ ọ̀ ṣ ị ụ ƙ ɗ ɓ ƴ';

TextStyle? _styleOf(WidgetTester tester, Finder f) =>
    tester.renderObject<RenderParagraph>(f).text.style;

Future<void> _push(WidgetTester tester, Widget page) async {
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .push(MaterialPageRoute<void>(builder: (_) => page));
  await tester.pumpAndSettle();
}

void main() {
  test('ha/yo/ig, and any text with their letters, are Noto Sans; English is Atkinson', () {
    for (final lang in ['ha', 'yo', 'ig']) {
      expect(fontFor(lang).fontFamily, noto, reason: lang);
      expect(
        maganaTheme(lang).textTheme.bodyMedium?.fontFamily,
        noto,
        reason: lang,
      );
    }
    expect(fontFor('en').fontFamily, atkinson);
    expect(maganaTheme('en').textTheme.bodyMedium?.fontFamily, atkinson);
    // A Yorùbá name on an English page: the whole line is Noto, never two fonts in a word.
    expect(fontFor('en', 'Mr Ọlá ate').fontFamily, noto);
    expect(fontFor('en', 'Ade paid ₦500').fontFamily, atkinson);
    for (final ch in sample.split(' ')) {
      expect(needsNoto(ch), isTrue, reason: ch);
    }
  });

  for (final lang in ['ha', 'yo', 'ig', 'en']) {
    testWidgets(
      '$lang app: text and buttons use ${lang == 'en' ? 'Atkinson' : 'Noto Sans'}',
      (tester) async {
        await pumpApp(tester, FakeSpeaker(), language: lang);
        await _push(
          tester,
          Scaffold(
            body: Column(
              children: [
                const Text(sample, key: Key('text')),
                PrimaryButton(label: 'button $sample', onTap: () {}),
              ],
            ),
          ),
        );
        final want = lang == 'en' ? atkinson : noto;
        expect(
          _styleOf(tester, find.byKey(const Key('text')))?.fontFamily,
          want,
        );
        final button = find.descendant(
          of: find.byType(FilledButton),
          matching: find.text('button $sample'),
        );
        expect(_styleOf(tester, button)?.fontFamily, want);
        // Theme-level fonts too (Material's own text: dialogs, fields, snack bars).
        final theme = Theme.of(tester.element(find.byKey(const Key('text'))));
        expect(theme.textTheme.titleLarge?.fontFamily, want);
      },
    );
  }

  testWidgets(
    'a Yorùbá page in the English app: its lines are Noto Sans, Magana\'s words Atkinson',
    (tester) async {
      await pumpApp(tester, FakeSpeaker());
      await _push(
        tester,
        ReaderScreen(
          result: ReadResult.fromJson({
            ...readJson,
            'page_language': 'yo',
            'lines': [
              {'text': 'Ilé-iṣẹ́ wa $sample', 'confidence': 0.97, 'top': 40},
            ],
            'warnings': <Map<String, dynamic>>[],
          }),
        ),
      );
      final line = find.text('Ilé-iṣẹ́ wa $sample', findRichText: true);
      expect(line, findsOneWidget);
      expect(_styleOf(tester, line)?.fontFamily, noto);
      expect(_styleOf(tester, find.text('Play').first)?.fontFamily, atkinson);
    },
  );

  testWidgets('"ẹ́" is no wider than "ẹ": the tone mark sits on its letter', (
    tester,
  ) async {
    await tester.runAsync(() async {
      for (final (family, file) in [
        (noto, 'assets/fonts/NotoSans-Regular.ttf'),
        (atkinson, 'assets/fonts/AtkinsonHyperlegible-Regular.ttf'),
      ]) {
        await (FontLoader(family)..addFont(rootBundle.load(file))).load();
      }
    });
    double width(String text, String lang) {
      final p = TextPainter(
        text: TextSpan(text: text, style: fontFor(lang).copyWith(fontSize: 40)),
        textDirection: TextDirection.ltr,
      )..layout();
      return p.width;
    }

    for (final lang in ['ha', 'yo', 'ig']) {
      // The real font is drawing: the test font (Ahem) makes every letter 40 wide.
      expect(width('ẹ', lang), isNot(40), reason: 'Noto Sans not loaded');
      expect(width('ẹ́', lang), width('ẹ', lang), reason: '$lang ẹ́');
      expect(width('ọ̀', lang), width('ọ', lang), reason: '$lang ọ̀');
      expect(width('Ọ́', lang), width('Ọ', lang), reason: '$lang Ọ́');
    }
  });
}
