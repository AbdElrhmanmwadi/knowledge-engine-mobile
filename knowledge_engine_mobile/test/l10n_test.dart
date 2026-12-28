import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowledge_engine_mobile/l10n/generated/app_localizations.dart';
import 'package:knowledge_engine_mobile/l10n/messages.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final ar = lookupAppLocalizations(const Locale('ar'));

  test('both languages have the same texts', () {
    Set<String> keys(String language) =>
        (jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
                as Map<String, dynamic>)
            .keys
            .where((key) => !key.startsWith('@'))
            .toSet();
    expect(keys('ar'), keys('en'));
  });

  test('messages kept in English are shown in the chosen language', () {
    for (final message in translatableMessages) {
      expect(localizeMessage(ar, message(en)), message(ar));
      expect(localizeMessage(en, message(en)), message(en));
      expect(message(ar), isNot(message(en)));
    }
    expect(
      localizeMessage(ar, 'Segment size must be between 100 and 8000.'),
      ar.msgSegmentSizeRange('100', '8000'),
    );
    expect(localizeMessage(ar, 'Uploaded a b.pdf'), ar.msgUploaded('a b.pdf'));
    expect(localizeMessage(ar, 'Something else'), 'Something else');
  });

  test('every literal message of the notifiers can be translated', () {
    final known = {for (final m in translatableMessages) m(en)};
    final literal = RegExp(
      r"(?:fallback|\w*[eE]rror(?:Message)?): *'([^'$]+)'"
      r"|_(?:setError|emitError)\(\s*'([^'$]+)'",
    );
    final missing = <String>[];
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      for (final m in literal.allMatches(file.readAsStringSync())) {
        final text = m[1] ?? m[2]!;
        if (!known.contains(text)) missing.add('${file.path}: $text');
      }
    }
    expect(missing, isEmpty);
  });
}
