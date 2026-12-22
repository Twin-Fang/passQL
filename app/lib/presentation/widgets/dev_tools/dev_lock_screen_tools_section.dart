import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../core/lock_screen/lock_screen_ox_turn_rule.dart';
import '../../../core/storage/device_preferences.dart';
import '../../../core/storage/storage_keys.dart';
import '../../design/design.dart';
import '../../providers/dev_lock_screen_states.dart';

/// 개발자 도구 잠금화면 상태 고정 (#1308): 고르면 다음에 화면을 켤 때 그 상태가 예시 값으로 뜸 (서버·크레딧 그대로)
/// 자동화 식별자: dev-lock-{상태 저장 값}, dev-lock-reset, dev-lock-schedule
class DevLockScreenToolsSection extends StatefulWidget {
  const DevLockScreenToolsSection({super.key});

  @override
  State<DevLockScreenToolsSection> createState() =>
      _DevLockScreenToolsSectionState();
}

class _DevLockScreenToolsSectionState extends State<DevLockScreenToolsSection> {
  // 30일 순서 미리 보기 길이 (하루 표시 2번 가정)
  static const int _previewShowCount = 60;

  DevLockScreenState? _selected;
  bool _isScheduleShown = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final saved = await DevicePreferences.readString(
      StorageKeys.devLockScreenState,
    );
    if (mounted) {
      setState(() => _selected = DevLockScreenState.fromStorageName(saved));
    }
  }

  /// null 이면 모두 원래대로
  Future<void> _select(DevLockScreenState? state) async {
    if (state == null) {
      await DevicePreferences.remove(StorageKeys.devLockScreenState);
    } else {
      await DevicePreferences.writeString(
        StorageKeys.devLockScreenState,
        state.storageName,
      );
    }
    if (mounted) setState(() => _selected = state);
  }

  @override
  Widget build(BuildContext context) {
    return PassqlGroupedSection(
      header: '잠금화면 상태 띄우기',
      footer:
          '지금: ${_selected?.label ?? '실제 출제'} | 화면을 껐다 켜면 반영 (간격을 "화면 켤 때마다"로)',
      children: [
        for (final state in DevLockScreenState.values)
          Semantics(
            identifier: 'dev-lock-${state.storageName}',
            child: PassqlCheckRow(
              title: state.label,
              isSelected: _selected == state,
              onTap: () => unawaited(_select(state)),
            ),
          ),
        Semantics(
          identifier: 'dev-lock-reset',
          child: PassqlListRow(
            title: '모두 원래대로',
            onTap: () => unawaited(_select(null)),
          ),
        ),
        Semantics(
          identifier: 'dev-lock-schedule',
          child: PassqlListRow(
            title: '30일 출제 순서 (하루 2번)',
            hasChevron: true,
            onTap: () => setState(() => _isScheduleShown = !_isScheduleShown),
          ),
        ),
        if (_isScheduleShown)
          Padding(
            padding: const EdgeInsets.all(PassqlSpacing.md),
            child: Text(_scheduleText(), style: PassqlTypography.footnote),
          ),
      ],
    );
  }

  // 표시 순번별 종류: 문제 / OX 새 / OX 복습
  String _scheduleText() {
    final days = <String>[];
    for (var day = 0; day < _previewShowCount ~/ 2; day++) {
      final kinds = [
        for (var show = day * 2; show < day * 2 + 2; show++)
          LockScreenOxTurnRule.isReviewTurn(show)
              ? 'OX 복습'
              : LockScreenOxTurnRule.isOxCardTurn(show)
              ? 'OX 새'
              : '문제',
      ];
      days.add('${day + 1}일 ${kinds.join(', ')}');
    }
    return days.join('\n');
  }
}
