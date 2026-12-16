import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/sections/portfolio_case_studies_section.dart';
import 'package:just_portfolio/features/home/presentation/widgets/korean_text.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

const _labels = PortfolioLabels(
  viewProjects: '작업 살펴보기',
  contact: 'Say hello',
  caseStatus: 'State',
  casePlatform: 'Device',
  caseRole: 'Team role',
  caseProblem: 'Challenge',
  caseAnalysis: 'Research',
  caseDecision: 'Plan',
  caseImplementation: 'Action',
  caseValidation: 'Test',
  caseResult: 'Outcome',
  projectRole: 'My part',
  projectTech: 'Tools',
  githubLink: 'Source',
  demoLink: 'Try it',
  storeLink: 'Download',
  categoryAll: 'Everything',
  categoryMobileApp: 'Mobile',
  categoryWeb: 'Sites',
  categoryAutomation: 'Scripts',
  categoryExperiment: 'Labs',
  profilePlaceholder: 'Portrait',
  projectPlaceholder: 'Preview',
  placeholderSuffix: 'sample',
  noSections: 'No sections',
  noCapabilities: 'No skills',
  noProjects: 'No projects',
  noCategoryProjects: 'No matches',
);

const _project = ProjectItem(
  id: 'links',
  title: 'Sample package',
  image: 'missing-project.jpg',
  subtitle: '',
  category: ProjectCategory.mobileApp,
  year: '2026',
  status: 'Live',
  description: '',
  role: 'Design',
  techStack: ['Dart'],
  highlights: [],
  githubUrl: 'https://example.com/code',
  demoUrl: 'https://example.com/demo',
  storeUrl: 'https://example.com/store',
);

Future<void> _tap(WidgetTester tester, String label) async {
  final target = find.text(label);
  await Scrollable.ensureVisible(tester.element(target), alignment: 0.5);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void main() {
  configureStrictHitTesting();

  for (final width in [390.0, 1440.0]) {
    testWidgets('콘텐츠에서 바꾼 문구가 버튼, 사례, 이미지와 프로젝트에 반영된다 ($width)', (
      tester,
    ) async {
      final content = fixtureData(
        labels: _labels,
        profileImage: 'missing-profile.jpg',
        projects: [_project, fixtureProjects.last],
      );
      await pumpTestApp(
        tester,
        AppBrandSite(content: content),
        size: Size(width, 900),
      );
      expect(find.widgetWithText(FilledButton, '작업 살펴보기'), findsOneWidget);
      expect(find.widgetWithText(OutlinedButton, 'Say hello'), findsOneWidget);

      final study = content.caseStudies.single;
      final caseText = tester
          .widgetList<KoreanText>(
            find.descendant(
              of: find.byType(PortfolioCaseStudiesSection),
              matching: find.byType(KoreanText),
            ),
          )
          .map((text) => text.value);
      expect(
        caseText,
        containsAllInOrder([
          'State',
          study.status,
          'Device',
          study.platform,
          'Team role',
          study.role,
          'Challenge',
          study.problem,
          'Research',
          study.analysis,
          'Plan',
          study.decision,
          'Action',
          study.implementation,
          'Test',
          study.validation,
          'Outcome',
          study.result,
        ]),
      );

      final filters = find.descendant(
        of: find.byKey(const ValueKey(PortfolioSection.projects)),
        matching: find.byType(TextPill),
      );
      expect(tester.widgetList<TextPill>(filters).map((pill) => pill.label), [
        'Everything',
        'Mobile',
        'Sites',
        'Scripts',
        'Labs',
      ]);
      expect(find.text('Mobile / 2026 / Live'), findsOneWidget);
      if (width == 390) await _tap(tester, _project.title);
      for (final label in ['Portrait', 'Preview']) {
        expect(find.text(label), findsOneWidget);
        expect(
          find.byWidgetPredicate(
            (widget) =>
                widget is Semantics &&
                widget.properties.label == '$label sample',
          ),
          findsOneWidget,
        );
      }
      for (final label in [
        'My part',
        'Tools',
        'Source: ${_project.githubUrl}',
        'Try it: ${_project.demoUrl}',
        'Download: ${_project.storeUrl}',
      ]) {
        expect(find.text(label), findsOneWidget);
      }

      await _tap(tester, 'Sites');
      expect(find.text(_project.title), findsNothing);
      expect(find.text('Sites / 2026 / 테스트'), findsOneWidget);
      await _tap(tester, 'Labs');
      expect(find.text('No matches'), findsOneWidget);
      await _tap(tester, 'Everything');
      expect(find.text('Mobile / 2026 / Live'), findsOneWidget);
    });
  }

  testWidgets('섹션, 역량, 프로젝트가 비었을 때 각각 지정한 문구가 표시된다', (tester) async {
    await pumpTestApp(
      tester,
      AppBrandSite(
        content: fixtureData(
          labels: _labels,
          projects: const [],
          capabilities: const [],
        ),
      ),
    );
    expect(find.text('No skills'), findsOneWidget);
    expect(find.text('No projects'), findsOneWidget);
    expect(find.text('No matches'), findsNothing);
    await pumpTestApp(
      tester,
      AppBrandSite(
        content: fixtureData(labels: _labels, sections: const []),
      ),
    );
    expect(find.text('No sections'), findsOneWidget);
  });
}
