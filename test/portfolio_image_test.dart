import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/sections/portfolio_about_section.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/widget_test_support.dart';

const _portrait = 'assets/images/portrait.png';
const _preview = 'assets/images/preview.png';

// Keep the tests independent of the sample photos a template user may remove.
class _Photos extends CachingAssetBundle {
  _Photos(this.loadPhoto);

  final Future<ByteData> Function() loadPhoto;

  @override
  Future<ByteData> load(String key) {
    if (key == _portrait || key == _preview) return loadPhoto();
    return rootBundle.load(key);
  }
}

PortfolioData _content({
  String portrait = _portrait,
  String preview = _preview,
}) => fixtureData(
  sections: [fixtureSections[1], fixtureSections[4]],
  profileImage: portrait,
  projects: [
    ProjectItem(
      id: 'sample',
      title: 'Project',
      image: preview,
      subtitle: 'Subtitle',
      category: ProjectCategory.web,
      year: '2026',
      status: '',
      description: '',
      role: '',
      techStack: [],
      highlights: [],
      githubUrl: '',
      demoUrl: '',
      storeUrl: '',
    ),
  ],
);

Future<void> _showPhotos(
  WidgetTester tester,
  PortfolioData data,
  double width,
  AssetBundle bundle,
) async {
  await pumpTestApp(
    tester,
    DefaultAssetBundle(
      bundle: bundle,
      child: AppBrandSite(content: data),
    ),
    size: Size(width, 900),
  );
  if (width < 1000) {
    final title = find.text(data.projects.single.title);
    await Scrollable.ensureVisible(tester.element(title), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
  }
}

void main() {
  configureStrictHitTesting();

  for (final width in [390.0, 1440.0]) {
    testWidgets('프로필과 프로젝트에 지정한 이미지를 원래 크기 칸에 채운다 ($width)', (tester) async {
      final data = _content();
      // Decode a 1×1 PNG outside the fake test clock.
      final photos = _Photos(
        () async => ByteData.sublistView(
          base64Decode(
            'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk'
            '+A8AAQUBAScY42YAAAAASUVORK5CYII=',
          ),
        ),
      );
      await pumpTestHome(tester, const Scaffold());
      final context = tester.element(find.byType(Scaffold));
      await tester.runAsync(() async {
        for (final asset in [_portrait, _preview]) {
          await precacheImage(
            AssetImage(asset, bundle: photos),
            context,
          ).timeout(const Duration(seconds: 4));
        }
      });

      await _showPhotos(tester, data, width, photos);
      final images = find.byType(Image);
      expect(images, findsNWidgets(2));
      expect(find.byType(ImagePlaceholder), findsNothing);
      expect(tester.getSize(images.first), const Size(180, 220));
      expect(tester.getSize(images.last).height, width == 390 ? 150 : 220);
      final widgets = tester.widgetList<Image>(images);
      expect(widgets.map((i) => (i.image as AssetImage).assetName), [
        _portrait,
        _preview,
      ]);
      expect(widgets.map((i) => i.semanticLabel), [
        data.name,
        data.projects.single.title,
      ]);
      expect(widgets.map((i) => i.fit), everyElement(BoxFit.cover));
      final decoded = tester.widgetList<RawImage>(find.byType(RawImage));
      expect(decoded.map((i) => i.image), [isNotNull, isNotNull]);
    });

    testWidgets('공백 경로는 사진과 자리 표시, 사진 여백을 남기지 않는다 ($width)', (tester) async {
      final data = _content(portrait: '  ', preview: '  ');
      await _showPhotos(tester, data, width, rootBundle);
      expect(find.byType(PortfolioImage), findsNothing);
      expect(find.byType(ImagePlaceholder), findsNothing);
      expect(
        tester.getTopLeft(find.text(data.aboutParagraphs.single)),
        tester.getTopLeft(find.byType(PortfolioAboutSection)),
      );
      expect(find.text(data.projects.single.subtitle), findsOneWidget);
    });
  }

  testWidgets('로드 중에는 자리를 유지하고 실패할 때만 그 안에 안내를 표시한다', (tester) async {
    final bytes = Completer<ByteData>();
    final photos = _Photos(() => bytes.future);
    await _showPhotos(tester, _content(), 1440, photos);
    final frames = find.byType(PortfolioImage);
    expect(frames, findsNWidgets(2));
    expect(find.byType(ImagePlaceholder), findsNothing);
    final before = [tester.getRect(frames.first), tester.getRect(frames.last)];

    bytes.completeError(FlutterError('Missing file'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final placeholders = find.byType(ImagePlaceholder);
    expect(placeholders, findsNWidgets(2));
    expect(find.text(fixtureLabels.profilePlaceholder), findsOneWidget);
    expect(find.text(fixtureLabels.projectPlaceholder), findsOneWidget);
    expect([
      tester.getRect(placeholders.first),
      tester.getRect(placeholders.last),
    ], before);
  });
}
