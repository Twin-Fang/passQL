import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/data/models/member/choice_generation_mode.dart';
import 'package:passql_app/data/models/member/member_plan_response.dart';
import 'package:passql_app/data/models/question/choice_item.dart';
import 'package:passql_app/data/models/question/choice_set_summary.dart';
import 'package:passql_app/data/models/question/question_detail.dart';
import 'package:passql_app/data/models/question/sse_event.dart';
import 'package:passql_app/data/sources/api_providers.dart';
import 'package:passql_app/data/sources/question_api.dart';
import 'package:passql_app/data/sources/sse_question_client.dart';
import 'package:passql_app/presentation/providers/lock_screen_providers.dart';
import 'package:passql_app/presentation/providers/lock_screen_question_providers.dart';
import 'package:passql_app/presentation/providers/plan_providers.dart';
import 'package:passql_app/presentation/providers/settings_providers.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:retrofit/retrofit.dart';

const _readyItem = ChoiceItem(key: 'A', kind: 'TEXT', body: '예전 보기');
const _freshItem = ChoiceItem(key: 'A', kind: 'TEXT', body: '새 보기');

class _FakeBridge extends LockScreenBridge {
  @override
  Future<LockScreenSettings> getSettings() async => LockScreenSettings.disabled;
}

class _FakeQuestionApi extends Fake implements QuestionApiClient {
  @override
  Future<HttpResponse<dynamic>> getLockScreenQuestion(
    bool excludeExecutable, {
    int? maxDifficulty,
    List<String>? excludeQuestionUuids,
  }) async => HttpResponse<dynamic>(<String, dynamic>{
    'questionUuid': 'question',
  }, Response(requestOptions: RequestOptions()));

  @override
  Future<QuestionDetail> getQuestion(String questionUuid) async =>
      const QuestionDetail(
        questionUuid: 'question',
        stem: '옳은 것은?',
        choiceSets: [
          ChoiceSetSummary(
            choiceSetUuid: 'ready',
            source: 'AI_PREFETCH',
            status: 'OK',
            items: [_readyItem],
          ),
        ],
      );
}

class _FakeSseClient extends Fake implements SseQuestionClient {
  final StreamController<SseEvent> events = StreamController<SseEvent>();

  @override
  Stream<SseEvent> generateChoices({required String questionUuid}) =>
      events.stream;
}

class _RealChoiceMode extends ChoiceModeNotifier {
  @override
  Future<ChoiceGenerationMode> build() async => ChoiceGenerationMode.real;
}

class _PendingPlan extends PlanNotifier {
  @override
  Future<MemberPlanResponse> build() => Completer<MemberPlanResponse>().future;
}

void main() {
  testWidgets('새 보기는 대기 한도까지 기다리고, 넘으면 예전 세트를 쓰며 늦은 결과는 무시한다', (tester) async {
    // 최근 본 문제 기록(기기 저장)
    SharedPreferences.setMockInitialValues({});
    final sseClient = _FakeSseClient();
    final container = ProviderContainer(
      overrides: [
        lockScreenBridgeProvider.overrideWithValue(_FakeBridge()),
        isLockScreenExecutableIncludedProvider.overrideWithValue(true),
        freeRemainingSolvesProvider.overrideWithValue(null),
        shouldShowProUiProvider.overrideWithValue(false),
        planProvider.overrideWith(_PendingPlan.new),
        choiceModeProvider.overrideWith(_RealChoiceMode.new),
        questionApiProvider.overrideWithValue(_FakeQuestionApi()),
        sseQuestionClientProvider.overrideWithValue(sseClient),
      ],
    );
    addTearDown(container.dispose);
    LockScreenQuestionState read() =>
        container.read(lockScreenQuestionProvider);

    unawaited(container.read(lockScreenQuestionProvider.notifier).loadNext());
    await tester.pump();
    await tester.pump(
      LockScreenQuestionNotifier.choiceGenerationWaitTimeout -
          const Duration(seconds: 1),
    );
    expect(read().isGeneratingChoices, isTrue);

    await tester.pump(const Duration(seconds: 2));
    expect(read().choiceSetId, 'ready');

    sseClient.events.add(SseCompleteEvent([_freshItem], 'fresh'));
    await tester.pump();
    expect(read().choiceSetId, 'ready');
  });
}
