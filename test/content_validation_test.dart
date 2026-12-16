import 'package:flutter_test/flutter_test.dart';
import 'package:just_portfolio/features/home/data/portfolio_data.dart';

import 'fixtures/portfolio_fixtures.dart';
import 'support/content_validation.dart';

void main() {
  group('사진 경로', () {
    const images = {
      'assets/images/me.jpg',
      'assets/images/A.JPEG',
      'assets/images/B.PNG',
      'assets/images/C.webp',
      'assets/images/D.gif',
    };

    test('사진을 생략하거나 지원 형식의 파일을 정확히 지정하면 통과한다', () {
      for (final path in ['', '   ', ...images]) {
        expect(imagePathError(' $path ', images), isNull, reason: path);
      }
    });

    for (final path in ['assets/images/gone.jpg', 'assets/images/Me.jpg']) {
      test('파일 이름이 일치하지 않으면 경로와 대소문자 안내를 표시한다 ($path)', () {
        expect(
          imagePathError(path, images),
          allOf(contains(path), contains('대소문자')),
        );
      });
    }

    test('목록에 있어도 지원하지 않는 형식은 거부한다', () {
      const path = 'assets/images/phone.HEIC';
      expect(
        imagePathError(path, {path}),
        allOf(contains(path), contains('jpg')),
      );
    });

    test('이미지 폴더 밖의 경로는 거부한다', () {
      for (final path in [
        'assets/me.jpg',
        'assets/images/../me.jpg',
        'assets/images2/me.jpg',
        'https://example.org/me.jpg',
      ]) {
        expect(
          imagePathError(path, {path}),
          allOf(contains(path), contains('assets/images/')),
        );
      }
    });
  });

  group('이력서 경로', () {
    const files = {'web/Resume.PDF', 'web/docs/My CV.pdf'};

    test('빈 값과 외부 링크에는 로컬 파일이 필요 없다', () {
      for (final path in [
        '',
        'https://example.org/Resume.PDF',
        'example.org',
      ]) {
        expect(resumePathError(path, const {}), isNull);
      }
    });

    test('대소문자를 유지하고 쿼리와 프래그먼트는 파일명에서 제외한다', () {
      expect(resumePathError('Resume.PDF', files), isNull);
      expect(resumePathError('docs/My%20CV.pdf?v=2#page=1', files), isNull);
    });

    for (final path in ['missing.pdf', 'resume.pdf', 'Docs/My CV.pdf']) {
      test('없는 PDF는 업로드할 위치를 표시한다 ($path)', () {
        expect(resumePathError(path, files), contains('web/$path'));
      });
    }

    test('사이트 하위 경로를 벗어나는 주소를 거부한다', () {
      for (final path in ['/Resume.PDF', '../Resume.PDF']) {
        expect(
          resumePathError(path, files),
          allOf(contains(path), contains('상대 경로')),
        );
      }
    });
  });

  group('화면 문구', () {
    test('기본 문구는 통과하고 필수 문구 27개에 placeholderSuffix가 포함되지 않는다', () {
      expect(labelErrors(fixtureLabels), isEmpty);
      final errors = labelErrors(const PortfolioLabels());
      expect(errors, hasLength(27));
      expect(errors.join(), isNot(contains('placeholderSuffix')));
    });

    test('공백만 있는 값과 누락된 이름을 지목한다', () {
      final errors = labelErrors(
        const PortfolioLabels(viewProjects: '  ', contact: 'Hello'),
      );
      expect(errors.join(), contains('labels.viewProjects 값 "  "'));
      expect(errors.join(), contains('labels.projectPlaceholder'));
      expect(errors.join(), isNot(contains('labels.contact')));
    });
  });
}
