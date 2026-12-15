import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/sections/portfolio_tech_stack_section.dart';

import 'support/widget_test_support.dart';

void main() {
  const content = PortfolioData(
    sections: [SectionIndexItem(id: PortfolioSection.stack, label: '기술과 도구')],
    techStackGroups: [
      TechStackGroup(title: '앱', items: ['Dart']),
      TechStackGroup(title: '웹', items: ['HTML', 'CSS']),
      TechStackGroup(title: '배포 도구', items: ['GitHub Actions', 'Docker']),
    ],
  );

  // The page leaves 18px on each side, so the last two row widths are 699 and 700.
  const inset = 18.0;
  for (final width in [393.0, 735.0, 736.0]) {
    testWidgets('기술 분야의 제목과 구분선은 왼쪽에서 시작하고 구분선은 끝까지 이어진다 ($width)', (
      tester,
    ) async {
      await pumpTestApp(
        tester,
        const AppBrandSite(content: content),
        size: Size(width, 852),
      );
      final rows = find.descendant(
        of: find.byType(PortfolioTechStackSection),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is DecoratedBox &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).border?.bottom.style ==
                  BorderStyle.solid,
        ),
      );
      expect(rows, findsNWidgets(content.techStackGroups.length));
      for (final (index, group) in content.techStackGroups.indexed) {
        final title = tester.getRect(find.text(group.title));
        final items = tester.getRect(find.text(group.items.join(' / ')));
        final row = tester.getRect(rows.at(index));
        expect(title.left, inset, reason: group.title);
        expect(row.left, inset, reason: group.title);
        expect(row.right, width - inset, reason: group.title);
        if (width - 2 * inset < 700) {
          expect(items.left, title.left);
          expect(items.top, greaterThan(title.bottom));
        } else {
          expect(items.left, title.left + 220);
          expect(items.top, title.top);
        }
      }
    });
  }
}
