import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

/// 디자인 시스템 우회 금지 규칙: 화면 코드(pages·widgets·flows)는 토큰과 공통 컴포넌트만 쓴다.
/// 원본: lib/presentation/design (tokens, components). 새 예외는 [_allowedUsages] 에 이유와 함께 추가

/// 반짝임 아이콘 금지 패턴 이름 (AI 전용, DEC-0059·#1181)
const _sparklesPatternName = '반짝임 아이콘';

/// 금지 패턴 15종 > 대신 쓸 공통 지점
final _bannedPatterns = <String, (RegExp, String)>{
  _sparklesPatternName: (
    RegExp(r'CupertinoIcons\.sparkles\b|PassqlSemanticIcons\.ai\b'),
    'AI 가 아니면 PassqlSemanticIcons 의 뜻에 맞는 아이콘 (PRO 는 PassqlProIcon)',
  ),
  'Color(0x': (RegExp(r'Color\(0x'), 'PassqlColors 토큰 (context.passqlColors)'),
  'Colors.white/black': (
    RegExp(r'Colors\.(white|black)\b'),
    'PassqlColors 토큰 (onAccent, label 등)',
  ),
  'Image.asset(': (RegExp(r'Image\.asset\('), 'PassqlLogo 등 자산 컴포넌트'),
  'showModalBottomSheet(': (
    RegExp(r'showModalBottomSheet\s*(<[^>]*>)?\('),
    'showPassqlSheet',
  ),
  'showCupertinoDialog(': (
    RegExp(r'showCupertinoDialog\s*(<[^>]*>)?\('),
    'showPassqlConfirmDialog / showPassqlBlockingProgress',
  ),
  'CupertinoActivityIndicator(': (
    RegExp(r'CupertinoActivityIndicator\('),
    'PassqlLoadingIndicator',
  ),
  'CupertinoSliverRefreshControl(': (
    RegExp(r'CupertinoSliverRefreshControl\('),
    'PassqlRefreshControl (당겨서 새로고침 빛 표시, #772)',
  ),
  'Curves.': (RegExp(r'\bCurves\.'), 'PassqlMotion 곡선 토큰'),
  'duration: Duration(': (
    RegExp(r'duration:\s*(const\s+)?Duration\('),
    'PassqlMotion 시간 토큰',
  ),
  'ImageFilter.blur(': (
    RegExp(r'ImageFilter\.blur\('),
    'PassqlLockedPreview(잠금 흐림) · PassqlGlass(고정 크롬 흐림)',
  ),
  '투명도 숫자 리터럴': (
    RegExp(r'(withValues\(\s*alpha:|withOpacity\()\s*[0-9.]'),
    'PassqlOpacity 투명도 토큰',
  ),
  '난이도 숫자·별 직접 표기': (
    RegExp(r'''['"]난이도 \$|[★☆]'''),
    'PassqlDifficultyIndicator (가로 3칸 띠 + 쉬움, 보통, 어려움, #1147)',
  ),
  '난이도 띠·글자 직접 그리기': (
    RegExp(r'toDifficultyLabel\(|\.difficultyStep(Number|Count)\b'),
    'PassqlDifficultyIndicator (가로 3칸 띠 + 글자 공통 부품, #1147)',
  ),
  '라우트 문자열 리터럴': (
    RegExp(r'''\.(go|push|pushReplacement|replace)\s*(<[^>]*>)?\(\s*['"]/'''),
    'AppRoutes 상수·함수',
  ),
};

/// 여러 줄에 걸친 금지 패턴 3종(접근성 감사 C1·C2·C4) > 대신 쓸 공통 지점
final _bannedMultilinePatterns = <String, (RegExp, String)>{
  '글자 tertiaryLabel': (
    RegExp(r'copyWith\(\s*color:\s*\w+\.tertiaryLabel\b'),
    '글자는 secondaryLabel, 기능 아이콘은 iconSecondary (tertiaryLabel 대비 1.7)',
  ),
  '글자 accent': (
    RegExp(r'copyWith\(\s*color:\s*\w+\.accent\s*[,)]'),
    'accentText (다크 accent 글자 대비 3.4)',
  ),
  '탭 동작 없는 버튼 시맨틱': (
    RegExp(
      r'Semantics\((?:(?!\bchild:)[\s\S])*?\bbutton:\s*true(?:(?!\bchild:)[\s\S])*?\bexcludeSemantics:\s*true|Semantics\((?:(?!\bchild:)[\s\S])*?\bexcludeSemantics:\s*true(?:(?!\bchild:)[\s\S])*?\bbutton:\s*true',
    ),
    'PassqlSemanticButton (excludeSemantics 는 자식 탭 동작까지 지움)',
  ),
};

/// 시트 닫기 X 금지 대상: 파일명이 _sheet.dart·_dock.dart 인 시트 (#699)
final _sheetFileNamePattern = RegExp(r'_(sheet|dock)\.dart$');

/// 시트 안 닫기 X 아이콘 (xmark·xmark_circle·xmark_circle_fill 등, Icons.close 계열)
const _sheetCloseIconPatternName = '시트 닫기 X 아이콘';
final _sheetCloseIconPattern = RegExp(
  r'CupertinoIcons\.xmark(_\w+)?\b|\bIcons\.close(_\w+)?\b',
);

/// 시트 닫기 X 대신 쓸 닫기 수단 (passql_sheet.dart 규칙)
const _sheetCloseReplacement = '손잡이 드래그·바깥 탭·뒤로가기·본문 버튼으로 닫기';

/// 명시적 예외: {파일 경로: {패턴 이름: 이유}}. 비어 있는 것이 정상
const Map<String, Map<String, String>> _allowedUsages = {
  'lib/presentation/widgets/question/markdown_lite_text.dart': {
    'ImageFilter.blur(': 'AI 글 단어 등장 연출(흐림이 걷히며 나타남). 잠금 흐림이 아님',
  },
  'lib/presentation/widgets/common/app_toast.dart': {
    'duration: Duration(': '스낵바 표시 시간(애니메이션 아님)',
  },
  'lib/presentation/widgets/community/community_compose_sheet.dart': {
    _sheetCloseIconPatternName: '사진 미리보기의 사진 제거 배지 (시트 닫기 아님)',
  },
  // AI 기능 7곳: 반짝임 = AI 표시
  'lib/presentation/pages/login/login_page.dart': {
    _sparklesPatternName: '첫 화면 기능 소개의 AI 해설 항목',
  },
  'lib/presentation/widgets/ai_explanation/ai_explanation_history_button.dart':
      {_sparklesPatternName: 'AI 해설 기록 버튼'},
  'lib/presentation/widgets/ai_explanation/ai_explanation_content.dart': {
    _sparklesPatternName: 'AI 해설 본문 머리',
  },
  'lib/presentation/widgets/ai_explanation/ai_explanation_preview_card.dart': {
    _sparklesPatternName: 'AI 해설 미리보기 카드',
  },
  'lib/presentation/widgets/ai_explanation/ai_explanation_dock.dart': {
    _sparklesPatternName: 'AI 해설 하단 독',
  },
  'lib/presentation/widgets/question/ai_explain_sheet.dart': {
    _sparklesPatternName: 'AI 해설 시트 머리',
  },
  'lib/presentation/widgets/pro/pro_benefits.dart': {
    _sparklesPatternName: 'PRO 혜택 중 AI 상세 해설 항목',
  },
};

/// 화면 파일 하나의 강조 상자(PassqlCallout) 상한 (#1181)
const _maximumCalloutsPerFile = 1;

/// 강조 상자 상한 예외: {파일 경로: 이유}
const Map<String, String> _allowedMultipleCallouts = {
  'lib/presentation/pages/mock_exam/mock_exam_guide_page.dart': '#1184 정리 예정',
};

/// 왼쪽 세로 막대 테두리 (AI 티 나는 콜아웃 모양, #1158)
final _leftAccentBarPattern = RegExp(
  r'Border\(\s*left:|\bleft:\s*BorderSide\(',
);

/// 왼쪽 막대 예외: {파일 경로: 이유}
const Map<String, String> _allowedLeftAccentBars = {
  'lib/presentation/widgets/concept/concept_row_filter_diagram.dart':
      'GROUP BY 그림의 같은 그룹 행 표시 (콜아웃 아님)',
};

/// 규칙을 적용하는 화면 코드 폴더 3곳
const _screenCodeDirectories = [
  'lib/presentation/pages',
  'lib/presentation/widgets',
  'lib/presentation/flows',
];

void main() {
  test('화면 코드는 색·투명도·자산·시트·대화상자·로딩·모션·라우트를 공통 지점으로만 쓴다', () {
    final violations = <String>[];
    for (final directory in _screenCodeDirectories) {
      for (final file in handWrittenDartFiles(directory)) {
        final path = normalizedPath(file);
        final allowedForFile = _allowedUsages[path] ?? const {};
        for (final (lineNumber, code) in codeLinesOf(file)) {
          _bannedPatterns.forEach((patternName, rule) {
            final (pattern, replacement) = rule;
            if (allowedForFile.containsKey(patternName)) return;
            if (pattern.hasMatch(code)) {
              violations.add('$path:$lineNumber $patternName > $replacement');
            }
          });
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('화면 코드는 읽는 글자색·버튼 시맨틱을 대비·탭 동작이 보장된 공통 지점으로만 쓴다', () {
    final violations = <String>[];
    for (final directory in _screenCodeDirectories) {
      for (final file in handWrittenDartFiles(directory)) {
        final path = normalizedPath(file);
        final code = codeLinesOf(file).map((line) => line.$2).join('\n');
        _bannedMultilinePatterns.forEach((patternName, rule) {
          final (pattern, replacement) = rule;
          for (final match in pattern.allMatches(code)) {
            final lineNumber =
                '\n'.allMatches(code.substring(0, match.start)).length + 1;
            violations.add('$path:~$lineNumber $patternName > $replacement');
          }
        });
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('시트(_sheet·_dock)에는 닫기 X 아이콘을 두지 않는다', () {
    final violations = <String>[];
    for (final directory in _screenCodeDirectories) {
      for (final file in handWrittenDartFiles(directory)) {
        final path = normalizedPath(file);
        if (!_sheetFileNamePattern.hasMatch(path)) continue;
        final allowedForFile = _allowedUsages[path] ?? const {};
        if (allowedForFile.containsKey(_sheetCloseIconPatternName)) continue;
        for (final (lineNumber, code) in codeLinesOf(file)) {
          if (_sheetCloseIconPattern.hasMatch(code)) {
            violations.add(
              '$path:$lineNumber $_sheetCloseIconPatternName > $_sheetCloseReplacement',
            );
          }
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('디자인 시스템·화면 모두 왼쪽 세로 막대 테두리를 쓰지 않는다', () {
    final violations = <String>[];
    for (final file in handWrittenDartFiles('lib/presentation')) {
      final path = normalizedPath(file);
      if (_allowedLeftAccentBars.containsKey(path)) continue;
      final code = codeLinesOf(file).map((line) => line.$2).join('\n');
      for (final match in _leftAccentBarPattern.allMatches(code)) {
        final lineNumber =
            '\n'.allMatches(code.substring(0, match.start)).length + 1;
        violations.add('$path:~$lineNumber 왼쪽 막대 > 옅은 바탕·아이콘으로 구분');
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('화면 파일 하나에 강조 상자(PassqlCallout)는 최대 1개', () {
    final violations = <String>[];
    for (final directory in _screenCodeDirectories) {
      for (final file in handWrittenDartFiles(directory)) {
        final path = normalizedPath(file);
        if (_allowedMultipleCallouts.containsKey(path)) continue;
        final calloutCount = codeLinesOf(
          file,
        ).where((line) => line.$2.contains('PassqlCallout(')).length;
        if (calloutCount > _maximumCalloutsPerFile) {
          violations.add('$path 강조 상자 $calloutCount개 > 회색 설명글·목록 묶음으로');
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('예외 목록은 실제로 존재하는 파일만 가리킨다(지운 파일의 예외가 남지 않게)', () {
    final screenFiles = {
      for (final directory in _screenCodeDirectories)
        for (final file in handWrittenDartFiles(directory))
          normalizedPath(file),
    };
    final staleEntries = [
      ..._allowedUsages.keys,
      ..._allowedMultipleCallouts.keys,
    ].where((path) => !screenFiles.contains(path)).toList();
    expect(staleEntries, isEmpty);
  });
}
