import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

Future<Iterable<RenderParagraph>> _showApp(
  WidgetTester tester,
  double width,
) async {
  final content = fixtureData();
  await pumpTestApp(
    tester,
    AppBrandSite(content: content),
    size: Size(width, 900),
  );
  final project = content.projects.first;
  if (width < 1000) {
    final title = find.text(project.title);
    await Scrollable.ensureVisible(tester.element(title), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
  }
  expect(find.text(project.description), findsOneWidget);
  return tester.renderObjectList<RenderParagraph>(find.byType(RichText));
}

// Match the displayed string so selection offsets include any layout hints.
Iterable<String> _splitWords(RenderParagraph paragraph) sync* {
  final text = paragraph.text.toPlainText(includeSemanticsLabels: false);
  for (final match in RegExp(r'\S+').allMatches(text)) {
    final word = match[0]!;
    if (!RegExp(r'[가-힣]').hasMatch(word) ||
        word.contains('://') ||
        word.contains('@')) {
      continue;
    }
    final boxes = paragraph.getBoxesForSelection(
      TextSelection(baseOffset: match.start, extentOffset: match.end),
      boxHeightStyle: ui.BoxHeightStyle.max,
    );
    if (boxes.map((box) => box.top).toSet().length <= 1) continue;

    // A word wider than the available line may break between syllables.
    final width = boxes.fold<double>(0, (w, box) => w + box.right - box.left);
    if (width <= paragraph.constraints.maxWidth) yield '$word ($text)';
  }
}

void main() {
  for (final width in [320.0, 390.0, 1440.0]) {
    testWidgets('전체 화면에서 한 줄에 들어가는 한글 단어를 중간에 나누지 않는다 ($width)', (
      tester,
    ) async {
      final paragraphs = await _showApp(tester, width);
      expect(paragraphs.expand(_splitWords), isEmpty);
    });

    testWidgets('한 줄짜리 메뉴와 버튼에도 한글 줄바꿈 처리를 빠뜨리지 않는다 ($width)', (tester) async {
      final paragraphs = await _showApp(tester, width);
      final hangulPair = RegExp(r'[가-힣]{2}');
      for (final paragraph in paragraphs) {
        final original = paragraph.text.toPlainText();
        expect(original, isNot(contains('\u2060')));
        if (!hangulPair.hasMatch(original)) continue;
        final display = paragraph.text.toPlainText(
          includeSemanticsLabels: false,
        );
        expect(display, contains('\u2060'), reason: original);
        expect(display, isNot(matches(hangulPair)), reason: original);
        expect(display.replaceAll('\u2060', ''), original);
      }
      expect(find.byType(SelectableText), findsNothing);
    });
  }
}
