import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../logging/app_logger.dart';
import '../storage/storage_keys.dart';
import 'auth_session.dart';

/// 인증 세션을 보안 저장소(Keychain/Keystore)에 보관한다.
///
/// 토큰은 SharedPreferences 같은 평문 저장소에 두면 안 되므로 secure storage 만 쓴다.
/// 요청마다 읽히므로 메모리에 캐시해 매 요청 디스크 접근을 피한다.
/// 저장 형식: 세션 한 벌을 키 1개(JSON)로 > 새 토큰과 옛 토큰이 섞이지 않음 (#1350)
class TokenStore {
  TokenStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  // iOS 쓰기: 재시동 뒤 첫 잠금 해제 이후 읽기 허용 (잠긴 화면에서 푸시로 깨어난 백그라운드 실행도 읽음)
  static const IOSOptions _writeIosOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock,
  );
  // iOS 삭제: 접근 등급 조건 없이 (예전 기본 등급 unlocked 로 저장된 값까지 지움)
  static const IOSOptions _anyAccessibilityIosOptions = IOSOptions(
    accessibility: null,
  );

  // Android 복호화 키 소실 표식 (기기 이전·백업 복원 > 저장분을 다시 읽을 수 없음)
  static const List<String> _unrecoverableAndroidErrorMarkers = [
    'BadPaddingException',
    'AEADBadTagException',
    'IllegalBlockSizeException',
    'InvalidKeyException',
    'UnrecoverableKeyException',
    'KeyPermanentlyInvalidatedException',
  ];

  // 묶음 JSON 필드
  static const String _accessField = 'accessToken';
  static const String _refreshField = 'refreshToken';
  static const String _memberField = 'memberUuid';
  static const String _nicknameField = 'nickname';
  static const String _providerField = 'authProvider';
  static const String _loginIdField = 'loginId';

  // 옛 키 5개
  static const List<String> _legacyKeys = [
    StorageKeys.sessionAccessToken,
    StorageKeys.sessionRefreshToken,
    StorageKeys.sessionMemberUuid,
    StorageKeys.sessionNickname,
    StorageKeys.sessionAuthProvider,
  ];

  // 삭제 대상: 옛 키 먼저, 묶음 마지막 (중간에 끊겨도 옛 세션이 되살아나지 않게)
  static const List<String> _sessionKeys = [
    ..._legacyKeys,
    StorageKeys.sessionBundle,
  ];

  AuthSession? _cache;
  bool _isLoaded = false;

  /// 저장에 실패한 새 토큰 (이번 실행 동안 메모리에 두고 다시 저장 시도)
  /// replacedRefreshToken: 저장소에 남은 옛 값 > 저장소가 그 값이 아니면 다른 쪽이 갱신한 것이라 버림
  ({AuthSession session, String replacedRefreshToken})? _unsaved;

  /// 저장분이 없다고 확인된 상태 (읽기 실패로 null 인 경우는 false)
  bool get isSessionAbsent => _isLoaded && _cache == null;

  /// 저장된 세션 조회. 없거나 읽기 실패면 null (일시 오류는 캐시하지 않아 다음 호출에서 다시 읽음)
  Future<AuthSession?> read() async {
    if (_isLoaded) return _cache;

    AuthSession? stored;
    try {
      stored = await _readStored();
    } catch (error) {
      // 이번 실행은 로그인 안 된 것으로 (앱이 켜지지 않는 것보다 로그인 화면이 나음)
      // 복호화 키 소실만 저장분 삭제, 그 외(기기 잠김 등 일시 오류)는 보존 > 다음 읽기에서 다시 시도
      if (!_isUnrecoverableReadError(error)) return null;
      try {
        await _storage.deleteAll(iOptions: _anyAccessibilityIosOptions);
      } catch (_) {}
      _cache = null;
      _isLoaded = true;
      return null;
    }

    _cache = await _applyUnsaved(stored);
    _isLoaded = true;
    return _cache;
  }

  /// 묶음 키 > 없으면 옛 키 5개 (일부만 남은 상태는 로그인 안 됨)
  Future<AuthSession?> _readStored() async {
    final bundle = await _storage.read(key: StorageKeys.sessionBundle);
    if (bundle != null) return _decode(bundle);
    // 키 5개 동시 읽기 (시작 시 세션 복원 대기 단축)
    final [access, refresh, uuid, nickname, authProvider] = await Future.wait([
      for (final key in _legacyKeys) _storage.read(key: key),
    ]);
    if (access != null && refresh != null && uuid != null) {
      return AuthSession(
        accessToken: access,
        refreshToken: refresh,
        memberUuid: uuid,
        nickname: nickname ?? '',
        authProvider: SocialProvider.fromServerValue(authProvider),
      );
    }
    // 다른 엔진이 방금 묶음으로 옮겼을 수 있음
    final movedBundle = await _storage.read(key: StorageKeys.sessionBundle);
    return movedBundle == null ? null : _decode(movedBundle);
  }

  /// 깨진 묶음은 로그인 안 됨
  static AuthSession? _decode(String bundle) {
    try {
      final fields = jsonDecode(bundle) as Map<String, dynamic>;
      return AuthSession(
        accessToken: fields[_accessField] as String,
        refreshToken: fields[_refreshField] as String,
        memberUuid: fields[_memberField] as String,
        nickname: fields[_nicknameField] as String? ?? '',
        authProvider: SocialProvider.fromServerValue(
          fields[_providerField] as String?,
        ),
        loginId: fields[_loginIdField] as String?,
      );
    } catch (_) {
      return null;
    }
  }

  /// 저장 못 한 새 토큰이 있으면 다시 저장 시도 > 그 세션 사용
  Future<AuthSession?> _applyUnsaved(AuthSession? stored) async {
    final unsaved = _unsaved;
    if (unsaved == null) return stored;
    if (stored?.refreshToken != unsaved.replacedRefreshToken) {
      _unsaved = null;
      return stored;
    }
    if (await _tryWrite(unsaved.session)) _unsaved = null;
    return unsaved.session;
  }

  /// 캐시 버리고 저장소에서 다시 읽기 (Android 잠금화면 엔진·앱 엔진이 같은 저장소를 쓰고 서로 토큰을 회전함, #1071)
  Future<AuthSession?> reload() {
    _isLoaded = false;
    _cache = null;
    return read();
  }

  /// 로그인 직후 전체 세션 저장 (실패는 예외: 로그인 실패로 보임)
  Future<void> save(AuthSession session) async {
    await _write(session);
    _unsaved = null;
    _cache = session;
    _isLoaded = true;
  }

  /// 재발급 결과 반영. 세션이 없으면 아무것도 하지 않는다.
  /// 서버는 이미 회전함 > 저장이 실패해도 예외 없이 메모리의 새 토큰을 씀 (옛 refreshToken 재전송 방지)
  Future<void> updateTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    final current = await read();
    if (current == null) return;
    final next = current.withTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
    // 1회 재시도 (일시적인 키체인·키스토어 오류)
    if (await _tryWrite(next) || await _tryWrite(next)) {
      _unsaved = null;
    } else {
      _unsaved = (
        session: next,
        replacedRefreshToken:
            _unsaved?.replacedRefreshToken ?? current.refreshToken,
      );
    }
    _cache = next;
    _isLoaded = true;
  }

  Future<bool> _tryWrite(AuthSession session) async {
    try {
      await _write(session);
      return true;
    } catch (error) {
      AppLogger.warn('auth', 'session write failed : ${error.runtimeType}');
      return false;
    }
  }

  /// 묶음 한 번 쓰기 > 옛 키 정리 (정리 실패는 무시: 묶음이 우선)
  Future<void> _write(AuthSession session) async {
    await _storage.write(
      key: StorageKeys.sessionBundle,
      value: jsonEncode({
        _accessField: session.accessToken,
        _refreshField: session.refreshToken,
        _memberField: session.memberUuid,
        _nicknameField: session.nickname,
        _providerField: session.authProvider?.serverValue,
        _loginIdField: session.loginId,
      }),
      iOptions: _writeIosOptions,
    );
    try {
      for (final key in _legacyKeys) {
        await _storage.delete(key: key, iOptions: _anyAccessibilityIosOptions);
      }
    } catch (_) {}
  }

  /// 닉네임이 바뀌었을 때 저장된 세션에 반영한다. 세션이 없으면 아무것도 하지 않는다.
  Future<void> updateNickname(String nickname) async {
    // 다른 엔진이 회전한 토큰을 캐시의 옛 값으로 덮지 않게 다시 읽음
    final current = await reload();
    if (current == null) return;
    await save(current.withNickname(nickname));
  }

  /// 로그아웃 또는 세션 만료 시 전체 삭제.
  Future<void> clear() async {
    for (final key in _sessionKeys) {
      await _storage.delete(key: key, iOptions: _anyAccessibilityIosOptions);
    }
    _unsaved = null;
    _cache = null;
    _isLoaded = true;
  }

  /// 다시 읽어도 소용없는 오류인가: Android 복호화 키 소실만 (iOS 키체인 오류는 잠김 등 일시 오류)
  static bool _isUnrecoverableReadError(Object error) {
    if (error is! PlatformException) return false;
    final errorText = '${error.message} ${error.details}';
    return _unrecoverableAndroidErrorMarkers.any(errorText.contains);
  }
}

final tokenStoreProvider = Provider<TokenStore>((ref) => TokenStore());
