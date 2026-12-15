import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/widgets/credit_index.dart';
import 'package:just_portfolio/features/home/presentation/widgets/korean_text.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

RenderParagraph _paragraph(WidgetTester tester, String source) =>
    tester.renderObject<RenderParagraph>(find.text(source, findRichText: true));

List<ui.TextBox> _boxes(RenderParagraph paragraph) {
  final display = paragraph.text.toPlainText(includeSemanticsLabels: false);
  return paragraph.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: display.length),
    boxHeightStyle: ui.BoxHeightStyle.max,
  );
}

void main() {
  testWidgets('한 줄보다 긴 단어는 여러 줄로 나뉘고 마지막 글자까지 칸 안에 있다', (tester) async {
    const word = '한줄에들어가지않는아주아주긴단어입니다';
    await pumpTestHome(
      tester,
      const Center(child: SizedBox(width: 96, child: KoreanText(word))),
    );
    final paragraph = _paragraph(tester, word);
    final boxes = _boxes(paragraph);
    expect(boxes.map((box) => box.top).toSet().length, greaterThan(1));
    expect(paragraph.didExceedMaxLines, isFalse);
    for (final box in boxes) {
      expect(box.left, greaterThanOrEqualTo(0));
      expect(box.right, lessThanOrEqualTo(paragraph.size.width + 1));
      expect(box.bottom, lessThanOrEqualTo(paragraph.size.height + 1));
    }
  });

  testWidgets('영어·숫자·연락처·한글 주소는 유지하고 혼합어와 이모지는 글자 단위로 묶는다', (tester) async {
    const unchanged =
        'Flutter 3.47.8 +82-10-1234-5678 한글@example.com '
        'https://example.com/한글 한글.한국 예시.한국/소개 example.com '
        'example.com:8080/a example.com:8443/한글';
    const mixed = 'Flutter로  👩‍💻개발\n한글';
    const value = '$unchanged\n$mixed';
    await pumpTestHome(tester, const Center(child: KoreanText(value)));
    final text = _paragraph(tester, value).text;
    expect(text.toPlainText(), value);
    expect(
      text.toPlainText(includeSemanticsLabels: false),
      '$unchanged\nF\u2060l\u2060u\u2060t\u2060t\u2060e\u2060r\u2060로  👩‍💻\u2060개\u2060발\n한\u2060글',
    );
  });

  for (final word in [
    'Next.js로',
    'Node.js를',
    'ASP.NET으로',
    'README.md를',
    'naver.com에서',
  ]) {
    testWidgets('점이 있는 이름과 한글 조사를 같은 줄에 표시한다 ($word)', (tester) async {
      // With Ahem the name fits after "A " but its last syllable does not.
      final value = 'A $word';
      await pumpTestHome(
        tester,
        Center(
          child: SizedBox(
            width: (value.length - 1) * 16.0,
            child: KoreanText(
              value,
              style: const TextStyle(fontFamily: 'Ahem', fontSize: 16),
            ),
          ),
        ),
      );
      final paragraph = _paragraph(tester, value);
      final display = paragraph.text.toPlainText(includeSemanticsLabels: false);
      final boxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: 2, extentOffset: display.length),
        boxHeightStyle: ui.BoxHeightStyle.max,
      );
      expect(boxes, isNotEmpty);
      expect(boxes.map((box) => box.top).toSet(), hasLength(1));
      expect(boxes.first.top, greaterThan(0));
      expect(paragraph.didExceedMaxLines, isFalse);
    });
  }

  testWidgets('강조와 개행이 있어도 전체 선택과 역방향 부분 선택 결과는 원문이다', (tester) async {
    const value = '함께 연락해 주세요.\n원문\u2060유지';
    String? selected;
    await pumpTestHome(
      tester,
      Scaffold(
        body: SelectionArea(
          onSelectionChanged: (content) => selected = content?.plainText,
          child: const KoreanText(value, accent: '락해 주'),
        ),
      ),
    );
    final region = tester
        .state<SelectionAreaState>(find.byType(SelectionArea))
        .selectableRegion;
    region.selectAll();
    expect(selected, value);
    region.clearSelection();
    await tester.pump();
    final paragraph = _paragraph(tester, value);
    final display = paragraph.text.toPlainText(includeSemanticsLabels: false);
    final boxes = paragraph.getBoxesForSelection(
      TextSelection(
        baseOffset: display.indexOf('연'),
        extentOffset: display.indexOf('.'),
      ),
    );
    final start = paragraph.localToGlobal(
      boxes.first.toRect().centerLeft + const Offset(1, 0),
    );
    final end = paragraph.localToGlobal(
      boxes.last.toRect().centerRight - const Offset(1, 0),
    );
    await tester.dragFrom(end, start - end, kind: ui.PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(selected, '연락해 주세요');
  });

  testWidgets('긴 섹션명은 모바일 헤더에서만 한 줄로 줄이고 본문과 역량 메뉴는 모두 표시한다', (tester) async {
    const label = '모바일프로젝트작업과정과역할그리고결과를공유하는아주긴섹션이름입니다';
    const nav = '여러가지기술과도구를활용해서문제를해결하는역량입니다';
    final content = fixtureData(
      sections: const [
        SectionIndexItem(id: PortfolioSection.intro, label: '시작'),
        SectionIndexItem(id: PortfolioSection.projects, label: label),
        SectionIndexItem(id: PortfolioSection.capabilities, label: '역량'),
      ],
      capabilities: const [
        Capability(
          navLabel: nav,
          title: '역량명',
          description: '설명',
          tools: [],
          experiences: [],
        ),
      ],
    );
    await pumpTestApp(
      tester,
      AppBrandSite(content: content),
      size: const Size(320, 844),
    );
    final menu = _paragraph(tester, nav);
    expect(menu.size.width, lessThanOrEqualTo(284));
    expect(_boxes(menu).map((box) => box.top).toSet().length, greaterThan(1));
    final button = find.text('프로젝트 보기');
    await Scrollable.ensureVisible(tester.element(button), alignment: 0.5);
    await tester.pumpAndSettle();
    final header = find.byType(MobileSectionHeader);
    final initialHeight = tester.getSize(header).height;
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(tester.getSize(header).height, initialHeight);
    final headerLabel = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: header,
        matching: find.text(label, findRichText: true),
      ),
    );
    expect(headerLabel.maxLines, 1);
    expect(headerLabel.overflow, TextOverflow.ellipsis);
    expect(headerLabel.didExceedMaxLines, isTrue);
    expect(headerLabel.text.toPlainText(), label);
    final heading = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: find.byKey(const ValueKey(PortfolioSection.projects)),
        matching: find.text(label, findRichText: true),
      ),
    );
    expect(heading.didExceedMaxLines, isFalse);
    expect(
      _boxes(heading).map((box) => box.top).toSet().length,
      greaterThan(1),
    );
    expect(
      tester.getTopLeft(find.text('02')).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(header).dy),
    );
  });
}
