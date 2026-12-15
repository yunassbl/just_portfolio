import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// Skip comments, imports, developer messages and raw regular expressions.
// Keep the literal parts of interpolations, including accessibility labels.
final _tokens = RegExp(
  r'//[^\n]*|/\*[\s\S]*?\*/'
  r'|(?:import|export|part)\s+[^;]+;|\bassert\s*\([^;]*?\)\s*;'
  r'''|\bRegExp\(\s*r(?:'[^']*'|"[^"]*")'''
  r'''|'((?:\\.|[^'\\])*)'|"((?:\\.|[^"\\])*)"''',
);

Iterable<String> _labels(String source) sync* {
  for (final match in _tokens.allMatches(source)) {
    final literal = match[1] ?? match[2];
    if (literal == null) continue;
    final text = literal.replaceAll(
      RegExp(r'\$(?:\{[^}]*\}|\w+)|\\(?:u[0-9a-fA-F]{4}|[nrt])'),
      '',
    );
    if (RegExp(r'[가-힣ㄱ-ㅎㅏ-ㅣa-zA-Z]').hasMatch(text)) yield text;
  }
}

void main() {
  test('화면 문구는 콘텐츠에서만 정의한다', () {
    final violations = <String>[];
    final files = Directory('lib/features/home').listSync(recursive: true);
    for (final file in files.whereType<File>()) {
      final name = file.uri.pathSegments.last;
      if (!name.endsWith('.dart') || name == 'portfolio_content.dart') continue;
      for (final text in _labels(file.readAsStringSync())) {
        if (name == 'portfolio_primitives.dart' &&
            const {
              '_blank',
              'http',
              'https',
              'mailto',
              'tel',
              '.pdf',
              'https://',
            }.contains(text)) {
          continue;
        }
        violations.add('$name: $text');
      }
    }
    expect(
      violations,
      isEmpty,
      reason: '화면 문구는 portfolio_content.dart에서 전달하세요.',
    );
  });
}
