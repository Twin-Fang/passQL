import 'dart:async';

import 'package:dio/dio.dart';

import '../error/app_exception.dart';
import '../error/error_code.dart';
import '../logging/app_logger.dart';
import 'auth_session.dart';
import 'token_reissue_client.dart';
import 'token_store.dart';

/// 모든 API 요청에 Bearer 토큰을 붙이고, 401 이면 토큰을 재발급해 한 번 재시도한다.
///
/// - `/auth/*` 요청은 토큰 없이 호출되므로 건드리지 않는다.
/// - 동시에 여러 요청이 401 을 받아도 재발급은 한 번만 수행하고 결과를 공유한다.
///   (refreshToken 이 회전되므로 중복 호출하면 두 번째가 실패해 로그아웃될 수 있다.)
/// - 401 판정·재발급은 메모리 캐시가 아닌 저장소 값 기준 (Android 잠금화면 엔진과 저장소 공유, #1071)
/// - 요청은 보낸 로그인 세션 안에서만 이어 감: 로그인이 바뀌면 재시도·토큰 저장 없이 다시 시도 안내
/// - 재발급까지 실패하면 세션을 지우고 [onSessionExpired] 로 로그인 화면 전환을 알린다.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.tokenStore,
    required this.tokenReissueClient,
    required this.retryDio,
    required this.onSessionExpired,
  });

  final TokenStore tokenStore;
  final TokenReissueClient tokenReissueClient;

  /// 재시도에 쓰는 Dio. 원본 요청과 같은 인스턴스(인터셉터 포함)를 넘긴다.
  final Dio retryDio;
  final void Function() onSessionExpired;

  // RequestOptions.extra: 재발급 후 재시도한 요청 표시 (재시도는 1회만)
  static const _retriedExtraKey = 'auth_retried';

  // RequestOptions.extra: 처음 보낼 때의 로그인 세션 구분값
  static const _loginSessionExtraKey = 'auth_login_session';

  // 로그인이 바뀐 뒤의 안내 (화면이 남아 있을 때만 보임)
  static const loginChangedMessage = '로그인 정보가 바뀌었어요. 다시 시도해 주세요.';

  /// 로그인 세션별 진행 중인 재발급. 성공 시 새 accessToken, 실패 시 null.
  final Map<String, Future<String?>> _refreshingByLoginSession = {};

  bool _isAuthPath(RequestOptions options) => options.path.startsWith('/auth/');

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isAuthPath(options)) {
      final session = await tokenStore.read();
      if (session != null) {
        // 재시도 요청 (토큰 재발급 뒤, 연결 실패 뒤): 그 사이 로그인이 바뀌었으면 보내지 않음
        if (_isOtherLoginSession(options, session)) {
          return handler.reject(
            _loginChanged(DioException(requestOptions: options)),
          );
        }
        options.extra[_loginSessionExtraKey] = session.loginSessionKey;
        options.headers['Authorization'] = 'Bearer ${session.accessToken}';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;

    // 401 이 아니거나, 인증 경로이거나, 이미 한 번 재시도한 요청이면 그대로 전달한다.
    if (!isUnauthorized ||
        _isAuthPath(options) ||
        options.extra[_retriedExtraKey] == true) {
      return handler.next(err);
    }

    // 이 요청이 나간 뒤 다른 요청·다른 엔진이 이미 토큰을 갱신했다면(보낸 토큰 != 저장소 토큰),
    // 재발급을 또 하지 않고 저장소 토큰으로 먼저 재시도한다. 옛 refreshToken 재사용(서버가 전체 세션 폐기)을 막는다.
    final current = await tokenStore.reload();
    if (_isOtherLoginSession(options, current)) {
      return handler.next(_loginChanged(err));
    }
    final sent = options.headers['Authorization'];
    final hasNewerStoredToken =
        current != null &&
        sent != null &&
        sent != 'Bearer ${current.accessToken}';
    if (hasNewerStoredToken) {
      try {
        return handler.resolve(await _retryWith(options, current.accessToken));
      } on DioException catch (exception) {
        if (exception.response?.statusCode != 401) {
          return handler.next(exception);
        }
        // 저장소 토큰도 만료 (다른 엔진이 회전한 뒤 시간이 지남, #1262) > 재발급으로 이어감
      }
    }

    // 로그아웃 상태 > 이어 보낼 세션 없음
    if (current == null) return handler.next(err);
    final newAccessToken = await _refreshOnce(current.loginSessionKey);
    // 재발급을 기다리는 동안 로그인이 바뀜
    if (_isOtherLoginSession(options, await tokenStore.reload())) {
      return handler.next(_loginChanged(err));
    }
    if (newAccessToken == null) {
      return handler.next(err);
    }
    try {
      handler.resolve(await _retryWith(options, newAccessToken));
    } on DioException catch (exception) {
      handler.next(exception);
    }
  }

  /// 요청을 보낸 뒤 다른 로그인으로 바뀌었는지 (로그아웃 상태, 로그인 없이 보낸 요청은 false)
  bool _isOtherLoginSession(RequestOptions options, AuthSession? session) {
    final sentLoginSession = options.extra[_loginSessionExtraKey];
    return sentLoginSession != null &&
        session != null &&
        sentLoginSession != session.loginSessionKey;
  }

  /// 앞 로그인의 요청 중단 > 화면에는 다시 시도 안내
  DioException _loginChanged(DioException source) => source.copyWith(
    error: const AppException(
      code: ErrorCode.cancelled,
      message: loginChangedMessage,
    ),
  );

  /// [accessToken] 으로 원본 요청 재전송 (재시도 표시 > 재시도 요청의 401 은 다시 재발급하지 않음)
  Future<Response<dynamic>> _retryWith(
    RequestOptions options,
    String accessToken,
  ) {
    options.extra[_retriedExtraKey] = true;
    options.headers['Authorization'] = 'Bearer $accessToken';
    // FormData 는 한 번 전송하면 재사용 불가 > 복제본으로 재전송
    if (options.data is FormData) {
      options.data = (options.data as FormData).clone();
    }
    return retryDio.fetch<dynamic>(options);
  }

  /// 재발급을 한 번만 수행하고, 동시에 대기 중인 요청들이 같은 결과를 받게 한다.
  Future<String?> _refreshOnce(String loginSessionKey) {
    return _refreshingByLoginSession[loginSessionKey] ??=
        _doRefresh(loginSessionKey).whenComplete(() {
          _refreshingByLoginSession.remove(loginSessionKey);
        });
  }

  Future<String?> _doRefresh(String loginSessionKey) async {
    // 저장소 최신 refreshToken 으로 (다른 엔진이 회전했을 수 있음)
    final session = await tokenStore.reload();
    if (session == null || session.loginSessionKey != loginSessionKey) {
      return null;
    }

    try {
      final result = await tokenReissueClient.reissue(session.refreshToken);
      // 그 사이 로그인이 바뀌었으면 받은 토큰을 버림 (새 로그인 세션에 저장하지 않음)
      final sessionAfterReissue = await tokenStore.reload();
      if (sessionAfterReissue?.loginSessionKey != loginSessionKey) return null;
      await tokenStore.updateTokens(
        accessToken: result.accessToken,
        refreshToken: result.refreshToken,
      );
      return result.accessToken;
    } on DioException catch (exception) {
      final status = exception.response?.statusCode;
      // 서버가 refreshToken 을 거부했을 때만(401/403) 세션을 지운다 → 다시 로그인해야 한다.
      // 네트워크 끊김, 타임아웃, 5xx 는 일시적일 수 있으므로 로그인을 유지하고 원래 오류만 전달한다.
      if (status == 401 || status == 403) {
        // 그 사이 다른 엔진이 갱신했으면 세션 유지하고 새 토큰 사용
        final latest = await tokenStore.reload();
        // 다른 로그인으로 바뀜 > 그 세션은 건드리지 않음
        if (latest != null && latest.loginSessionKey != loginSessionKey) {
          return null;
        }
        if (latest != null && latest.refreshToken != session.refreshToken) {
          return latest.accessToken;
        }
        await tokenStore.clear();
        onSessionExpired();
      }
      return null;
    } catch (error) {
      // 그 밖의 오류(응답 해석 등)도 대기 중인 요청은 끝냄
      AppLogger.warn('auth', 'reissue failed : ${error.runtimeType}');
      return null;
    }
  }
}
