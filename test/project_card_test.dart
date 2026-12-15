import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/sections/portfolio_project_archive_section.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

Future<void> _showProjects(
  WidgetTester tester,
  double width, {
  List<ProjectItem> projects = fixtureProjects,
  bool reduceMotion = true,
}) async {
  final content = fixtureData(
    sections: const [
      SectionIndexItem(id: PortfolioSection.projects, label: '프로젝트'),
    ],
    projects: projects,
  );
  final size = Size(width, 844);
  await pumpTestApp(
    tester,
    MediaQuery(
      data: MediaQueryData(size: size, disableAnimations: reduceMotion),
      child: AppBrandSite(content: content),
    ),
    size: size,
  );
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  configureStrictHitTesting();
  final project = fixtureProjects.first;

  for (final width in [390.0, 1440.0]) {
    testWidgets('프로젝트 연도와 상세 정보 순서가 화면 폭에 관계없이 일치한다: $width', (tester) async {
      await _showProjects(tester, width);
      final summary = find.text(
        '${fixtureLabels.categoryMobileApp} / ${project.year} / ${project.status}',
      );
      expect(summary, findsOneWidget);
      if (width == 390) {
        await _tap(tester, project.title);
      }
      expect(find.byType(PortfolioImage), findsNothing);
      expect(find.byType(ImagePlaceholder), findsNothing);
      var previous = tester.getRect(
        width == 390 ? summary : find.text(project.title).last,
      );
      for (final label in [
        project.subtitle,
        project.description,
        'ROLE',
        project.role,
        'TECH',
        project.techStack.single,
        project.highlights.single,
        '데모: ${project.demoUrl}',
      ]) {
        expect(find.text(label), findsOneWidget);
        final next = tester.getRect(find.text(label));
        expect(next.top, greaterThanOrEqualTo(previous.bottom), reason: label);
        previous = next;
      }
    });

    testWidgets('빈 프로젝트 항목의 라벨과 구분점은 숨기고 긴 설명은 줄바꿈한다: $width', (tester) async {
      final sparse = ProjectItem(
        id: 'sparse',
        title: '간략한 프로젝트',
        subtitle: '  ',
        category: ProjectCategory.web,
        year: ' ',
        status: '진행 중',
        description: '긴설명' * 40,
        role: '',
        techStack: const [' ', ''],
        highlights: const ['  '],
        githubUrl: '',
        demoUrl: '',
        storeUrl: '',
      );
      await _showProjects(tester, width, projects: [sparse]);
      if (width == 390) await _tap(tester, sparse.title);
      expect(find.text('웹 / 진행 중'), findsOneWidget);
      expect(find.text(sparse.subtitle), findsNothing);
      expect(find.text('ROLE'), findsNothing);
      expect(find.text('TECH'), findsNothing);
      expect(find.byType(BulletLine), findsNothing);
      expect(find.byType(ExternalLinkText), findsNothing);
      expect(
        tester.getSize(find.text(sparse.description)).height,
        greaterThan(40),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('모바일 상세는 펼칠 때만 만들고 접으면 제거한다', (tester) async {
    await _showProjects(tester, 390);
    final role = find.text(project.role, skipOffstage: false);
    expect(role, findsNothing);
    await _tap(tester, project.title);
    expect(role, findsOneWidget);
    expect(find.text(project.role), findsOneWidget);
    await _tap(tester, project.title);
    expect(role, findsNothing);
  });

  testWidgets('모바일 전체 선택과 키보드 포커스에서 접힌 카드의 본문과 링크를 제외한다', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    String? selection;
    await pumpTestHome(
      tester,
      Scaffold(
        body: SelectionArea(
          onSelectionChanged: (content) => selection = content?.plainText,
          child: SingleChildScrollView(
            controller: controller,
            child: PortfolioProjectArchiveSection(
              controller: controller,
              labels: fixtureLabels,
              projects: fixtureProjects,
            ),
          ),
        ),
      ),
      size: const Size(390, 844),
    );
    final region = tester
        .state<SelectionAreaState>(find.byType(SelectionArea))
        .selectableRegion;
    for (final (index, open) in [false, true, false].indexed) {
      if (index > 0) await _tap(tester, project.title);
      region.selectAll();
      expect(selection, contains(project.title));
      expect(selection, isNot(contains(fixtureProjects.last.description)));
      expect(
        selection,
        open
            ? contains(project.description)
            : isNot(contains(project.description)),
      );
      region.clearSelection();
      final link = find.text('데모: ${project.demoUrl}', skipOffstage: false);
      if (open || link.evaluate().isNotEmpty) {
        expect(Focus.of(tester.element(link)).canRequestFocus, open);
      }
    }
  });

  // The section can center itself vertically. Measure the gap between titles
  // so a shift of the entire section cannot be mistaken for expansion.
  double titleGap(WidgetTester tester) =>
      tester.getTopLeft(find.text(fixtureProjects.last.title)).dy -
      tester.getTopLeft(find.text(project.title)).dy;

  testWidgets('모바일 카드는 펼칠 때와 접을 때 모두 끝으로 갈수록 느려진다', (tester) async {
    await _showProjects(tester, 390, reduceMotion: false);
    final closed = titleGap(tester);
    for (final opening in [true, false]) {
      final start = titleGap(tester);
      await tester.tap(find.text(project.title));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 160));
      final middle = titleGap(tester);
      await tester.pump(const Duration(milliseconds: 80));
      final late = titleGap(tester);
      await tester.pumpAndSettle();
      final end = titleGap(tester);
      final direction = opening ? 1 : -1;
      expect((middle - start) * direction, greaterThan(0));
      expect((end - late) * direction, greaterThan(0));
      expect((end - late).abs(), lessThan((late - middle).abs()));
    }
    expect(titleGap(tester), closeTo(closed, 1));
  });

  testWidgets('모션 줄이기에서는 다음 프레임에 카드가 완전히 펼쳐지거나 접힌다', (tester) async {
    await _showProjects(tester, 390);
    final closed = titleGap(tester);
    await tester.tap(find.text(project.title));
    await tester.pump();
    final opened = titleGap(tester);
    expect(opened, greaterThan(closed));
    await tester.pumpAndSettle();
    expect(titleGap(tester), closeTo(opened, 1));
    await tester.tap(find.text(project.title));
    await tester.pump();
    expect(titleGap(tester), closeTo(closed, 1));
  });

  testWidgets('모바일 상세 내용은 카드 제목과 같은 왼쪽 여백을 사용한다', (tester) async {
    await _showProjects(tester, 390);
    await _tap(tester, project.title);
    final start = tester.getTopLeft(find.text(project.title)).dx;
    for (final label in [
      'TECH',
      project.techStack.single,
      project.description,
      project.subtitle,
      'ROLE',
      project.role,
      '데모: ${project.demoUrl}',
    ]) {
      expect(
        tester.getTopLeft(find.text(label)).dx,
        closeTo(start, 1),
        reason: label,
      );
    }
  });

  testWidgets('필터로 같은 위치에 다른 프로젝트가 오면 펼침 상태가 옮겨가지 않는다', (tester) async {
    await _showProjects(tester, 390);
    await _tap(tester, project.title);
    expect(find.text(project.description), findsOneWidget);
    await _tap(tester, fixtureLabels.categoryWeb);
    final web = fixtureProjects.last;
    expect(find.text(web.title), findsOneWidget);
    expect(find.text(web.description), findsNothing);
    await _tap(tester, web.title);
    expect(find.text(web.description), findsOneWidget);
  });
}
