import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';

/// SQL 표시 공통 블록. 기본은 줄바꿈해 전체가 보이게 하고(넘친 뒷부분은 그 줄 들여쓰기 + 2칸), 정렬이 중요한 곳만
/// `shouldWrap: false`로 가로 스크롤한다. 길게 눌러 복사할 수 있다.
/// 상자는 채움 대신 얇은 테두리 (입력 칸과 구분), 코드 속 한글은 본문 글꼴 (#903)
class PassqlCodeBlock extends StatelessWidget {
  const PassqlCodeBlock({
    super.key,
    required this.code,
    this.isSelectable = true,
    this.shouldWrap = true,
    this.hasBackground = true,
    this.highlightedKeywords = const {},
    this.shouldColorStringLiterals = false,
    this.shouldColorCommentLines = false,
  });

  /// 화면 SQL 말투 블록(결과·첫 문제·크레딧 소진)이 칠하는 키워드 공통 목록 (#999)
  static const Set<String> sqlKeywords = {
    'SELECT',
    'FROM',
    'WHERE',
    'UPDATE',
    'SET',
  };

  final String code;
  final bool isSelectable;

  /// true면 줄바꿈, false면 가로 스크롤.
  final bool shouldWrap;

  /// false면 테두리 상자 없이 코드만 (카드 안에 넣어 상자가 겹치지 않게)
  final bool hasBackground;

  /// 강조색 글자로 칠할 SQL 키워드 (단어 단위 일치, 비면 칠하지 않음)
  final Set<String> highlightedKeywords;

  /// true면 작은따옴표 문자열('오늘')을 정답색 글자로 (#999)
  final bool shouldColorStringLiterals;

  /// true면 `--` 로 시작하는 주석 줄을 보조 글자색으로 (지문 제약 설명 주석)
  final bool shouldColorCommentLines;

  /// `--` 로 시작하는 줄 전체 (앞 공백 포함)
  static const String _commentLinePattern = r'^[ \t]*--[^\n]*';

  /// 작은따옴표 문자열 리터럴
  static final RegExp _stringLiteralRe = RegExp(r"'[^']*'");

  /// 한글 음절 덩어리 (고정폭 한글은 글자 사이가 벌어져 보여 본문 글꼴로)
  static final RegExp _hangulRunRe = RegExp(r'[\uAC00-\uD7A3\u3131-\u318E]+');

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final style = PassqlTypography.code.copyWith(color: colors.label);
    final span = TextSpan(
      style: style,
      children: _toCodeSpans(
        code,
        style,
        colors.accentText,
        colors.correctText,
        colors.secondaryLabel,
      ),
    );
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: hasBackground ? Border.all(color: colors.separator) : null,
        borderRadius: BorderRadius.circular(PassqlRadius.sm),
      ),
      child: shouldWrap
          ? Padding(
              padding: const EdgeInsets.all(PassqlSpacing.sm),
              child: _wrappedLines(context, style),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(PassqlSpacing.sm),
              child: isSelectable ? SelectableText.rich(span) : Text.rich(span),
            ),
    );
  }

  /// 줄바꿈 모드: 원래 줄은 제 들여쓰기 그대로, 넘친 뒷부분은 그 들여쓰기 + [_continuationIndentColumns]칸 (#1233)
  /// 이어지는 줄이 새 줄과 같은 칸에서 시작하면 구분되지 않아서 2칸 더 들임, 정렬용 들여쓰기(ELSE·END)는 원래 칸 유지
  /// 들여쓰기 상한 = 한 줄 글자 수의 [_maximumIndentWidthRatio] (좁은 폭 깊은 들여쓰기에서 본문이 밀려 넘침 방지, #1225)
  /// 상한을 넘는 블록은 모든 줄 들여쓰기를 같은 비율로 줄임 (ELSE·END 처럼 깊이가 다른 줄이 한 칸으로 겹치지 않게)
  Widget _wrappedLines(BuildContext context, TextStyle style) {
    final colors = context.passqlColors;
    final textScaler = MediaQuery.textScalerOf(context);
    // 측정도 그릴 때와 같게: 바깥 기본 글자 스타일(자간 등)이 섞인 값
    final measuredStyle = DefaultTextStyle.of(context).style.merge(style);
    return LayoutBuilder(
      builder: (context, constraints) {
        final characterWidth = _characterWidthOf(measuredStyle, textScaler);
        final maximumIndentColumns = _maximumIndentColumnsFor(
          constraints.maxWidth,
          characterWidth,
        );
        final codeLines = code.split('\n');
        final deepestIndentColumns = codeLines
            .where((line) => line.trim().isNotEmpty)
            .map(_leadingSpaceCountOf)
            .fold(0, math.max);
        final lines = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final line in codeLines)
              ..._wrappedLine(
                line,
                style,
                measuredStyle,
                colors,
                textScaler,
                maximumIndentColumns: maximumIndentColumns,
                deepestIndentColumns: deepestIndentColumns,
                lineWidth: constraints.maxWidth,
                characterWidth: characterWidth,
              ),
          ],
        );
        return isSelectable ? SelectionArea(child: lines) : lines;
      },
    );
  }

  /// 원래 줄 1개 > [첫 줄] 또는 [첫 줄, 이어지는 부분(들여쓰기 + 2칸에서 줄바꿈)]
  List<Widget> _wrappedLine(
    String line,
    TextStyle style,
    TextStyle measuredStyle,
    PassqlColors colors,
    TextScaler textScaler, {
    required int maximumIndentColumns,
    required int deepestIndentColumns,
    required double lineWidth,
    required double characterWidth,
  }) {
    // 빈 줄도 한 줄 높이 유지
    if (line.trim().isEmpty) return [Text(' ', style: style)];
    final isCommentLine =
        shouldColorCommentLines && line.trimLeft().startsWith('--');
    List<TextSpan> spansOf(String piece) => _toCodeSpans(
      piece,
      style,
      colors.accentText,
      colors.correctText,
      colors.secondaryLabel,
      isCommentLine: isCommentLine,
    );
    Widget indented(int columns, String piece) => Padding(
      padding: EdgeInsets.only(left: columns * characterWidth),
      child: Text.rich(TextSpan(style: style, children: spansOf(piece))),
    );
    var body = line.trimLeft();
    final leadingLength = _leadingSpaceCountOf(line);
    // 깊은 블록: 가장 깊은 줄이 상한에 오도록 비례 축소 (줄 사이 깊이 순서 유지)
    final indentColumns = deepestIndentColumns <= maximumIndentColumns
        ? leadingLength
        : (leadingLength * maximumIndentColumns / deepestIndentColumns).round();
    final availableWidth = lineWidth - indentColumns * characterWidth;
    int firstLineEndOf(String text) => _firstLineEndOf(
      TextSpan(style: measuredStyle, children: spansOf(text)),
      availableWidth,
      textScaler,
    );
    var firstLineEnd = firstLineEndOf(body);
    // 넘치는 줄: 정렬용 연속 공백을 한 칸으로 (AS 만 줄 끝에 남고 별칭이 혼자 떨어지지 않게, #1253)
    // 한 줄에 들어가는 줄은 원래 정렬 유지
    if (firstLineEnd < body.length) {
      body = _collapseAlignmentSpaces(body);
      firstLineEnd = firstLineEndOf(body);
    }
    final rest = body.substring(firstLineEnd).trimLeft();
    if (rest.isEmpty) return [indented(indentColumns, body)];
    return [
      indented(indentColumns, body.substring(0, firstLineEnd).trimRight()),
      indented(indentColumns + _continuationIndentColumns, rest),
    ];
  }

  /// 연속 공백(2칸 이상) > 한 칸 (작은따옴표 문자열 안은 그대로)
  static String _collapseAlignmentSpaces(String text) {
    final pieces = text.split("'");
    for (var index = 0; index < pieces.length; index += 2) {
      pieces[index] = pieces[index].replaceAll(_alignmentSpacesRe, ' ');
    }
    return pieces.join("'");
  }

  /// 정렬용 연속 공백
  static final RegExp _alignmentSpacesRe = RegExp(' {2,}');

  /// 줄 앞 공백 글자 수
  static int _leadingSpaceCountOf(String line) =>
      line.length - line.trimLeft().length;

  /// 글 > 주어진 폭에서 첫 줄이 끝나는 글자 위치 (한 줄에 들어가면 글 길이)
  static int _firstLineEndOf(
    TextSpan span,
    double maximumWidth,
    TextScaler textScaler,
  ) {
    final text = span.toPlainText();
    if (!maximumWidth.isFinite || maximumWidth <= 0) return text.length;
    final painter = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout(maxWidth: maximumWidth - _lineBreakSlackPixels);
    final firstLineEnd = painter
        .getLineBoundary(const TextPosition(offset: 0))
        .end;
    painter.dispose();
    // 한 글자도 못 넣는 폭이면 나누지 않음 (무한 분할 방지)
    return firstLineEnd <= 0 ? text.length : firstLineEnd;
  }

  /// 줄바꿈 측정 여유 (측정 폭과 실제 그린 폭의 소수점 차로 첫 줄 끝 글자가 한 번 더 넘어가지 않게)
  static const double _lineBreakSlackPixels = 1;

  /// 고정폭 글자 1칸 폭 (글자 확대 반영)
  static double _characterWidthOf(TextStyle style, TextScaler textScaler) {
    final painter = TextPainter(
      text: TextSpan(text: 'M', style: style),
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
    )..layout();
    final characterWidth = painter.width;
    painter.dispose();
    return characterWidth;
  }

  /// 들여쓰기 최대 글자 수 = 줄 폭에 들어가는 고정폭 글자 수 x 비율
  static int _maximumIndentColumnsFor(
    double maximumWidth,
    double characterWidth,
  ) {
    if (!maximumWidth.isFinite) return 1 << 20;
    if (characterWidth <= 0) return 0;
    return (maximumWidth / characterWidth * _maximumIndentWidthRatio).floor();
  }

  /// 들여쓰기가 차지할 수 있는 줄 폭 비율 (넓은 폰 약 15칸, 좁은 폰·큰 글자 약 9칸)
  static const double _maximumIndentWidthRatio = 1 / 3;

  /// 넘친 뒷부분 추가 들여쓰기 칸 수 (새 줄과 구분)
  static const int _continuationIndentColumns = 2;

  /// 코드 > 글 조각 (한글 덩어리만 본문 글꼴, 크기·줄 높이는 코드와 같게, 키워드는 강조색, 문자열은 정답색)
  /// [isCommentLine]: 주석 줄을 쪼갠 조각 (`--` 가 없는 뒷부분도 보조 글자색)
  List<TextSpan> _toCodeSpans(
    String code,
    TextStyle codeStyle,
    Color keywordColor,
    Color stringLiteralColor,
    Color commentColor, {
    bool isCommentLine = false,
  }) {
    final hangulStyle = PassqlTypography.callout.copyWith(
      fontSize: codeStyle.fontSize,
      height: codeStyle.height,
      color: codeStyle.color,
    );
    if (isCommentLine) {
      return [
        TextSpan(
          style: TextStyle(color: commentColor),
          children: _toHangulAwareSpans(
            code,
            hangulStyle.copyWith(color: commentColor),
          ),
        ),
      ];
    }
    final keywordStyle = codeStyle.copyWith(color: keywordColor);
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final match in _segmentPattern().allMatches(code)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: code.substring(cursor, match.start)));
      }
      final matchedText = match.group(0)!;
      if (shouldColorCommentLines && matchedText.trimLeft().startsWith('--')) {
        // 주석 안 한글도 본문 글꼴 유지, 색만 보조 글자색
        spans.add(
          TextSpan(
            style: TextStyle(color: commentColor),
            children: _toHangulAwareSpans(
              matchedText,
              hangulStyle.copyWith(color: commentColor),
            ),
          ),
        );
      } else if (shouldColorStringLiterals && matchedText.startsWith("'")) {
        // 문자열 안 한글도 본문 글꼴 유지, 색만 정답색
        spans.add(
          TextSpan(
            style: TextStyle(color: stringLiteralColor),
            children: _toHangulAwareSpans(
              matchedText,
              hangulStyle.copyWith(color: stringLiteralColor),
            ),
          ),
        );
      } else {
        final isKeyword = highlightedKeywords.contains(matchedText);
        spans.add(
          TextSpan(
            text: matchedText,
            style: isKeyword ? keywordStyle : hangulStyle,
          ),
        );
      }
      cursor = match.end;
    }
    if (cursor < code.length) spans.add(TextSpan(text: code.substring(cursor)));
    return spans;
  }

  /// 글 > 조각 (한글 덩어리만 [hangulStyle], 나머지는 부모 스타일)
  static List<TextSpan> _toHangulAwareSpans(
    String text,
    TextStyle hangulStyle,
  ) {
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final match in _hangulRunRe.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      spans.add(TextSpan(text: match.group(0), style: hangulStyle));
      cursor = match.end;
    }
    if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));
    return spans;
  }

  // 조합 패턴 문자열 > 정규식 (키워드·옵션 조합은 몇 가지뿐 > 조합마다 1번만 생성)
  static final Map<String, RegExp> _segmentRegExpBySource = {};

  /// 따로 칠할 덩어리: 주석 줄(선택) 또는 문자열(선택) 또는 키워드(단어 경계) 또는 한글 음절 덩어리
  RegExp _segmentPattern() {
    final alternatives = [
      if (shouldColorCommentLines) _commentLinePattern,
      if (shouldColorStringLiterals) _stringLiteralRe.pattern,
      if (highlightedKeywords.isNotEmpty)
        '\\b(?:${highlightedKeywords.map(RegExp.escape).join('|')})\\b',
      _hangulRunRe.pattern,
    ];
    if (alternatives.length == 1) return _hangulRunRe;
    final source = alternatives.join('|');
    return _segmentRegExpBySource.putIfAbsent(
      source,
      () => RegExp(source, multiLine: true),
    );
  }
}
