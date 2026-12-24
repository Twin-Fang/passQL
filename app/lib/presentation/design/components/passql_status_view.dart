import 'package:cupertino_ui/cupertino_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_button.dart';
import 'passql_keep_all_text.dart';
import 'passql_load_failure_copy.dart';
import 'passql_loading_indicator.dart';

/// 로딩·빈 상태·오류를 한 모양으로. 화면마다 오류 뷰를 따로 만들지 않는다.
class PassqlStatusView extends StatelessWidget {
  const PassqlStatusView._({
    this.icon,
    this.title,
    this.message,
    this.onRetry,
    this.actionLabel,
    this.onAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.isLoading = false,
  });

  const factory PassqlStatusView.loading() = _Loading;

  factory PassqlStatusView.empty({
    required IconData icon,
    required String title,
    String? message,
    String? actionLabel,
    VoidCallback? onAction,
    String? secondaryActionLabel,
    VoidCallback? onSecondaryAction,
  }) => PassqlStatusView._(
    icon: icon,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
    secondaryActionLabel: secondaryActionLabel,
    onSecondaryAction: onSecondaryAction,
  );

  factory PassqlStatusView.error({
    required String message,
    VoidCallback? onRetry,
  }) => PassqlStatusView._(
    icon: CupertinoIcons.exclamationmark_triangle,
    title: '문제가 생겼어요',
    message: message,
    onRetry: onRetry,
  );

  final IconData? icon;
  final String? title;
  final String? message;
  final VoidCallback? onRetry;

  /// 빈 상태의 행동 버튼 (예: 문제 풀러 가기). 둘 다 있을 때만 표시
  final String? actionLabel;
  final VoidCallback? onAction;

  /// 행동 버튼 바로 아래 보조 글자 링크 (예: PRO로 보기). 둘 다 있을 때만 표시
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  /// 로딩 모양(_Loading)인지
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PassqlSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: PassqlIconSize.statusPlaceholder,
              color: colors.iconSecondary,
            ),
            const SizedBox(height: PassqlSpacing.sm),
            PassqlKeepAllText(
              title!,
              style: PassqlTypography.headline.copyWith(color: colors.label),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: PassqlSpacing.xxs),
              PassqlKeepAllText(
                message!,
                style: PassqlTypography.subheadline.copyWith(
                  color: colors.secondaryLabel,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: PassqlSpacing.md),
              PassqlButton(
                label: actionLabel!,
                onPressed: onAction,
                variant: PassqlButtonVariant.tinted,
                size: PassqlButtonSize.small,
                isFullWidth: false,
              ),
            ],
            // 보조 링크: 바깥 여백 밖이 아니라 주 버튼 바로 아래에 붙임
            if (secondaryActionLabel != null && onSecondaryAction != null) ...[
              const SizedBox(height: PassqlSpacing.xxs),
              PassqlButton(
                label: secondaryActionLabel!,
                onPressed: onSecondaryAction,
                variant: PassqlButtonVariant.plain,
                size: PassqlButtonSize.small,
                isFullWidth: false,
              ),
            ],
            if (onRetry != null) ...[
              const SizedBox(height: PassqlSpacing.md),
              PassqlButton(
                label: PassqlLoadFailureCopy.retryLabel,
                onPressed: onRetry,
                variant: PassqlButtonVariant.tinted,
                size: PassqlButtonSize.small,
                isFullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Loading extends PassqlStatusView {
  const _Loading() : super._(isLoading: true);

  @override
  Widget build(BuildContext context) => const Center(
    child: PassqlLoadingIndicator(size: PassqlLoadingSize.section),
  );
}
