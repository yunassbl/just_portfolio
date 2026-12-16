import 'package:just_portfolio/features/home/data/portfolio_data.dart';
import 'package:just_portfolio/features/home/presentation/widgets/portfolio_primitives.dart';

String? imagePathError(String raw, Set<String> images) {
  final path = raw.trim();
  if (path.isEmpty) return null;
  if (!path.startsWith('assets/images/') ||
      path.contains(r'\') ||
      path.split('/').contains('..')) {
    return '"$raw" 경로를 사용할 수 없습니다. 사진을 assets/images/ 안에 올리고 '
        'assets/images/파일이름으로 적어 주세요.';
  }
  if (!RegExp(r'\.(jpe?g|png|webp|gif)$').hasMatch(path.toLowerCase())) {
    return '"$raw" 형식을 지원하지 않습니다. jpg, jpeg, png, webp, gif 중 하나로 변환해 주세요.';
  }
  if (!images.contains(path)) {
    return '"$raw" 사진을 찾을 수 없습니다. assets/images/ 바로 아래에 파일을 올리고 '
        '대소문자까지 이름을 맞춰 주세요. 사진을 쓰지 않으면 빈 문자열로 두세요.';
  }
  return null;
}

String? resumePathError(String raw, Set<String> webFiles) {
  final uri = portfolioLinkUri(raw);
  if (uri == null || uri.hasScheme || uri.hasAuthority) return null;

  // Use decoded filenames without the URL query or fragment.
  final parts = uri.pathSegments;
  if (uri.hasAbsolutePath ||
      parts.any(
        (part) => part == '..' || part.contains('/') || part.contains(r'\'),
      )) {
    return 'resumeUrl "$raw" 경로를 사용할 수 없습니다. web/ 안에 PDF를 올리고 '
        '앞에 / 없이 상대 경로를 적어 주세요.';
  }
  final file = 'web/${parts.join('/')}';
  if (!webFiles.contains(file)) {
    return 'resumeUrl "$raw" 파일을 찾을 수 없습니다. "$file" 위치에 PDF를 올리고 '
        '대소문자까지 이름을 맞춰 주세요. 외부 주소라면 https://로 시작해 주세요.';
  }
  return null;
}

List<String> labelErrors(PortfolioLabels labels) {
  // Only the optional screen-reader suffix may be empty.
  final requiredLabels = {
    'viewProjects': labels.viewProjects,
    'contact': labels.contact,
    'caseStatus': labels.caseStatus,
    'casePlatform': labels.casePlatform,
    'caseRole': labels.caseRole,
    'caseProblem': labels.caseProblem,
    'caseAnalysis': labels.caseAnalysis,
    'caseDecision': labels.caseDecision,
    'caseImplementation': labels.caseImplementation,
    'caseValidation': labels.caseValidation,
    'caseResult': labels.caseResult,
    'projectRole': labels.projectRole,
    'projectTech': labels.projectTech,
    'githubLink': labels.githubLink,
    'demoLink': labels.demoLink,
    'storeLink': labels.storeLink,
    'categoryAll': labels.categoryAll,
    'categoryMobileApp': labels.categoryMobileApp,
    'categoryWeb': labels.categoryWeb,
    'categoryAutomation': labels.categoryAutomation,
    'categoryExperiment': labels.categoryExperiment,
    'profilePlaceholder': labels.profilePlaceholder,
    'projectPlaceholder': labels.projectPlaceholder,
    'noSections': labels.noSections,
    'noCapabilities': labels.noCapabilities,
    'noProjects': labels.noProjects,
    'noCategoryProjects': labels.noCategoryProjects,
  };
  return [
    for (final entry in requiredLabels.entries)
      if (entry.value.trim().isEmpty)
        'labels.${entry.key} 값 "${entry.value}"이 비어 있습니다. 화면에 표시할 문구를 적어 주세요.',
  ];
}
