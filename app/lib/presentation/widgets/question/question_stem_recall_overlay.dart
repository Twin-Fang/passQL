import 'package:flutter/cupertino.dart';

import '../../../data/models/question/question_schema_table.dart';
import '../../design/design.dart';
import 'question_figure.dart';
import 'solving_feature_tip.dart';
import 'stem_blocks.dart';
import 'stem_text.dart';

/// 지문 다시 보기 (#1233): 보기로 내려가 묻는 문장이 가려지면 위에 「문제」 줄이 붙고, 누르면 그 자리에서 지문을 펼침
/// 펼친 지문은 영역 높이의 [_expandedMaximumHeightRatio]까지 (넘으면 안에서 스크롤), 아래 보기는 그대로 스크롤·선택
/// 지문이 보이는 동안(짧은 개념 문제 포함)은 줄이 없음
class QuestionStemRecallOverlay extends StatefulWidget {
  const QuestionStemRecallOverlay({
    super.key,
    required this.stem,
    this.schemaTables = const [],
    this.figureSvg,
    this.shouldShowTip = true,
    required this.builder,
  });

  /// 줄이 처음 보일 때 첫 만남 말풍선을 띄울지
  final bool shouldShowTip;

  final String stem;
  final List<QuestionSchemaTable> schemaTables;
  final String? figureSvg;

  /// 스크롤 본문 (안의 지문 카드에 stemKey 를 달아야 화면 밖 여부를 잼)
  final Widget Function(BuildContext context, GlobalKey stemKey) builder;

  @override
  State<QuestionStemRecallOverlay> createState() =>
      _QuestionStemRecallOverlayState();
}

class _QuestionStemRecallOverlayState extends State<QuestionStemRecallOverlay> {
  // 펼친 지문 최대 높이 (영역 높이 대비, 아래 보기 2개 정도는 보이게)
  static const double _expandedMaximumHeightRatio = 0.5;

  // 남은 지문이 영역 높이의 이 비율보다 낮으면 줄 보임 (화면 대부분이 보기일 때)
  static const double _visibleStemMaximumHeightRatio = 0.3;

  final GlobalKey _stemKey = GlobalKey();

  /// 보기로 내려가 지문이 가려졌는지 (줄 보임)
  bool _isStemScrolledAway = false;

  /// 줄을 눌러 지문을 펼쳤는지
  bool _isExpanded = false;

  /// 세로 스크롤·크기 변경마다 지문 카드 위치 확인: 묻는 문장(카드 위 끝)이 가려지고 남은 지문이 위쪽 일부뿐이면 줄 보임
  bool _onScrollMetrics(ScrollMetrics metrics) {
    if (metrics.axis != Axis.vertical) return false;
    final stemBox = _stemKey.currentContext?.findRenderObject() as RenderBox?;
    final areaBox = context.findRenderObject() as RenderBox?;
    if (stemBox == null || areaBox == null || !stemBox.attached) return false;
    final stemTop = areaBox
        .globalToLocal(stemBox.localToGlobal(Offset.zero))
        .dy;
    final stemBottom = stemTop + stemBox.size.height;
    final isScrolledAway =
        stemTop < 0 &&
        stemBottom < areaBox.size.height * _visibleStemMaximumHeightRatio;
    if (isScrolledAway != _isStemScrolledAway) {
      setState(() {
        _isStemScrolledAway = isScrolledAway;
        // 지문이 다시 보이면 펼침도 접음
        if (!isScrolledAway) _isExpanded = false;
      });
    }
    return false;
  }

  @override
  void didUpdateWidget(QuestionStemRecallOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 다음 문제: 처음 상태로
    if (oldWidget.stem != widget.stem) {
      _isStemScrolledAway = false;
      _isExpanded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        fit: StackFit.passthrough,
        children: [
          NotificationListener<ScrollMetricsNotification>(
            onNotification: (notification) =>
                _onScrollMetrics(notification.metrics),
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) =>
                  _onScrollMetrics(notification.metrics),
              child: widget.builder(context, _stemKey),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PassqlFadeSwitcher(
              alignment: Alignment.topCenter,
              child: _isStemScrolledAway
                  ? _StemRecallPanel(
                      key: const ValueKey('stemRecall'),
                      stem: widget.stem,
                      schemaTables: widget.schemaTables,
                      figureSvg: widget.figureSvg,
                      isExpanded: _isExpanded,
                      shouldShowTip: widget.shouldShowTip,
                      expandedMaximumHeight:
                          constraints.maxHeight * _expandedMaximumHeightRatio,
                      onToggle: () =>
                          setState(() => _isExpanded = !_isExpanded),
                    )
                  : const SizedBox.shrink(key: ValueKey('stemRecallHidden')),
            ),
          ),
        ],
      ),
    );
  }
}

/// 「문제」 줄 + (펼침) 지문 전체: 바탕색 면 + 아래 헤어라인 (상단 바가 이어진 모양)
class _StemRecallPanel extends StatelessWidget {
  const _StemRecallPanel({
    super.key,
    required this.stem,
    required this.schemaTables,
    required this.figureSvg,
    required this.isExpanded,
    required this.shouldShowTip,
    required this.expandedMaximumHeight,
    required this.onToggle,
  });

  final String stem;
  final List<QuestionSchemaTable> schemaTables;
  final String? figureSvg;
  final bool isExpanded;
  final bool shouldShowTip;
  final double expandedMaximumHeight;
  final VoidCallback onToggle;

  /// 지문 > 접힌 줄 한 줄 (묻는 문장 우선, 없으면 첫 문단)
  String get _previewLine {
    final blocks = parseStemBlocks(stem, schemaTables: schemaTables);
    final question = blocks.whereType<StemQuestion>().firstOrNull;
    if (question != null) return question.text;
    final paragraph = blocks.whereType<StemParagraph>().firstOrNull;
    return paragraph?.text ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          bottom: BorderSide(
            color: colors.separator,
            width: PassqlSize.hairline,
          ),
        ),
      ),
      child: AnimatedSize(
        duration: PassqlMotion.durationOf(context, PassqlMotion.standard),
        curve: PassqlMotion.curve,
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(colors),
            if (isExpanded)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: expandedMaximumHeight),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    PassqlSpacing.md,
                    0,
                    PassqlSpacing.md,
                    PassqlSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StemText(stem, schemaTables: schemaTables),
                      if (figureSvg case final figure?
                          when figure.isNotEmpty) ...[
                        const SizedBox(height: PassqlSpacing.md),
                        QuestionFigure(figureSvg: figure),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 머리 줄: 「문제」 + (접힘) 묻는 문장 한 줄 + 펼침·접기 화살표
  Widget _buildHeader(PassqlColors colors) {
    return PassqlPressable(
      onTap: onToggle,
      semanticLabel: isExpanded ? '문제 접기' : '문제 펼치기',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: PassqlSize.rowMin),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: PassqlSpacing.md),
          child: Row(
            children: [
              // 첫 만남 말풍선: 줄이 처음 보일 때 한 번, 「문제」 글자 아래 (펼치면 닫힘)
              SolvingFeatureTip.stemRecall(
                isEnabled: shouldShowTip && !isExpanded,
                child: Text(
                  '문제',
                  style: PassqlTypography.footnoteSemibold.copyWith(
                    color: colors.accentText,
                  ),
                ),
              ),
              const SizedBox(width: PassqlSpacing.xs),
              Expanded(
                child: isExpanded
                    ? const SizedBox.shrink()
                    : Text(
                        _previewLine,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PassqlTypography.footnote.copyWith(
                          color: colors.label,
                        ),
                      ),
              ),
              const SizedBox(width: PassqlSpacing.xs),
              Icon(
                isExpanded
                    ? CupertinoIcons.chevron_up
                    : CupertinoIcons.chevron_down,
                size: PassqlIconSize.sm,
                color: colors.iconSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
