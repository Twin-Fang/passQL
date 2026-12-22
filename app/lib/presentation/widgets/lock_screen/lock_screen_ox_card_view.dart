import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/utils/date_format.dart';
import '../../design/design.dart';
import '../../providers/lock_screen_ox_card_notifier.dart';
import '../ox_quiz/ox_quiz_card_view.dart';
import 'lock_screen_bottom_aligned_scroll.dart';

/// 잠금화면 OX 본문 (#1110, #1308): 머리(새 카드 "OX 퀴즈", 복습 "OX 다시 풀기") > OX 카드 > 고르면 정오 + 이유 + 다음 복습일
/// 카드와 O·X 버튼은 한 손 엄지가 닿는 아래쪽
/// 카드 모양은 OX 퀴즈와 같은 OxQuizCardView, 다음 동작은 화면 하단 바
class LockScreenOxCardView extends StatelessWidget {
  const LockScreenOxCardView({
    super.key,
    required this.oxCardState,
    required this.onPicked,
  });

  static const String newCardCaption = 'OX 퀴즈';
  static const String reviewCaption = 'OX 다시 풀기';

  final LockScreenOxCardState oxCardState;
  final ValueChanged<bool> onPicked;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    // 칸이 없으면 처음 보는 카드
    final caption = oxCardState.card.box == null
        ? newCardCaption
        : reviewCaption;
    return LockScreenBottomAlignedScroll(
      top: Padding(
        padding: const EdgeInsets.fromLTRB(
          PassqlSpacing.md,
          PassqlSpacing.xs,
          PassqlSpacing.md,
          0,
        ),
        child: Semantics(
          header: true,
          child: Text(
            caption,
            style: PassqlTypography.footnote.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ),
      ),
      bottom: Padding(
        padding: const EdgeInsets.all(PassqlSpacing.md),
        child: OxQuizCardView(
          card: oxCardState.card,
          pickedIsTrue: oxCardState.pickedIsTrue,
          isLastCard: true,
          onPicked: onPicked,
          resultNote: _toResultNote(),
        ),
      ),
    );
  }

  /// 해설 아래 한 줄: 다음 복습일 > 저장 실패 안내 > 저장 중이면 없음
  String? _toResultNote() {
    final nextReviewDate = oxCardState.nextReviewDate;
    if (nextReviewDate != null) {
      return '다음 복습 ${formatMonthDay(nextReviewDate)}';
    }
    if (oxCardState.hasSyncFailure) return '복습 기록을 저장하지 못했어요';
    return null;
  }
}
