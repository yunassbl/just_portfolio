import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/app/theme/app_theme.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';

import 'support/widget_test_support.dart';

InlineSpan _text(WidgetTester tester, String value) =>
    tester.widget<RichText>(find.text(value, findRichText: true)).text;

void main() {
  const sections = [
    SectionIndexItem(id: PortfolioSection.contact, label: '연락처'),
  ];

  testWidgets('연락처 라벨은 흰색과 기존 굵기를 쓰고 링크는 주황색을 유지한다', (tester) async {
    const data = PortfolioData(
      sections: sections,
      contacts: [
        ContactItem(label: '이메일', value: 'hello@example.com'),
        ContactItem(label: '전화번호', value: '000-0000-0000'),
        ContactItem(label: 'GitHub', value: 'github.com/user'),
        ContactItem(label: '웹사이트', value: 'https://example.com'),
      ],
    );
    await pumpTestApp(
      tester,
      const AppBrandSite(content: data),
      size: const Size(393, 852),
    );
    for (final contact in data.contacts) {
      final label = _text(tester, contact.label);
      expect(label.style?.color, AppTheme.text);
      expect(label.style?.fontWeight, FontWeight.w700);
      final color = _text(tester, contact.value).style?.color;
      if (contact.label == '전화번호') {
        expect(color, isNot(AppTheme.primary));
      } else {
        expect(color, AppTheme.primary);
      }
    }
  });

  const message = '함께 연락해 주세요. 다시 연락해 주세요!';
  const phrase = '연락해 주세요';
  for (final accent in [phrase, '락해', '', '   ', '없는 문구']) {
    testWidgets('연락 문장을 유지하고 처음 일치하는 구절만 강조한다 (강조값 "$accent")', (tester) async {
      final data = PortfolioData(
        sections: sections,
        contactMessage: message,
        contactMessageAccent: accent,
      );
      await pumpTestApp(tester, AppBrandSite(content: data));
      final heading = _text(tester, message);
      expect(heading.style?.color, AppTheme.text);
      final start = accent.trim().isEmpty ? -1 : message.indexOf(accent);
      // Flutter positions use the display string, including layout hints.
      final display = heading.toPlainText(includeSemanticsLabels: false);
      expect(display.replaceAll('\u2060', ''), message);
      var sourceIndex = 0;
      for (var i = 0; i < display.length; i++) {
        if (display[i] == '\u2060') continue;
        final span = heading.getSpanForPosition(TextPosition(offset: i))!;
        final highlighted =
            start >= 0 &&
            sourceIndex >= start &&
            sourceIndex < start + accent.length;
        expect(
          span.style?.color ?? heading.style?.color,
          highlighted ? AppTheme.primary : AppTheme.text,
          reason: '문자 위치 $sourceIndex',
        );
        sourceIndex++;
      }
    });
  }
}
