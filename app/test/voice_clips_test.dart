// The app's recorded prompts (assets/voice): every phrase has a clip, or the phone's voice says
// it. A clip that is missing or fails is said by the phone too, never a silence.
// docs/recording/CREDITS.md lists what is recorded.
import 'dart:convert';
import 'dart:io';

import 'package:app/clips.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

final _phrasesJson = _json('assets/voice/phrases.json');
final _clipsJson = _json('assets/voice/clips.json');

Map<String, Map<String, String>> _byLang(Map<String, dynamic> json) => {
  for (final MapEntry(:key, :value) in json.entries)
    if (value is Map && !key.startsWith('_'))
      key: {for (final e in value.entries) '${e.key}': '${e.value}'},
};

final phrases = _byLang(_phrasesJson); // lang → text → ID
final clips = _byLang(_clipsJson); // lang → ID → file
final patterns = <String, List<ClipPattern>>{
  for (final MapEntry(:key, :value)
      in ((_phrasesJson['_patterns'] as Map?) ?? {}).entries)
    '$key': [for (final p in value as List) ?ClipPattern.fromJson(p)],
};

String _words(String s) => ClipLibrary.normalise(s)
    .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
    .trim();

void main() {
  test('every clip in clips.json is a known phrase and its file is in the app', () {
    expect(clips['en'], isNotEmpty);
    for (final MapEntry(key: lang, value: byId) in clips.entries) {
      final known = {
        ...?phrases[lang]?.values,
        for (final p in patterns[lang] ?? const <ClipPattern>[])
          for (final piece in p.pieces)
            if (piece.id != null) piece.id!,
      };
      for (final MapEntry(key: id, value: file) in byId.entries) {
        expect(known, contains(id), reason: '$lang $id is not a phrase');
        expect(file, '$lang-$id.m4a');
        final f = File('assets/voice/$file');
        expect(f.existsSync(), isTrue, reason: '$file is missing');
        expect(f.lengthSync(), greaterThan(1000), reason: '$file is empty');
      }
    }
  }, tags: 'safety');

  test('no clip file is in the app without a clips.json entry', () {
    final listed = {for (final byId in clips.values) ...byId.values};
    final files = Directory('assets/voice')
        .listSync()
        .map((e) => e.uri.pathSegments.last)
        .where((n) => n.endsWith('.m4a'))
        .toSet();
    expect(files, listed);
  });

  test('doseTaken is said by the phone until the recording is confirmed clear', () {
    expect(clips['en']!.containsKey('doseTaken'), isFalse);
    expect(File('assets/voice/en-doseTaken.m4a').existsSync(), isFalse);
  }, tags: 'safety');

  test('the recordings are not covered by the code licence', () {
    expect(File('assets/voice/LICENSE.txt').readAsStringSync(),
        contains('NOT covered by the repository\'s Apache License 2.0'));
    expect(File('../NOTICE').readAsStringSync(), contains('NOT covered by the Apache'));
  });

  group('every phrase has a clip or falls back to the phone voice', () {
    for (final lang in phrases.keys) {
      test(lang, () async {
        final library = ClipLibrary.of(phrases, clips, patterns);
        var recorded = 0;
        for (final MapEntry(key: text, value: id) in phrases[lang]!.entries) {
          final file = clips[lang]?[id];
          final plan = await library.plan(lang, text);
          if (file != null) {
            recorded++;
            expect(plan?.map((p) => p.clip), [file], reason: '$lang $id');
            continue;
          }
          // No clip of its own: the phone says it all (no plan), or its sentences are each
          // a clip that exists or the phone's voice, with no words left out.
          if (plan == null) continue;
          for (final p in plan) {
            if (p.clip != null) {
              expect(File('assets/voice/${p.clip}').existsSync(), isTrue,
                  reason: '$lang $id: ${p.clip}');
            }
          }
          expect(_words(plan.map((p) => p.text).join(' ')), _words(text),
              reason: '$lang $id: words left out');
        }
        expect(recorded, clips[lang]?.keys.where(phrases[lang]!.containsValue).length ?? 0);
      }, tags: 'safety');
    }
  });

  group('English, as Magana says it', () {
    final en = phrases['en']!;

    test('a phrase with a clip plays it; one without is said by the phone', () async {
      for (final MapEntry(key: text, value: id) in en.entries) {
        final s = FakeSpeaker()
          ..clips = ClipLibrary.of(phrases, clips, patterns);
        await s.say(text);
        final file = clips['en']![id];
        if (file != null) {
          expect(s.clipsPlayed.played, [file], reason: id);
          expect(s.said, isEmpty, reason: id);
        } else {
          expect(s.heard, isNotEmpty, reason: '$id: silence');
          expect(_words([...s.said, for (final f in s.clipsPlayed.played) _textOf(f)].join(' ')),
              isNotEmpty, reason: id);
        }
      }
    }, tags: 'safety');

    test('every clip missing: every phrase is said by the phone, word for word', () async {
      for (final MapEntry(key: text, value: id) in en.entries) {
        final s = FakeSpeaker()
          ..clips = ClipLibrary.of(phrases, clips, patterns);
        s.clipsPlayed.missing.addAll(clips['en']!.values);
        await s.say(text);
        expect(s.clipsPlayed.played, isEmpty, reason: id);
        expect(_words(s.said.join(' ')), _words(text), reason: '$id: not said in full');
      }
    }, tags: 'safety');
  });
}

final _idByFile = {
  for (final MapEntry(:key, :value) in clips['en']!.entries) value: key,
};
final _textById = {
  for (final MapEntry(:key, :value) in phrases['en']!.entries) value: key,
};
String _textOf(String file) => _textById[_idByFile[file]] ?? '';
