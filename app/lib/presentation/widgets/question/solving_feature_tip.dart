import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../core/storage/device_preferences.dart';
import '../../../core/storage/storage_keys.dart';
import '../../design/design.dart';

/// 풀이 화면 기능 첫 만남 말풍선 (#1233): 기능이 처음 보이는 순간 그 자리에 한 줄, 기기에서 한 번만
/// 띄우는 순간 본 것으로 기록 > 누르거나 [_visibleDuration] 지나면 닫힘. 다른 말풍선이 떠 있으면 이번엔 건너뜀(다음에 다시)
class SolvingFeatureTip extends StatefulWidget {
  const SolvingFeatureTip({
    super.key,
    required this.seenStorageKey,
    required this.message,
    required this.isEnabled,
    required this.child,
    this.tailAlignment = Alignment.topLeft,
  });

  /// 메모 펜: 상단 바 오른쪽 버튼 아래
  const SolvingFeatureTip.memo({
    super.key,
    required this.isEnabled,
    required this.child,
  }) : seenStorageKey = StorageKeys.solvingMemoTipSeen,
       message = '펜으로 문제 위에 바로 메모할 수 있어요',
       tailAlignment = Alignment.topRight;

  /// 문제 다시 보기 줄: 줄 아래
  const SolvingFeatureTip.stemRecall({
    super.key,
    required this.isEnabled,
    required this.child,
  }) : seenStorageKey = StorageKeys.solvingStemRecallTipSeen,
       message = '누르면 문제를 다시 볼 수 있어요',
       tailAlignment = Alignment.topLeft;

  /// 봤는지 기록하는 기기 저장 키 (StorageKeys)
  final String seenStorageKey;
  final String message;

  /// 지금 띄워도 되는 때인지 (기능이 화면에 보이고 온보딩 중이 아님)
  final bool isEnabled;
  final Widget child;
  final Alignment tailAlignment;

  @override
  State<SolvingFeatureTip> createState() => _SolvingFeatureTipState();
}

class _SolvingFeatureTipState extends State<SolvingFeatureTip> {
  // 말풍선이 떠 있는 시간 (한 줄 읽고 넘어갈 정도)
  static const Duration _visibleDuration = Duration(seconds: 6);

  /// 앱 전체에서 지금 떠 있는 말풍선 수 (한 번에 하나만)
  static int _visibleTipCount = 0;

  bool _isVisible = false;

  /// 이번 화면에서 띄울지 이미 판단했는지 (저장소 한 번만 읽음)
  bool _hasDecided = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _decideIfEnabled();
  }

  @override
  void didUpdateWidget(SolvingFeatureTip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isEnabled && !oldWidget.isEnabled) _decideIfEnabled();
    // 기능이 사라지면 말풍선도 닫음 (줄이 접히는 등)
    if (!widget.isEnabled && _isVisible) _hide();
  }

  /// 띄울 때인지 판단: 처음 + 다른 말풍선 없음 + 아직 안 봄 > 보임 + 본 것으로 기록
  Future<void> _decideIfEnabled() async {
    if (!widget.isEnabled || _hasDecided || _visibleTipCount > 0) return;
    _hasDecided = true;
    final hasSeen =
        await DevicePreferences.readBool(widget.seenStorageKey) ?? false;
    if (hasSeen || !mounted || !widget.isEnabled || _visibleTipCount > 0) {
      return;
    }
    await DevicePreferences.writeBool(widget.seenStorageKey, true);
    if (!mounted) return;
    _visibleTipCount++;
    setState(() => _isVisible = true);
    _hideTimer = Timer(_visibleDuration, _hide);
  }

  void _hide() {
    _hideTimer?.cancel();
    if (!_isVisible) return;
    _visibleTipCount--;
    if (mounted) setState(() => _isVisible = false);
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    if (_isVisible) _visibleTipCount--;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PassqlTipAnchor(
      isVisible: _isVisible,
      message: widget.message,
      tailAlignment: widget.tailAlignment,
      onDismiss: _hide,
      child: widget.child,
    );
  }
}
