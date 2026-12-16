# Just Portfolio

파일 하나만 고치면 내 포트폴리오 사이트가 되는 Flutter Web 템플릿이에요.

[![MIT 라이선스](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![CI 검사](https://github.com/yunassbl/just_portfolio/actions/workflows/portfolio.yml/badge.svg)](https://github.com/yunassbl/just_portfolio/actions/workflows/portfolio.yml)
[![Flutter 버전](https://img.shields.io/badge/Flutter-3.47.8-02569B?logo=flutter)](#내-컴퓨터에서-실행하기-선택)

[![라이브 데모 열기](https://img.shields.io/badge/Live%20Demo-FF8A3D?style=for-the-badge&logo=googlechrome&logoColor=white)](https://yunassbl.github.io/just_portfolio/)
[![템플릿으로 내 저장소 만들기](https://img.shields.io/badge/Use%20this%20template-2EA44F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yunassbl/just_portfolio/generate)

> Just Portfolio is a Flutter Web template for a one-page portfolio.<br />
> Edit one content file, and GitHub Actions tests, builds, and deploys it to GitHub Pages.<br />
> The interface is in Korean. Released under the [MIT license](LICENSE).

## 대표 화면

<img alt="왼쪽에 섹션 메뉴, 가운데에 이름·직무·한 줄 소개·이동 버튼, 오른쪽에 메타 정보가 있는 데스크톱 첫 화면" src="docs/images/preview-desktop.png" width="1440" />

<img alt="위쪽에 현재 섹션 헤더가 있고 이름·직무·소개·버튼이 세로로 쌓인 휴대폰 첫 화면" src="docs/images/preview-mobile.png" width="390" />

## 이게 뭐예요?

어두운 배경, 넓은 여백, 스크롤하면 살며시 떠오르는 전환. 이런 분위기의 한 페이지짜리 포트폴리오를 바로 쓸 수 있게 만든 템플릿이에요.

화면에 보이는 **이름을 입력하세요**, **섹션 1** 같은 글자는 일부러 비워 둔 자리예요. 그 자리에 내 이름과 프로젝트를 넣으면 끝이에요.
기본 문구와 프로젝트는 모두 작성 안내용 예시이고, 실제 인물의 이력이나 성과가 아니에요.

- **코드를 잘 몰라도 돼요.** 글자만 바꾸면 되고, GitHub 웹에서 고쳐도 자동으로 검사하고 배포해요.
- **화면 크기에 맞춰 바뀌어요.** 넓은 화면(1000px 이상)에선 왼쪽 메뉴, 좁은 화면에선 위쪽 헤더로 보여요.
- **섹션을 빼거나 순서를 바꿔도 돼요.** 메뉴와 번호가 알아서 맞춰져요.
- **실수하면 배포 전에 막아줘요.** 같은 ID를 두 번 쓰는 식의 실수는 자동 검사에서 걸러져요.

## 섹션 구성

기본으로 섹션 7개가 아래 순서로 들어 있어요. 메뉴 이름은 `섹션 1`~`섹션 7`이고, 원하는 이름으로 바꿀 수 있어요.

| 순서 | 섹션 ID        | 보여주는 내용                                  | 고칠 값                                                    |
| ---- | -------------- | ---------------------------------------------- | ---------------------------------------------------------- |
| 1    | `intro`        | 이름, 직무, 한 줄 소개, 이동 버튼, 메타 정보   | `name`, `role`, `tagline`, `heroDescription`, `introMeta`  |
| 2    | `about`        | 프로필 사진과 자기소개 문단                    | `profileImage`, `aboutParagraphs`                          |
| 3    | `capabilities` | 역량 목록. 마우스를 올리거나 누르면 상세 카드  | `capabilities`                                             |
| 4    | `caseStudies`  | 문제부터 결과까지 단계별로 적는 대표 사례 카드 | `caseStudies`                                              |
| 5    | `projects`     | 카테고리 필터, 프로젝트 목록과 상세(사진 포함) | `projects`                                                 |
| 6    | `stack`        | 분야별 기술·도구                               | `techStackGroups`                                          |
| 7    | `contact`      | 마지막 인사, 연락처, 크레딧                    | `contactMessage`, `contacts`, `creditLine1`, `creditLine2` |

<table>
  <tr>
    <td><img alt="예시 프로필 그림과 자기소개 문단 세 줄이 있는 소개 섹션" src="docs/images/section-about.png" width="380" /><br /><b>2. 소개</b> <code>about</code></td>
    <td><img alt="왼쪽 역량 목록과 오른쪽 선택한 역량의 상세 카드가 있는 역량 섹션" src="docs/images/section-capabilities.png" width="380" /><br /><b>3. 역량</b> <code>capabilities</code></td>
  </tr>
  <tr>
    <td><img alt="상태·플랫폼·역할과 문제부터 결과까지 적는 대표 사례 카드" src="docs/images/section-case-studies.png" width="380" /><br /><b>4. 대표 사례</b> <code>caseStudies</code></td>
    <td><img alt="카테고리 필터, 프로젝트 목록, 예시 그림이 들어간 선택한 프로젝트 상세 패널이 있는 프로젝트 섹션" src="docs/images/section-projects.png" width="380" /><br /><b>5. 프로젝트</b> <code>projects</code></td>
  </tr>
  <tr>
    <td><img alt="분야 이름과 기술 목록이 줄마다 있는 기술·도구 섹션" src="docs/images/section-stack.png" width="380" /><br /><b>6. 기술·도구</b> <code>stack</code></td>
    <td><img alt="마지막 인사 문장, 이메일·전화번호·GitHub·웹사이트 목록, 크레딧이 있는 연락처 섹션" src="docs/images/section-contact.png" width="380" /><br /><b>7. 연락처</b> <code>contact</code></td>
  </tr>
</table>

## 3단계로 내 포트폴리오 만들기

Flutter를 설치하지 않아도 돼요. GitHub 웹에서 전부 할 수 있어요.

### 1단계. 내 저장소 만들기

위의 **Use this template** 버튼을 누르고 **Create a new repository**를 골라요.

저장소 이름에 따라 사이트 주소가 정해져요. 경로는 자동으로 맞춰지니까 따로 설정할 건 없어요.

| 저장소 이름            | 사이트 주소                            |
| ---------------------- | -------------------------------------- |
| `my-portfolio`         | `https://내아이디.github.io/my-portfolio/` |
| `내아이디.github.io`   | `https://내아이디.github.io/`          |

공개 범위는 **Public**으로 만들어요. GitHub Free에서는 비공개 저장소에 Pages를 쓸 수 없어요.

### 2단계. Pages 켜기 (처음 한 번만)

1. 내 저장소의 **Settings → Pages → Build and deployment → Source**에서 **GitHub Actions**를 골라요.
2. **Actions** 탭 → 왼쪽 목록의 **Portfolio CI and Pages** → **Run workflow** → 브랜치 `main` → **Run workflow**를 눌러요.
3. 초록 체크가 뜨면 배포 끝이에요. 사이트 주소는 **Settings → Pages** 맨 위나 실행 결과의 `Deploy Pages` 단계에서 볼 수 있어요.

> 저장소를 만들면 Actions가 바로 한 번 돌아요. 아직 Pages를 켜기 전이라 배포는 건너뛰고, 초록 체크와 함께 실행 요약에 **GitHub Pages 배포를 건너뛰었어요** 안내가 나와요. 위 1·2번을 하면 배포돼요.

### 3단계. 내 정보로 바꾸기

[`lib/features/home/data/portfolio_content.dart`](lib/features/home/data/portfolio_content.dart)를 열고 연필 모양 **Edit this file** 버튼을 눌러요. 맨 위 값부터 바꿔요.

```dart
static const name = '이름을 입력하세요';
static const role = '직무를 입력하세요';
static const email = 'example@example.com';
static const phone = '000-0000-0000';
static const location = '활동 지역을 입력하세요';
static const githubUrl = 'https://github.com/your-username';
static const websiteUrl = 'https://example.com';
static const resumeUrl = '';
```

다 바꿨으면 **Commit changes**를 눌러요. Actions가 알아서 검사 → 빌드 → 배포를 해요. 몇 분 뒤 사이트를 새로고침하면 바뀌어 있어요.

> 따옴표 `' '` 안의 글자만 바꾸고 `static const`, `=`, `;`는 그대로 둬요.

## 내용 자세히 바꾸기

모든 내용은 [`portfolio_content.dart`](lib/features/home/data/portfolio_content.dart) 한 파일에 있어요.

### 기본 정보와 연락처

- 이름과 직무는 첫 화면과 메뉴에 들어가요. 이메일과 전화번호는 연락처 섹션에 들어가요.
- 전화번호는 국가번호를 넣어도 돼요. 예시처럼 0으로만 된 번호는 눌러도 전화가 연결되지 않아요.
- 안 쓰는 연락처는 값을 빈 문자열 `''`로 두면 화면에서 사라져요.
- 이력서(`resumeUrl`)는 외부 주소를 넣거나 저장소에 PDF를 올려서 연결해요. [이력서 링크를 걸고 싶어요](#이력서-링크를-걸고-싶어요)를 봐요.
- 연락처 섹션 위의 인사 문장은 `contactMessage`예요. 그중 주황으로 강조할 부분을 `contactMessageAccent`에 문장 속 글자 그대로 적어요. 처음 나오는 한 곳만 강조되고, 빈 문자열 `''`로 두거나 문장에 없는 글자를 넣으면 전체가 흰색이에요.

### 나머지 내용

| 화면 영역            | 고칠 값                                                                |
| -------------------- | ---------------------------------------------------------------------- |
| 첫 화면 문구         | `tagline`, `heroDescription`, `introMeta`                              |
| 자기소개             | `aboutParagraphs`                                                      |
| 프로필 사진          | `profileImage` ([내 사진 넣기](#내-사진-넣기))                         |
| 역량                 | `capabilities`                                                         |
| 대표 사례            | `caseStudies`                                                          |
| 프로젝트             | `projects` (사진은 각 프로젝트의 `image`)                              |
| 기술·도구            | `techStackGroups`                                                      |
| 마지막 인사와 크레딧 | `contactMessage`, `contactMessageAccent`, `creditLine1`, `creditLine2` |
| 버튼과 항목 이름     | `labels`                                                               |

### 프로젝트

- 프로젝트마다 `id`를 다르게 써요. 같은 `id`가 두 번 있으면 자동 검사에서 막혀요.
- `category`는 아래 넷 중 하나를 골라요. 프로젝트 섹션의 필터 버튼과 연결돼요.

  | 값                             | 필터 이름 |
  | ------------------------------ | --------- |
  | `ProjectCategory.mobileApp`    | 앱        |
  | `ProjectCategory.web`          | 웹        |
  | `ProjectCategory.automation`   | 자동화    |
  | `ProjectCategory.experiment`   | 기타      |

  필터와 목록에 보이는 이름은 [`labels`](#버튼과-항목-이름)에서 바꿔요. `ProjectCategory.web` 같은 값은 필터와 연결돼 있어서 그대로 둬요.

- `githubUrl`, `demoUrl`, `storeUrl` 중 빈 문자열 `''`로 둔 링크는 표시하지 않아요.
- `image`는 프로젝트 사진 경로예요. 아래 [내 사진 넣기](#내-사진-넣기)를 봐요.
- 프로젝트가 하나도 없거나 고른 카테고리가 비어 있어도 안내 문구가 나와요.

### 내 사진 넣기

처음에는 주황색 **예시 이미지** 표시가 붙은 그림이 프로필과 프로젝트에 들어 있어요. 내 사진으로 바꾸는 방법이에요.

1. 저장소에서 `assets/images` 폴더로 들어가 **Add file → Upload files**로 사진을 올려요.
2. `portfolio_content.dart`에서 경로를 내 파일 이름으로 바꿔요. 프로필은 파일 위쪽의 `profileImage`, 프로젝트는 각 `ProjectItem`의 `image`예요.

   ```dart
   static const profileImage = 'assets/images/me.jpg';
   ```

   ```dart
   ProjectItem(
     id: 'project-1',
     title: '프로젝트 1',
     image: 'assets/images/my-app.jpg',
   ```

3. **Commit changes**를 누르면 Actions가 다시 배포해요.

- 경로는 `assets/images/파일이름`으로 적고, 대소문자까지 올린 파일 이름과 똑같이 써요. 사진은 `assets/images` 안에 폴더를 더 만들지 말고 바로 올려요.
- 파일 이름은 영어 소문자, 숫자, `-`로 지어요. 한글 이름은 맥에서 올리면 똑같아 보여도 다른 글자로 저장돼서 못 찾을 수 있어요.
- jpg, jpeg, png, webp, gif 파일만 돼요. 아이폰 사진(HEIC)은 JPEG로 바꿔서 올려요.
- 사진을 안 쓸 곳은 `''`로 비워요. 사진 칸과 그 여백이 통째로 사라져요.
- 프로필은 360×440(세로로 긴 9:11), 프로젝트는 1440×600(가로로 긴 12:5) 비율이면 거의 안 잘려요. 비율이 다르면 칸에 맞게 잘려요. 프로젝트 사진은 왼쪽 위를 더 남기고 잘라요. 휴대폰에서는 프로젝트 칸이 더 좁아서 오른쪽이 조금 더 잘려요.
- 처음 열 때 받는 양이 늘지 않게 한 장에 200KB 이하 JPEG을 추천해요. 예시 그림은 10~50KB예요.
- 경로가 틀렸거나 파일이 없거나 형식이 안 맞으면 Actions의 Test 단계에서 배포를 막고 고칠 값을 알려 줘요. [Actions에 빨간 X가 떴어요](#actions에-빨간-x가-떴어요)를 봐요.
- 검사를 통과했는데도 화면에서 사진을 못 불러오면 그 칸에 `PROFILE IMAGE`·`PROJECT IMAGE` 자리 표시가 나와요. 이 글자는 [`labels`](#버튼과-항목-이름)의 `profilePlaceholder`·`projectPlaceholder`에서 바꿔요.
- 예시 그림을 다 바꿨으면 `sample-`로 시작하는 파일은 지워도 돼요. `.gitkeep`은 꼭 남겨요. 폴더가 통째로 사라지면 Actions의 Analyze 단계가 실패해요.
- `https://`로 시작하는 외부 이미지 주소는 쓸 수 없어요. 저장소에 올린 파일만 써요. 적으면 Test 단계에서 막아요.
- 화면 읽기 프로그램은 프로필 사진을 `name`으로, 프로젝트 사진을 프로젝트 제목으로 읽어요.

### 섹션 이름과 순서

같은 파일의 `sections` 목록을 고쳐요. `id`는 섹션 종류이고, `label`은 메뉴와 본문 제목이에요.

```dart
static const List<SectionIndexItem> sections = [
  SectionIndexItem(id: PortfolioSection.intro, label: '시작'),
  SectionIndexItem(id: PortfolioSection.about, label: '소개'),
  SectionIndexItem(id: PortfolioSection.projects, label: '프로젝트'),
  SectionIndexItem(id: PortfolioSection.contact, label: '연락처'),
];
```

- 항목을 지우거나 순서를 바꾸면 메뉴, 본문, 번호가 같이 바뀌어요.
- 각 `id`는 한 번만 써요.
- 프로젝트(`projects`)나 연락처(`contact`) 섹션을 빼면 첫 화면의 해당 이동 버튼도 숨겨져요.
- 데스크톱과 모바일 모두 자유롭게 스크롤해요. 섹션 높이를 화면에 고정하지 않아요.

### 버튼과 항목 이름

첫 화면 버튼, 대표 사례와 프로젝트의 항목 이름, 카테고리 이름, 내용이 없을 때 나오는 안내 문구는 같은 파일 아래쪽 `labels`에서 바꿔요. 화면 코드는 안 고쳐도 돼요.

```dart
static const labels = PortfolioLabels(
  // 첫 화면 버튼
  viewProjects: '프로젝트 보기',
  contact: '연락하기',
  // ...
);
```

| 화면 위치                     | 값                                                                                                  |
| ----------------------------- | --------------------------------------------------------------------------------------------------- |
| 첫 화면 버튼                  | `viewProjects`, `contact`                                                                           |
| 대표 사례 정보 (STATUS 등)    | `caseStatus`, `casePlatform`, `caseRole`                                                            |
| 대표 사례 본문 제목 (문제 등) | `caseProblem`, `caseAnalysis`, `caseDecision`, `caseImplementation`, `caseValidation`, `caseResult` |
| 프로젝트 상세 (ROLE·TECH)     | `projectRole`, `projectTech`                                                                        |
| 프로젝트 링크 (GitHub 등)     | `githubLink`, `demoLink`, `storeLink`                                                               |
| 카테고리 필터와 목록          | `categoryAll`, `categoryMobileApp`, `categoryWeb`, `categoryAutomation`, `categoryExperiment`       |
| 사진을 못 불러올 때 자리 표시 | `profilePlaceholder`, `projectPlaceholder`                                                          |
| 화면 읽기 프로그램용 덧말     | `placeholderSuffix` (자리 표시 뒤에 붙여 읽어요)                                                    |
| 내용이 없을 때                | `noSections`, `noCapabilities`, `noProjects`, `noCategoryProjects`                                  |

- 따옴표 안 글자만 바꾸고 `viewProjects:` 같은 왼쪽 이름은 그대로 둬요.
- 대표 사례의 `caseRole`과 프로젝트의 `projectRole`은 따로 있어서 다르게 써도 돼요.
- `placeholderSuffix` 말고는 빈 문자열 `''`로 둘 수 없어요. 비어 있으면 화면에 빈칸이 생기니까 Test 단계에서 막아요.
- 이 기능이 생기기 전에 만든 콘텐츠 파일을 지금 템플릿에 옮기면 `labels`가 없어서 Test 단계에서 막혀요. 이 템플릿의 `labels` 묶음과 `data` 안의 `labels: labels,` 줄을 내 콘텐츠 파일에 같이 옮겨 와요.

### 문장 쓸 때 팁

- 글자는 작은따옴표 `'...'` 안에 써요. 문장 안에 작은따옴표를 넣고 싶으면 `\'`처럼 앞에 `\`를 붙여요.
- 줄을 바꾸고 싶으면 `\n`을 넣어요. `heroDescription` 예시를 참고해요.
- 한글은 화면 폭이 좁아도 단어 중간이 아니라 띄어쓰기에서 줄이 바뀌어요. 그래서 평소처럼 띄어쓰기만 잘 하면 돼요. 한 줄보다 긴 단어나 띄어쓰기 없이 길게 붙여 쓴 글만 중간에서 끊겨요.
- 목록의 항목 사이 쉼표 `,`는 지우지 않아요.

### 색과 글씨

색과 기본 글씨 스타일은 [`app_theme.dart`](lib/app/theme/app_theme.dart)에서 바꿔요. 포인트 색인 `primary`(기본 주황 `#FF8A3D`)만 바꿔도 분위기가 꽤 달라져요.

### 웹 제목, 설명, 아이콘

- 앱 안의 제목은 콘텐츠 파일의 `siteTitle`에서 바꿔요.
- [`web/index.html`](web/index.html)에서 페이지 제목, 설명, 언어, 모바일 표시 이름을 바꿔요.
- [`web/manifest.json`](web/manifest.json)에서 앱 이름, 설명, 아이콘, 테마 색을 바꿔요.
- 기본 아이콘은 Flutter 기본 아이콘이에요. 공개 전에 내 아이콘으로 바꾸는 걸 추천해요.

### 링크 미리보기 (카카오톡·슬랙·링크드인)

사이트 링크를 메신저나 SNS에 붙였을 때 나오는 제목·설명·이미지는 [`web/index.html`](web/index.html)의 Open Graph 태그로 정해요. 기본으로는 들어 있지 않아서, 원하면 직접 넣어요.

1. 미리보기 이미지를 만들어 `web/og-image.png`로 올려요. 크기는 1200×630을 많이 써요.
2. `web/index.html`에서 `<meta name="theme-color" ...>` 줄 아래에 아래 태그를 붙여 넣고, 주소와 문구를 내 것으로 바꿔요. 주소는 1단계 표의 사이트 주소예요.

```html
<meta property="og:type" content="website">
<meta property="og:title" content="홍길동 포트폴리오">
<meta property="og:description" content="한 줄 소개를 적어요.">
<meta property="og:url" content="https://내아이디.github.io/my-portfolio/">
<meta property="og:image" content="https://내아이디.github.io/my-portfolio/og-image.png">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
```

- 주소는 `https://`부터 끝까지 다 적어요. `og-image.png`처럼 짧게 쓰면 미리보기에서 이미지를 못 찾아요.
- 미리보기는 앱을 실행하지 않고 이 HTML만 읽어요. 그래서 `portfolio_content.dart`에 적은 이름이 아니라 여기 적은 글이 보여요.
- 배포한 뒤 브라우저에서 `og:image` 주소를 열어 이미지가 뜨는지 확인해요.
- 카카오톡은 미리보기를 한동안 저장해 둬요. 바꿨는데 예전 미리보기가 보이면 [Kakao Developers 도구](https://developers.kakao.com/docs/tool/common)의 카카오톡 URL 메타정보 관리에서 캐시를 초기화해요. 이미지는 더 오래 저장되니까 이미지를 바꿀 땐 파일 이름도 바꾸는 게 확실해요 (예: `og-image-2.png`).

### 처음 열 때 나오는 로딩 화면

처음 열면 앱과 한글 글꼴이 준비될 때까지 사이트 배경색 화면 가운데에 주황 선이 움직여요. 한글 글꼴이 늦게 도착해서 글자가 잠깐 네모(☒)로 보이는 걸 가려 주는 화면이에요.

- 색은 [`web/index.html`](web/index.html) 위쪽 `<style>`에서 바꿔요. 배경 `#080808`은 `html, body`와 `#startup` 두 곳에 있고, 선 바탕은 `#2b2926`, 움직이는 조각은 `#ff8a3d`예요.
- [`app_theme.dart`](lib/app/theme/app_theme.dart)의 `background`·`border`·`primary`를 바꿨다면 여기 배경·선 바탕·움직이는 조각도 같은 값으로 맞춰요. 배경이 다르면 로딩 화면이 걷힐 때 색이 휙 바뀌어 보여요.
- 글꼴을 끝내 못 받아도 첫 화면이 뜨고 약 3초 뒤에는 걷혀요. 앱이 아예 안 뜨면 약 10초 뒤에 걷혀요.
- 그 아래 `<script>`와 `viewport` 줄은 앱 코드(`lib/app/startup*.dart`)와 맞물려 있어서 그대로 두는 걸 추천해요.

## 자동 검사와 배포

[`.github/workflows/portfolio.yml`](.github/workflows/portfolio.yml)이 검사와 배포를 맡아요.

| 상황                      | 하는 일                                                                       |
| ------------------------- | ----------------------------------------------------------------------------- |
| `main` 대상 PR            | SDK 확인, 경로 검사, 의존성 설치, 분석, 테스트, 웹 빌드. 배포는 안 해요.      |
| 공개 저장소의 `main` push | 검증이 전부 성공하면 Pages에 배포해요.                                        |
| 비공개 저장소             | 검증만 하고 배포 산출물 업로드와 Pages 배포는 건너뛰어요.                     |
| Actions에서 수동 실행     | 고른 브랜치를 검증해요. 공개 저장소의 `main`을 고르면 성공 후 배포까지 해요.  |

- 분석, 테스트, 빌드 중 하나라도 실패하면 새 버전을 배포하지 않아요. 이전에 배포된 사이트가 그대로 남아요.
- 섹션·프로젝트 ID 중복, 없는 사진·이력서 파일, 빈 `labels` 값 같은 잘못된 콘텐츠 설정도 테스트 단계에서 막아요.
- 배포는 `main` 브랜치에서만 해요.
- 배포하기 전에 저장소의 Pages 설정을 확인해요. Source가 **GitHub Actions**일 때만 배포하고, 아직 Pages를 안 켰거나 브랜치 방식이면 배포를 건너뛴 채 초록으로 끝내면서 실행 요약에 설정 방법을 남겨요. Pages 설정을 읽지 못하면(권한·서버 오류) 빨간 X로 알려 줘요.
- 배포 job에만 Pages 쓰기와 ID 토큰 권한을 줘요. 검증 job은 저장소 읽기와 Pages 설정 읽기만 해요. 개인 액세스 토큰은 필요 없어요.
- 배포 경로는 [`.github/scripts/base_href.sh`](.github/scripts/base_href.sh)가 저장소 이름으로 계산해요. 일반 저장소는 `/저장소이름/`, `아이디.github.io` 저장소는 `/`예요.
- 이 자동 계산은 기본 `github.io` 주소용이에요. 별도 도메인을 연결할 때는 도메인과 base 경로 설정을 따로 확인해요.
- 비공개 저장소의 Actions 실행은 계정의 사용량 한도와 정책을 따라요.

## 내 컴퓨터에서 실행하기 (선택)

검증된 버전은 **Flutter 3.47.8 stable / Dart 3.13.7**이고, 자동 검사도 같은 버전을 써요.
`pubspec.lock` 기준 최소 조건은 Flutter 3.44.0 이상, Dart 3.13.0 이상이에요. 같은 결과를 보려면 검증된 버전을 추천해요.

| 명령어                         | 언제 쓰나요                                   |
| ------------------------------ | --------------------------------------------- |
| `flutter pub get`              | 처음 한 번, 의존성을 받아요.                  |
| `flutter run -d chrome`        | 고친 내용을 크롬에서 바로 봐요.               |
| `flutter analyze`              | 코드 문법과 규칙을 검사해요.                  |
| `flutter test`                 | 자동 테스트를 돌려요.                         |
| `flutter build web --release`  | 배포할 파일을 `build/web`에 만들어요.         |

하위 경로에 직접 배포할 때는 경로를 지정해요. 루트 주소는 기본 빌드를 쓰면 돼요.

```sh
flutter build web --release --base-href /REPOSITORY_NAME/
```

배포할 대상은 `build/web`이에요. 소스 폴더를 그대로 Pages에 올리면 Flutter 앱이 실행되지 않아요.

### 테스트는 이렇게 나뉘어 있어요

- 기능 테스트는 [`test/fixtures/portfolio_fixtures.dart`](test/fixtures/portfolio_fixtures.dart)의 고정 데이터를 써요. 그래서 내 콘텐츠를 고쳐도 테스트 데이터는 안 고쳐도 돼요.
- [`test/portfolio_content_test.dart`](test/portfolio_content_test.dart)는 실제 콘텐츠의 섹션·프로젝트 ID 중복과 모바일·데스크톱 화면 오류를 검사해요.
  - 사진 경로가 `assets/images`의 실제 파일과 대소문자까지 같은지, 이력서 PDF를 상대 경로로 적었다면 `web`에 그 파일이 있는지, `labels`에 빈 값이 없는지도 봐요.
  - 맥은 보통 파일 이름의 대소문자를 구분하지 않아서 내 컴퓨터에서는 틀린 이름도 열릴 수 있어요. 이 검사는 폴더의 실제 파일 이름과 그대로 비교해서, 내 컴퓨터에서 돌려도 GitHub Pages와 같은 결과가 나와요.
  - 판정 규칙은 [`test/support/content_validation.dart`](test/support/content_validation.dart)에 있고, 규칙이 맞게 막는지는 [`test/content_validation_test.dart`](test/content_validation_test.dart)가 확인해요.
- 안 쓰는 연락처나 프로젝트를 비우고 섹션을 지우거나 순서를 바꾸는 건 괜찮아요. ID만 겹치지 않게 해요.
- [`test/label_source_test.dart`](test/label_source_test.dart)는 화면 코드(`lib/features/home`)에 글자가 직접 들어가면 막아요. 화면에 보이는 글은 모두 콘텐츠 파일에서 오게 하려는 검사예요. 콘텐츠 파일만 고칠 때는 신경 안 써도 돼요. 화면 코드를 직접 고쳐서 글자를 넣었고 이 검사가 필요 없다면 이 파일을 지워도 돼요.
- [`test/web/startup.js`](test/web/startup.js)는 로딩 화면의 시간 규칙을 확인하는 브라우저 검사예요. `flutter test`와 Actions에서는 돌지 않아요. `web/index.html`의 로딩 화면 스크립트를 고쳤을 때만 파일 맨 위 주석대로 직접 돌려요.

### SDK와 Actions 버전을 바꿀 때

워크플로의 `FLUTTER_VERSION`, `DART_VERSION`과 이 문서의 검증 버전을 같이 바꾸고, 테스트와 빌드를 다시 확인해요.
워크플로에서 쓰는 Actions는 커밋 SHA로 고정돼 있어요. 올릴 때는 해당 릴리스의 변경 내용도 확인해요.

## 글꼴

기본 영문 글꼴은 Flutter Web의 Roboto이고, 한글처럼 Roboto에 없는 글자는 렌더러가 자동으로 대체 글꼴을 써요.
Pretendard나 Inter 파일을 기본으로 넣거나 별도 웹폰트 CSS를 불러오지 않아요.
그렇다고 기본·대체 글꼴의 네트워크 요청까지 없어지는 건 아니에요. 처음 보여주는 글자와 캐시 상태에 따라 요청량이 달라질 수 있어요.
`web/index.html`의 `fonts.gstatic.com` preconnect는 이 기본·대체 글꼴 요청을 위한 설정이에요.

<details>
<summary><b>선택: Pretendard 쓰기</b></summary>

원할 때만 [Pretendard 공식 배포본](https://github.com/orioncactus/pretendard/releases)에서 일반 Pretendard의 원본 OTF 파일과 라이선스를 받아 등록해요.
Pretendard Std는 한글용 버전이 아니에요. 아래 경로는 등록 예시이고, 실제 폰트 파일은 이 템플릿에 들어 있지 않아요.

```text
assets/fonts/Pretendard-Regular.otf
assets/fonts/Pretendard-Medium.otf
assets/fonts/Pretendard-SemiBold.otf
assets/fonts/Pretendard-Bold.otf
assets/fonts/Pretendard-LICENSE.txt
```

폰트와 같이 받은 라이선스 전문을 `Pretendard-LICENSE.txt`로 보존하고, 기존 `pubspec.yaml`의 `flutter:` 항목에 합쳐서 등록해요.
루트의 MIT `LICENSE`를 폰트 라이선스로 덮어쓰거나 `flutter:` 항목을 하나 더 만들지 않아요. `assets:`도 이미 있는 목록에 한 줄 추가해요. 하나 더 만들면 `Duplicate mapping key` 오류로 빌드가 멈춰요.

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/fonts/Pretendard-LICENSE.txt
  fonts:
    - family: Pretendard
      fonts:
        - asset: assets/fonts/Pretendard-Regular.otf
          weight: 400
        - asset: assets/fonts/Pretendard-Medium.otf
          weight: 500
        - asset: assets/fonts/Pretendard-SemiBold.otf
          weight: 600
        - asset: assets/fonts/Pretendard-Bold.otf
          weight: 700
```

그다음 `AppTheme.dark()`의 `ThemeData`에서 `fontFamily: 'Roboto'`를 `fontFamily: 'Pretendard'`로 바꿔요.
폰트·라이선스 파일과 pubspec·테마 변경을 같이 커밋하면 Actions가 다시 검사하고 빌드해요. 로컬에서 작업할 때는 `flutter pub get`도 실행해요.
HTML에 CSS 링크만 추가해서는 Flutter CanvasKit 글꼴이 바뀌지 않아요.

예시는 지금 쓰는 400/500/600/700 굵기예요. 일부 굵기를 빼면 표시가 달라질 수 있으니 직접 확인해요.
원본 파일의 라이선스 조건을 따르고, 적용한 뒤에는 데스크톱·모바일에서 글꼴, 굵기, 줄바꿈, 첫 화면 로딩을 확인해요.
번들 크기만 보고 로딩 시간이 몇 배 늘어난다고 단정할 수는 없어요. 브라우저가 실제로 받은 바이트와 표시 시간을 따로 재야 해요.

</details>

## 폴더 구조

```text
lib/
  main.dart                      앱 시작
  app/
    app.dart                     앱 설정과 콘텐츠 연결
    startup*.dart                첫 로딩 화면과 앱 연결
    theme/app_theme.dart         색과 글씨 스타일
  features/home/
    data/
      portfolio_content.dart     내 정보는 여기만 고치면 돼요
      portfolio_data.dart        데이터 모양, 섹션 ID, 프로젝트 카테고리
    presentation/
      pages/                     전체 페이지 (메뉴와 스크롤)
      sections/                  섹션 7개 화면
      widgets/                   메뉴, 스크롤 등장 효과 같은 공용 부품
assets/images/                   프로필·프로젝트 사진 (예시 그림 포함)
test/                            자동 테스트
web/                             웹 제목, 설명, 아이콘, 첫 로딩 화면
.github/                         자동 검사·배포 설정
docs/images/                     이 문서의 스크린샷
```

## 자주 묻는 질문

### Actions에 빨간 X가 떴어요.

실패한 실행을 눌러서 빨간 단계의 로그를 봐요. 실패하면 배포를 안 하니까 이전 사이트는 그대로 있어요.

- **Analyze 단계 실패**: 따옴표나 쉼표가 빠졌을 가능성이 커요. 마지막으로 고친 줄부터 확인해요.
  - 로그에 `asset_directory_does_not_exist`가 보이면 `assets/images` 폴더가 지워진 거예요. **Add file → Create new file**에서 파일 이름을 `assets/images/.gitkeep`으로 적고 빈 파일로 커밋해요.
  - 로그에 `The named parameter 'profileImage' isn't defined`(또는 `'projectImage'`)가 보이면 예전 콘텐츠 파일이에요. `labels` 안의 `profileImage:`·`projectImage:`를 `profilePlaceholder:`·`projectPlaceholder:`로 바꿔요. 파일 위쪽의 `static const profileImage`와 `data` 안의 `profileImage: profileImage,`는 사진 경로라서 그대로 둬요.
- **Test 단계 실패**: 콘텐츠 검사에 걸리면 로그에 고칠 값과 방법이 한국어로 나와요. 섹션이나 프로젝트 `id`가 겹쳐도 여기서 막혀요.
  - `사진을 찾을 수 없습니다`: 경로와 파일 이름을 대소문자까지 맞추고, 사진이 `assets/images` 바로 아래에 있는지 봐요. 이름이 똑같아 보이면 한글 파일 이름일 수 있어요. 영어 이름으로 바꿔 다시 올려요. 사진이 전부 이 메시지로 막히면 `pubspec.yaml`의 `assets:` 목록에 `- assets/images/` 줄이 있는지 봐요.
  - `형식을 지원하지 않습니다`: jpg, png, webp, gif 중 하나로 바꿔서 올려요. 아이폰 사진(HEIC)이 여기에 걸려요.
  - `경로를 사용할 수 없습니다`: 사진은 `assets/images/파일이름`으로 적어요. 이력서는 `web`에 올린 파일 이름을 앞에 `/` 없이 적어요.
  - `resumeUrl ... 파일을 찾을 수 없습니다`: 메시지에 나온 위치(`web/...`)에 PDF가 대소문자까지 같은 이름으로 있는지 봐요. 외부 주소라면 `https://`부터 적어요.
  - `labels를 확인해 주세요`: 로그에 나온 `labels.이름`에 화면에 보일 글자를 채워요. 예전 콘텐츠 파일이라 `labels`가 통째로 없으면 [버튼과 항목 이름](#버튼과-항목-이름) 맨 아래 안내대로 옮겨 와요.
  - 로그에 `화면 문구는 portfolio_content.dart에서 전달하세요`가 보이면 화면 코드(`lib/features/home`)에 글자를 직접 넣은 거예요. 아래 [테스트는 이렇게 나뉘어 있어요](#테스트는-이렇게-나뉘어-있어요)를 봐요.
  - 로그에 `Shell subprocess crashed`가 보이면 내 수정 때문이 아니라 GitHub 실행 환경에서 테스트 프로그램이 갑자기 꺼진 걸 수 있어요. 실행 페이지 오른쪽 위 **Re-run jobs** → **Re-run failed jobs**로 다시 돌려 봐요. 다시 해도 같으면 이슈로 알려 주세요.
- **Check Pages publishing source 단계 실패**: Pages 설정을 읽지 못한 경우예요. 잠시 뒤 **Re-run jobs**로 다시 돌려 보고, 계속되면 이슈로 알려 주세요.
- **Deploy Pages 단계 실패**: 잠시 뒤 **Re-run jobs**로 다시 돌려 봐요. 계속되면 이슈로 알려 주세요.

### 사이트가 안 열리거나 안 바뀌었어요.

- Actions 실행에서 `Deploy Pages`가 초록 체크인지 확인해요. 회색(건너뜀)이면 실행 요약의 **GitHub Pages 배포를 건너뛰었어요** 안내대로 Pages를 켜고 다시 실행해요.
- 주소 끝의 `/저장소이름/`이 맞는지 확인해요.
- 배포가 끝나고 조금 기다렸다가 새로고침해요.

### 버튼 이름이나 카테고리 이름도 바꾸고 싶어요.

콘텐츠 파일의 `labels`에서 바꿔요. 첫 화면 버튼, 대표 사례·프로젝트의 항목 이름, 카테고리 이름, 빈 상태 안내 문구가 다 거기 있어요. 어떤 값이 어디에 나오는지는 [버튼과 항목 이름](#버튼과-항목-이름)에 정리해 뒀어요.

### 프로필이나 프로젝트 사진을 넣고 싶어요.

`assets/images`에 사진을 올리고 콘텐츠 파일에 경로를 적으면 돼요. 화면 코드는 안 고쳐도 돼요. 자세한 건 [내 사진 넣기](#내-사진-넣기)를 봐요.

### 이력서 링크를 걸고 싶어요.

`resumeUrl`에 적어요. 비워 두면 연락처에서 숨겨져요. 방법은 두 가지예요.

- **외부 주소**: 구글 드라이브처럼 다른 곳에 올린 파일의 `https://` 주소를 그대로 넣어요.
- **저장소에 PDF 올리기**: `web` 폴더에서 **Add file → Upload files**로 PDF를 올리고, `resumeUrl`에는 파일 이름만 적어요.

  ```dart
  static const resumeUrl = 'resume.pdf';
  ```

  `web/resume.pdf`를 올렸다면 사이트 주소 뒤에 붙어서 `https://아이디.github.io/저장소이름/resume.pdf`로 열려요.
  - 앞에 `/`를 붙이지 않아요. 붙이면 저장소 이름이 빠진 주소로 갈 수 있어서 Test 단계에서 막아요.
  - 대소문자까지 올린 파일 이름과 똑같이 써요. 파일이 없거나 이름이 다르면 Test 단계에서 막아요.
  - 공개 저장소라서 PDF도 누구나 받을 수 있고, 나중에 지워도 커밋 기록에 남아요. 주민등록번호나 집 주소처럼 공개하면 안 되는 정보는 빼고 올려요.

### 영어 사이트로 쓸 수 있어요?

돼요. 콘텐츠 파일의 글과 `labels`를 영어로 바꾸면 화면은 다 바뀌어요. 화면 코드는 안 고쳐도 돼요.

앱 밖에 있는 한국어도 같이 바꿔요.

- [`web/index.html`](web/index.html): `lang="ko"` → `lang="en"`, 페이지 설명(`description`), 로딩 화면의 `aria-label="불러오는 중"`
- [`web/manifest.json`](web/manifest.json): `description`
- 링크 미리보기 태그를 넣었다면 그 문구도 바꿔요.

### 처음 열 때 느리거나 검색에 잘 안 나와요.

Flutter Web은 첫 로딩과 검색 노출 방식이 일반 웹페이지와 달라요. 이 점을 고려해서 써요.

### Fork해도 돼요?

돼요. 다만 **Use this template**로 만드는 걸 추천해요. Fork한 저장소라면 Actions 탭에서 워크플로 실행을 직접 켜야 할 수 있어요.

### 이 README는 어떻게 해요?

템플릿 안내문이라서 내 저장소에서는 자유롭게 고치거나 지워도 돼요. `docs/images/`도 사이트에는 쓰이지 않아서 지워도 돼요.
`LICENSE` 파일은 지우지 말고 남겨 둬요.

## 기여하기

쓰다가 발견한 문제나 개선 아이디어는 GitHub 이슈나 PR(변경 요청)로 알려주세요.
PR을 보내기 전에 `flutter analyze`와 `flutter test`를 실행해요.

## 라이선스

이 프로젝트의 코드는 [MIT 라이선스](LICENSE)를 따라요. 저작권 표기는 © 2026 yunassbl이에요.
개인·상업적 사용, 수정, 재배포가 가능하고, 원본 저작권과 라이선스 고지는 유지해야 해요.
기본 예시 그림(`assets/images/sample-*.jpg`)은 이 템플릿을 위해 새로 그린 것이라 코드와 같은 MIT 라이선스를 따라요.
외부 패키지와 나중에 추가하는 폰트·이미지는 각각의 라이선스를 확인해요.
