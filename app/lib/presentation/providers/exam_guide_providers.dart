import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/meta/sqld_exam_guide.dart';
import '../../data/sources/api_providers.dart';

/// SQLD 알아보기 (#1076, #1077): GET /meta/exam-guide/sqld
/// 로그인 무관(공개 API). 성공한 응답만 앱이 살아 있는 동안 캐시 (안내는 거의 안 바뀜, 실패는 다시 열면 재요청)
final sqldExamGuideProvider = FutureProvider.autoDispose<SqldExamGuide>((
  ref,
) async {
  final examGuide = await ref.read(metaApiProvider).getSqldExamGuide();
  ref.keepAlive();
  return examGuide;
});
