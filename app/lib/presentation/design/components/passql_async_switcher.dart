import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'passql_fade_switcher.dart';
import 'passql_load_failure_copy.dart';
import 'passql_status_view.dart';

/// 비동기 값 3상태 페이드 교체: 로딩(기본 스피너) > 오류(문구 + 다시 시도) > 내용
/// 상태마다 key('loading'·'error'·[dataKeyOf] 값)를 붙여 교체로 인식
class PassqlAsyncSwitcher<T> extends StatelessWidget {
  const PassqlAsyncSwitcher({
    super.key,
    required this.value,
    required this.dataBuilder,
    required this.onRetry,
    this.loadingBuilder,
    this.errorBuilder,
    this.failureTargetWithParticle,
    this.dataKeyOf,
    this.alignment = Alignment.topCenter,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) dataBuilder;

  /// 오류 상태 다시 시도 (보통 provider invalidate)
  final VoidCallback onRetry;

  /// 로딩 자리 (null 이면 PassqlStatusView.loading, 목록은 스켈레톤)
  final Widget Function()? loadingBuilder;

  /// 오류 자리 (null 이면 PassqlStatusView.error, 사유별 화면·최소 높이가 필요한 곳만)
  final Widget Function(Object error)? errorBuilder;

  /// 알 수 없는 오류일 때 실패 문구 대상: '공지를' > '공지를 불러오지 못했어요'
  final String? failureTargetWithParticle;

  /// 내용 안에서도 페이드할 단위 키 (빈 상태·카드 순번 등, null 이면 'data' 하나)
  final Object Function(T data)? dataKeyOf;

  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return PassqlFadeSwitcher(
      alignment: alignment,
      child: value.when(
        loading: () => KeyedSubtree(
          key: const ValueKey('loading'),
          child: loadingBuilder?.call() ?? const PassqlStatusView.loading(),
        ),
        error: (error, _) => KeyedSubtree(
          key: const ValueKey('error'),
          child:
              errorBuilder?.call(error) ??
              PassqlStatusView.error(
                message: loadFailureMessageOf(error, failureTargetWithParticle),
                onRetry: onRetry,
              ),
        ),
        data: (data) => KeyedSubtree(
          key: ValueKey(dataKeyOf?.call(data) ?? 'data'),
          child: dataBuilder(data),
        ),
      ),
    );
  }
}
