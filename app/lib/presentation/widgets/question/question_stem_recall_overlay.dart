import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/scheduler.dart';

import '../../../data/models/question/question_schema_table.dart';
import '../../design/design.dart';
import 'question_figure.dart';
import 'solving_feature_tip.dart';
import 'stem_blocks.dart';
import 'stem_text.dart';

/// 지문 다시 보기 (#1233): 묻는 문장이 화면 위로 다 올라가면 위에 「문제」 줄이 붙고, 누르면 그 자리에서 지문을 펼침
/// 펼친 지문은 영역 높이의 [_expandedMaximumHeightRatio]까지 (넘으면 안에서 스크롤·아래 끝 페이드), 아래 보기는 그대로 스크롤·선택
/// 묻는 문장이 보이는 동안은 줄이 없음, 제출(채점 시작)하면 펼친 지문 접음 (#1253)
class QuestionStemRecallOverlay extends StatefulWidget {
  const QuestionStemRecallOverlay({
    super.key,
    required this.stem,
    this.schemaTables = const [],
    this.figureSvg,
    this.shouldShowTip = true,
    this.memoPageKey,
    this.hasSubmissionStarted = false,
    required this.builder,
  });

  /// 펼친 지문 위 메모 층의 문항 키 (null 이면 메모 층 없음)
  final Object? memoPageKey;

  /// 제출(채점 시작) 여부: false > true 로 바뀌면 펼친 지문 접음
  final bool hasSubmissionStarted;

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

  final GlobalKey _stemKey = GlobalKey();

  /// 지문 카드 안 묻는 문장 위치 (찾은 뒤 재사용, 지문이 바뀌거나 떨어지면 다시 찾음)
  RenderBox? _questionSentenceBox;

  /// 보기로 내려가 지문이 가려졌는지 (줄 보임)
  bool _isStemScrolledAway = false;

  /// 줄을 눌러 지문을 펼쳤는지
  bool _isExpanded = false;

  /// 세로 스크롤·크기 변경마다 묻는 문장 위치 확인 (레이아웃 도중 알림이면 그 프레임 끝난 뒤)
  bool _onScrollMetrics(ScrollMetrics metrics) {
    if (metrics.axis != Axis.vertical) return false;
    final isDuringLayout =
        SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks;
    if (!isDuringLayout) {
      _updateStemScrolledAway();
    } else if (!_hasScheduledStemCheck) {
      _hasScheduledStemCheck = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _hasScheduledStemCheck = false;
        if (mounted) _updateStemScrolledAway();
      });
    }
    return false;
  }

  /// 프레임 끝 확인을 이미 예약했는지 (한 프레임 여러 알림을 1번으로)
  bool _hasScheduledStemCheck = false;

  /// 묻는 문장 아래 끝까지 영역 위로 올라가면 줄 보임
  void _updateStemScrolledAway() {
    final questionBox = _findQuestionSentenceBox();
    final areaBox = context.findRenderObject() as RenderBox?;
    if (questionBox == null || areaBox == null || !questionBox.hasSize) {
      return;
    }
    final questionBottom = areaBox
        .globalToLocal(
          questionBox.localToGlobal(Offset(0, questionBox.size.height)),
        )
        .dy;
    final isScrolledAway = questionBottom < 0;
    if (isScrolledAway != _isStemScrolledAway) {
      setState(() {
        _isStemScrolledAway = isScrolledAway;
        // 지문이 다시 보이면 펼침도 접음
        if (!isScrolledAway) _isExpanded = false;
      });
    }
  }

  /// 지문 카드 안 [StemQuestionSentenceMarker] 의 그림 상자 (없으면 지문 카드 전체)
  RenderBox? _findQuestionSentenceBox() {
    final cachedBox = _questionSentenceBox;
    if (cachedBox != null && cachedBox.attached) return cachedBox;
    final stemElement = _stemKey.currentContext;
    if (stemElement == null) return null;
    RenderBox? foundBox;
    void visit(Element element) {
      if (foundBox != null) return;
      if (element.widget is StemQuestionSentenceMarker) {
        foundBox = element.findRenderObject() as RenderBox?;
        return;
      }
      element.visitChildren(visit);
    }

    (stemElement as Element).visitChildren(visit);
    foundBox ??= stemElement.findRenderObject() as RenderBox?;
    _questionSentenceBox = foundBox;
    return foundBox;
  }

  @override
  void didUpdateWidget(QuestionStemRecallOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 다음 문제: 처음 상태로
    if (oldWidget.stem != widget.stem) {
      _isStemScrolledAway = false;
      _isExpanded = false;
      _questionSentenceBox = null;
    }
    // 제출(채점 시작): 결과가 좁게 보이지 않게 펼친 지문 접음
    if (!oldWidget.hasSubmissionStarted && widget.hasSubmissionStarted) {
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
                      memoPageKey: widget.memoPageKey,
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

/// 「문제」 줄 + (펼침) 지문 전체: 바탕색 면 + 아래 경계선 (상단 바가 이어진 모양, 펼치면 경계선 한 단계 진하게)
class _StemRecallPanel extends StatelessWidget {
  const _StemRecallPanel({
    super.key,
    required this.stem,
    required this.schemaTables,
    required this.figureSvg,
    required this.isExpanded,
    required this.shouldShowTip,
    required this.memoPageKey,
    required this.expandedMaximumHeight,
    required this.onToggle,
  });

  /// 펼친 지문 메모 층 이름 (문항 메모와 따로 그리고 되돌리기·메모 있음 표시는 문항에 묶임)
  static const String _expandedStemMemoLayerName = 'expandedStem';

  final Object? memoPageKey;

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
    final questionSentenceIndex = findQuestionSentenceBlockIndex(blocks);
    return switch (questionSentenceIndex == null
        ? null
        : blocks[questionSentenceIndex]) {
      StemQuestion(:final text) || StemParagraph(:final text) => text,
      _ => '',
    };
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
            width: isExpanded
                ? PassqlSize.floatingPanelEdge
                : PassqlSize.hairline,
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
                child: PassqlFadingBottomScroll(
                  fadeColor: colors.background,
                  child: _wrapWithMemoLayer(
                    Padding(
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
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 펼친 지문 > 메모 층을 덮은 지문 (접으면 획은 숨고 다시 펼치면 같은 자리에 보임)
  Widget _wrapWithMemoLayer(Widget expandedStem) {
    final pageKey = memoPageKey;
    if (pageKey == null) return expandedStem;
    return PassqlMemoCanvas(
      pageKey: PassqlMemoLayerKey(pageKey, _expandedStemMemoLayerName),
      child: expandedStem,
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
