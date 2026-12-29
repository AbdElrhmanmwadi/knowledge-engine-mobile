import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show Bidi;

/// Reading direction of [text] itself, so an English answer stays
/// left-to-right in the Arabic interface and the other way round.
TextDirection contentDirection(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

final _bullet = RegExp(r'^(\s*)[*\-]\s+');
final _heading = RegExp(r'^\s*#{1,6}\s+');
final _bold = RegExp(r'\*\*(.+?)\*\*');

/// Turns the light Markdown language models write (bold, bullets and headings)
/// into styled text. Anything else is kept exactly as received.
TextSpan answerSpan(String text, TextStyle style) {
  final spans = <InlineSpan>[];
  const bold = TextStyle(fontWeight: FontWeight.w700);
  final lines = text.split('\n');
  for (var i = 0; i < lines.length; i++) {
    final isHeading = _heading.hasMatch(lines[i]);
    final line = lines[i]
        .replaceFirst(_heading, '')
        .replaceFirstMapped(_bullet, (m) => '${m[1]}• ');
    var end = 0;
    for (final match in _bold.allMatches(line)) {
      spans
        ..add(TextSpan(
          text: line.substring(end, match.start),
          style: isHeading ? bold : null,
        ))
        ..add(TextSpan(text: match[1], style: bold));
      end = match.end;
    }
    spans.add(TextSpan(
      text: line.substring(end) + (i < lines.length - 1 ? '\n' : ''),
      style: isHeading ? bold : null,
    ));
  }
  return TextSpan(style: style, children: spans);
}
