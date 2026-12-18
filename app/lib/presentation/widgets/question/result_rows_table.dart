import 'dart:convert';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/word_wrap.dart';
import '../../design/design.dart';
import 'horizontal_fading_scroll.dart';
import 'table_column_fit.dart';

/// SQL NULL 셀 표시 문구 (스키마 표, 실행 결과, 결과형 보기 공통)
const String sqlNullCellLabel = 'NULL';

/// 한글 음절 포함 여부 판별
final RegExp _hangulRe = RegExp(r'[\uAC00-\uD7A3]');

/// 표 칸 글자 스타일: 한글이 섞이면 본문 글꼴(고정폭 공백이 넓어 보임 방지, #554), 아니면 코드 글꼴
TextStyle toTableCellTextStyle(String text, {required Color color}) =>
    _hangulRe.hasMatch(text)
    ? PassqlTypography.footnote.copyWith(color: color)
    : PassqlTypography.codeCompact.copyWith(color: color);

/// 선택지 본문이 결과 행 JSON 배열(`[{"COL": 값, ...}]`)이면 행 목록을, 아니면 null 을 돌려준다.
/// 웹(ResultMatchTable)과 같은 판별 기준을 쓴다.
List<Map<String, dynamic>>? parseResultRows(String body) {
  final text = body.trim();
  if (!text.startsWith('[')) return null;
  try {
    final decoded = jsonDecode(text);
    if (decoded is! List) return null;
    if (decoded.any((row) => row is! Map)) return null;
    return [for (final row in decoded) Map<String, dynamic>.from(row as Map)];
  } catch (_) {
    return null;
  }
}

/// 결과 행 표 (결과형 선택지 JSON·SQL 실행 결과 공통): 열이 많으면 가로 스크롤, 지정 행은 배경 강조
class ResultRowsTable extends StatelessWidget {
  /// 열 이름이 유일한 Map 행(선택지 JSON)용.
  ResultRowsTable({super.key, required List<Map<String, dynamic>> rows})
    : columns = rows.isEmpty ? const [] : rows.first.keys.toList(),
      _rows = [
        for (final row in rows)
          [for (final column in rows.first.keys) row[column]],
      ],
      highlightedRowIndexes = const {},
      highlightColor = null,
      highlightMarker = null,
      shouldWrapCellsToFit = false;

  /// 열 목록과 위치 기준 행(SQL 실행 결과용). 같은 이름의 열이 있어도 값이 사라지지 않는다.
  const ResultRowsTable.positional({
    super.key,
    required this.columns,
    required List<List<Object?>> rows,
    this.highlightedRowIndexes = const {},
    this.highlightColor,
    this.highlightMarker,
    this.shouldWrapCellsToFit = false,
  }) : _rows = rows;

  final List<String> columns;
  final List<List<Object?>> _rows;

  /// 배경을 칠할 행 위치 (내 답 <-> 정답 비교에서 한쪽에만 있는 행, #727)
  final Set<int> highlightedRowIndexes;

  /// [highlightedRowIndexes] 행 배경색 (옅은 정답·오답 색)
  final Color? highlightColor;

  /// 지정 행 앞 표시 글자(+·−): 있으면 맨 앞에 표시 칸을 둬 색 없이도 다른 행을 구분 (#995)
  final String? highlightMarker;

  /// 넘치면 칸 안 줄바꿈으로 화면 폭에 맞춤 (개념 비교 표, #876). 낱말 폭 합도 넘치면 가로 스크롤
  final bool shouldWrapCellsToFit;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    // 열도 행도 없는 결과: 정당한 보기 하나로 보이게 다른 결과 표와 같은 틀 안에 표시
    if (columns.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: PassqlSpacing.sm,
          vertical: PassqlSpacing.md,
        ),
        decoration: BoxDecoration(
          color: colors.card,
          border: Border.all(color: colors.separator),
          borderRadius: const BorderRadius.all(
            Radius.circular(PassqlRadius.sm),
          ),
        ),
        child: Text(
          '결과 없음 | 0행',
          textAlign: TextAlign.center,
          style: PassqlTypography.subheadline.copyWith(
            color: colors.secondaryLabel,
          ),
        ),
      );
    }
    final headerStyle = PassqlTypography.captionSemibold.copyWith(
      color: colors.secondaryLabel,
    );
    // NULL 은 흐린 색 문구로 빈 문자열('')과 구분
    final nullCellStyle = PassqlTypography.codeCompact.copyWith(
      color: colors.secondaryLabel,
    );

    // 칸 글자·스타일: 머리 줄 > 값 줄 (NULL > 흐린 NULL 문구, 그 외 > 글자 종류별 글꼴, 모자란 칸은 빈칸)
    // 표시 칸(있으면 맨 앞): 지정 행만 표시 글자, 나머지는 빈칸
    final marker = highlightMarker;
    final markerStyle = PassqlTypography.footnoteSemibold.copyWith(
      color: colors.label,
    );
    final headerCells = [
      if (marker != null) ('', headerStyle),
      for (final column in columns) (column, headerStyle),
    ];
    final valueCellsByRow = [
      for (final (rowIndex, row) in _rows.indexed)
        [
          if (marker != null)
            (
              highlightedRowIndexes.contains(rowIndex) ? marker : '',
              markerStyle,
            ),
          for (var i = 0; i < columns.length; i++)
            _valueCellOf(i < row.length ? row[i] : '', colors, nullCellStyle),
        ],
    ];

    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(PassqlRadius.sm)),
      child: Container(
        decoration: BoxDecoration(
          color: colors.card,
          border: Border.all(color: colors.separator),
          borderRadius: const BorderRadius.all(
            Radius.circular(PassqlRadius.sm),
          ),
        ),
        // 열이 적어 표가 카드보다 좁으면 오른쪽이 비어 보이므로, 최소 폭을 카드 폭에 맞춰 남는 폭을 열에 나눠 준다.
        child: LayoutBuilder(
          builder: (context, constraints) {
            final cellsByRow = [headerCells, ...valueCellsByRow];
            final fittedWidths = shouldWrapCellsToFit
                ? _fittedColumnWidthsOf(
                    context,
                    cellsByRow,
                    constraints.maxWidth,
                  )
                : null;
            if (fittedWidths != null) {
              return _buildTable(
                colors,
                headerCells,
                valueCellsByRow,
                fittedWidths: fittedWidths,
                cellHorizontalPadding: _cellHorizontalPadding,
              );
            }
            // 넘치면 칸 좌우 여백부터 줄여 카드 폭 안에 맞춤 > 그래도 넘치면 가로 스크롤 + 가장자리 페이드
            final cellHorizontalPadding = _cellHorizontalPaddingToFit(
              context,
              cellsByRow,
              constraints.maxWidth,
            );
            return HorizontalFadingScroll(
              fadeColor: colors.card,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: _buildTable(
                  colors,
                  headerCells,
                  valueCellsByRow,
                  fittedWidths: null,
                  cellHorizontalPadding: cellHorizontalPadding,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // 칸 안 좌우 여백 (열 폭 계산에도 더함)
  static const double _cellHorizontalPadding = PassqlSpacing.sm;
  // 폭이 모자랄 때 줄일 수 있는 칸 좌우 여백 하한 (열 사이 16pt)
  static const double _compactCellHorizontalPadding = PassqlSpacing.xs;
  // 잰 폭과 그릴 폭이 딱 같으면 소수 오차로 낱말이 쪼개짐 (예: NUL/L) > 1pt 여유
  static const double _measureSlackPixels = 1;

  static (String, TextStyle) _valueCellOf(
    Object? value,
    PassqlColors colors,
    TextStyle nullCellStyle,
  ) => value == null
      ? (sqlNullCellLabel, nullCellStyle)
      : ('$value', toTableCellTextStyle('$value', color: colors.label));

  /// 칸 글자 > 열마다 (한 줄 폭, 가장 긴 낱말 폭) 측정 > 화면 폭 안 열 폭 (맞출 수 없거나 필요 없으면 null)
  static List<double>? _fittedColumnWidthsOf(
    BuildContext context,
    List<List<(String, TextStyle)>> cellsByRow,
    double availableWidth,
  ) {
    const padding = _cellHorizontalPadding * 2 + _measureSlackPixels;
    final (singleLineWidths, longestWordWidths) = _measureColumnTextWidths(
      context,
      cellsByRow,
      shouldKeepWordsTogether: true,
    );
    return fitColumnWidths(
      singleLineWidths: [for (final width in singleLineWidths) width + padding],
      longestWordWidths: [
        for (final width in longestWordWidths) width + padding,
      ],
      availableWidth: availableWidth,
    );
  }

  /// 한 줄 표의 칸 좌우 여백: 기본 여백으로 들어가면 기본, 모자라면 하한까지 줄인 여백
  static double _cellHorizontalPaddingToFit(
    BuildContext context,
    List<List<(String, TextStyle)>> cellsByRow,
    double availableWidth,
  ) {
    final (singleLineWidths, _) = _measureColumnTextWidths(
      context,
      cellsByRow,
      shouldKeepWordsTogether: false,
    );
    final totalTextWidth = singleLineWidths.fold<double>(0, (a, b) => a + b);
    final paddingCount = singleLineWidths.length * 2;
    final paddingToFit = ((availableWidth - totalTextWidth) / paddingCount)
        .floorToDouble();
    return paddingToFit.clamp(
      _compactCellHorizontalPadding,
      _cellHorizontalPadding,
    );
  }

  /// 열마다 글자 폭 측정 (한 줄 폭, 가장 긴 낱말 폭, 여백 제외·소수 올림)
  static (List<double>, List<double>) _measureColumnTextWidths(
    BuildContext context,
    List<List<(String, TextStyle)>> cellsByRow, {
    required bool shouldKeepWordsTogether,
  }) {
    final textScaler = MediaQuery.textScalerOf(context);
    final columnCount = cellsByRow.first.length;
    final singleLineWidths = List<double>.filled(columnCount, 0);
    final longestWordWidths = List<double>.filled(columnCount, 0);
    for (final row in cellsByRow) {
      for (var column = 0; column < columnCount; column++) {
        final (text, style) = row[column];
        final painter = TextPainter(
          text: TextSpan(
            text: shouldKeepWordsTogether ? keepWordsTogether(text) : text,
            style: style,
          ),
          textDirection: TextDirection.ltr,
          textScaler: textScaler,
        )..layout();
        singleLineWidths[column] = math.max(
          singleLineWidths[column],
          painter.maxIntrinsicWidth.ceilToDouble(),
        );
        longestWordWidths[column] = math.max(
          longestWordWidths[column],
          painter.minIntrinsicWidth.ceilToDouble(),
        );
        painter.dispose();
      }
    }
    return (singleLineWidths, longestWordWidths);
  }

  /// 표: 머리 줄(회색 바탕) + 값 줄 (지정 행 배경). 맞춘 열 폭이 있으면 그 폭에서 칸 안 줄바꿈
  Widget _buildTable(
    PassqlColors colors,
    List<(String, TextStyle)> headerCells,
    List<List<(String, TextStyle)>> valueCellsByRow, {
    required List<double>? fittedWidths,
    required double cellHorizontalPadding,
  }) {
    final isWrapping = fittedWidths != null;
    Widget buildCell((String, TextStyle) cell) => Padding(
      padding: EdgeInsets.symmetric(
        horizontal: cellHorizontalPadding,
        vertical: PassqlSpacing.xs,
      ),
      // 줄바꿈할 때는 한글 낱말 중간에서 끊기지 않게
      child: Text(
        isWrapping ? keepWordsTogether(cell.$1) : cell.$1,
        style: cell.$2,
      ),
    );

    return Table(
      defaultColumnWidth: const IntrinsicColumnWidth(),
      columnWidths: fittedWidths == null
          ? null
          : {
              for (final (column, width) in fittedWidths.indexed)
                column: FixedColumnWidth(width),
            },
      border: TableBorder(
        horizontalInside: BorderSide(color: colors.separator),
      ),
      children: [
        TableRow(
          decoration: BoxDecoration(color: colors.fill),
          children: [for (final cell in headerCells) buildCell(cell)],
        ),
        for (final (rowIndex, row) in valueCellsByRow.indexed)
          TableRow(
            decoration:
                highlightedRowIndexes.contains(rowIndex) &&
                    highlightColor != null
                ? BoxDecoration(color: highlightColor)
                : null,
            children: [for (final cell in row) buildCell(cell)],
          ),
      ],
    );
  }
}
