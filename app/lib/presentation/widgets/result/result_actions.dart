import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../practice/open_random_practice.dart';

/// 결과·요약 화면 하단 버튼 문구 (같은 뜻은 한 단어)
abstract final class ResultActionLabels {
  /// 풀이 흐름 나가기
  static const String close = '닫기';

  /// 묶음 결과 다음 공부 (챕터·오늘의 세트·랜덤 요약)
  static const String continueSolving = '이어 풀기';

  /// 단건 결과 다음 공부
  static const String nextQuestion = '다음 문제 풀기';
}

/// 결과 화면 주 버튼: 지금 결과 자리를 랜덤 풀기로 교체 (크레딧 1개, 한도 판정은 openRandomPractice)
class ContinueSolvingButton extends ConsumerWidget {
  const ContinueSolvingButton({
    super.key,
    this.label = ResultActionLabels.continueSolving,
  });

  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PassqlButton(
    label: label,
    onPressed: () =>
        openRandomPractice(context, ref, shouldReplaceCurrentRoute: true),
  );
}

/// 결과 화면 보조 버튼: 닫기 (글자 버튼)
class ResultCloseButton extends StatelessWidget {
  const ResultCloseButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => PassqlButton(
    label: ResultActionLabels.close,
    variant: PassqlButtonVariant.plain,
    onPressed: onPressed,
  );
}
