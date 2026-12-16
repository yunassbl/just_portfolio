import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/features/home/data/portfolio_content.dart';

import 'support/content_validation.dart';
import 'support/widget_test_support.dart';

// File.exists can accept the wrong case on macOS. Compare actual names instead.
Set<String> _filesIn(String directory) => Directory(directory)
    .listSync(recursive: true, followLinks: false)
    .whereType<File>()
    .map((file) => file.path.replaceAll(Platform.pathSeparator, '/'))
    .toSet();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  configureStrictHitTesting();

  test('C1 실제 콘텐츠의 섹션 ID는 중복되지 않는다', () {
    final ids = PortfolioContent.data.sections
        .map((section) => section.id)
        .toList();
    expect(
      ids.toSet().length,
      ids.length,
      reason: 'sections에 같은 ID가 두 번 들어 있습니다: $ids',
    );
  });

  test('C2 실제 콘텐츠의 프로젝트 ID는 중복되지 않는다', () {
    final ids = PortfolioContent.data.projects
        .map((project) => project.id)
        .toList();
    expect(
      ids.toSet().length,
      ids.length,
      reason: 'projects에 같은 ID가 두 번 들어 있습니다: $ids',
    );
  });

  for (final size in [const Size(390, 844), const Size(1440, 900)]) {
    testWidgets('C3 실제 콘텐츠로 전체 화면이 예외 없이 렌더링된다: $size', (tester) async {
      await pumpTestApp(tester, const AppBrandSite(), size: size);
      expect(tester.takeException(), isNull);
    });
  }

  test('C4 실제 콘텐츠의 사진은 등록된 이미지 파일을 가리킨다', () async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final registered = manifest.listAssets().toSet();
    final images = _filesIn('assets/images').intersection(registered);
    const data = PortfolioContent.data;
    final errors = <String>[];
    void check(String field, String value) {
      final error = imagePathError(value, images);
      if (error != null) errors.add('$field $error');
    }

    check('profileImage', data.profileImage);
    for (final project in data.projects) {
      check('projects 중 id가 "${project.id}"인 항목의 image', project.image);
    }
    if (errors.isNotEmpty) fail(errors.join('\n'));
  });

  test('C5 상대 경로로 연결한 이력서 PDF가 web/에 있다', () {
    final error = resumePathError(PortfolioContent.resumeUrl, _filesIn('web'));
    if (error != null) fail(error);
  });

  test('C6 실제 콘텐츠의 필수 화면 문구가 비어 있지 않다', () {
    final errors = labelErrors(PortfolioContent.data.labels);
    if (errors.isNotEmpty) {
      fail(
        'portfolio_content.dart의 labels를 확인해 주세요. '
        '예전 콘텐츠라면 최신 템플릿에서 labels 묶음과 data 안의 `labels: labels,` 줄을 가져오세요.\n'
        '${errors.join('\n')}',
      );
    }
  });
}
