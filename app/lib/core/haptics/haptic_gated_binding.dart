import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../storage/device_preferences.dart';
import '../storage/storage_keys.dart';

/// 진동 켬·끔 (#1434): 저장값 읽기 + 지금 값
/// 앱 코드(PassqlHaptics)와 프레임워크(스위치·당겨서 새로고침 등)의 진동이 모두 [HapticGatedMessenger] 를 지남
abstract final class HapticSetting {
  // 기본 켬
  static bool isEnabled = true;

  /// 저장값 > [isEnabled] (저장한 적 없으면 켬)
  static Future<void> load() async {
    isEnabled =
        await DevicePreferences.readBool(StorageKeys.hapticFeedbackEnabled) ??
        true;
  }

  static Future<void> save({required bool isOn}) async {
    isEnabled = isOn;
    await DevicePreferences.writeBool(StorageKeys.hapticFeedbackEnabled, isOn);
  }
}

/// 플랫폼 채널 관문: 진동이 꺼져 있으면 진동 요청만 삼키고 나머지는 그대로 전달
class HapticGatedMessenger implements BinaryMessenger {
  HapticGatedMessenger(this._delegate);

  final BinaryMessenger _delegate;

  static const MethodCodec _codec = JSONMethodCodec();
  // HapticFeedback 6종이 모두 이 메서드 이름을 씀
  static const String _vibrateMethod = 'HapticFeedback.vibrate';

  @override
  Future<ByteData?>? send(String channel, ByteData? message) {
    if (!HapticSetting.isEnabled &&
        channel == SystemChannels.platform.name &&
        _codec.decodeMethodCall(message).method == _vibrateMethod) {
      return Future<ByteData?>.value(_codec.encodeSuccessEnvelope(null));
    }
    return _delegate.send(channel, message);
  }

  @override
  void setMessageHandler(String channel, MessageHandler? handler) =>
      _delegate.setMessageHandler(channel, handler);

  @override
  Future<void> handlePlatformMessage(
    String channel,
    ByteData? data,
    ui.PlatformMessageResponseCallback? callback,
  ) =>
      // 인터페이스에 남아 있는 지원 중단 메서드, 그대로 전달
      // ignore: deprecated_member_use
      _delegate.handlePlatformMessage(channel, data, callback);
}

/// 두 진입점(main·lockScreenMain)이 쓰는 바인딩: 채널 송신에 진동 관문만 추가
class HapticGatedBinding extends WidgetsFlutterBinding {
  static HapticGatedBinding? _binding;

  static void ensureInitialized() => _binding ??= HapticGatedBinding();

  @override
  BinaryMessenger createBinaryMessenger() =>
      HapticGatedMessenger(super.createBinaryMessenger());
}
