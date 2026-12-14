import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

void main() {
  const longUrl =
      'https://example.com/projects/a-very-long-portfolio-address/'
      'project-description-without-spaces-and-with-a-long-filename.html';
  const contacts = [
    ContactItem(label: '이메일', value: 'user@test.com'),
    ContactItem(label: '전화번호', value: '000-0000-0000'),
    ContactItem(label: 'GitHub', value: 'github.com/user'),
    ContactItem(label: '웹사이트', value: longUrl),
  ];

  for (final width in [390.0, 1200.0]) {
    testWidgets('연락처 값은 라벨 다음 칸 왼쪽에 맞추고 긴 URL은 칸 안에서 줄바꿈한다: $width', (
      tester,
    ) async {
      await pumpTestApp(
        tester,
        AppBrandSite(content: fixtureData(contacts: contacts)),
        size: Size(width, 844),
      );
      for (final contact in contacts) {
        final label = tester.getRect(find.text(contact.label));
        final value = find.text(contact.value);
        final button = find.ancestor(
          of: value,
          matching: find.byType(TextButton),
        );
        final paragraph = tester.renderObject<RenderParagraph>(
          find.descendant(of: value, matching: find.byType(RichText)),
        );
        final lines = paragraph.getBoxesForSelection(
          TextSelection(baseOffset: 0, extentOffset: contact.value.length),
        );
        expect(lines, isNotEmpty);
        expect(label.width, closeTo(132, 1));
        expect(
          tester.widget<TextButton>(button).enabled,
          contact.label != '전화번호',
        );
        if (contact.value == longUrl) expect(lines.length, greaterThan(1));
        for (final line in lines) {
          final left = paragraph.localToGlobal(Offset(line.left, line.top)).dx;
          expect(left, closeTo(label.right, 1), reason: contact.label);
          final right = paragraph
              .localToGlobal(Offset(line.right, line.top))
              .dx;
          expect(right, lessThanOrEqualTo(tester.getRect(button).right + 1));
        }
      }
      expect(tester.takeException(), isNull);
    });
  }
}
