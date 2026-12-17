import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/logging/app_logger.dart';
import 'core/network/dio_client.dart';

/// Firebase 시작을 기다리는 최대 시간 (지나면 앱을 먼저 열고 시작은 뒤에서 계속)
const Duration firebaseStartTimeout = Duration(seconds: 5);

/// 두 진입점(main·lockScreenMain) 공통 시작 준비: .env > 서버 주소 확인
/// 서버 주소 누락은 첫 요청이 아니라 시작 시점에 실패
Future<void> prepareAppEnvironment() async {
  await dotenv.load(fileName: '.env');
  readBackendBaseUrl();
}

/// Firebase 시작: 초기화 > 서비스 시작 (실패·지연에도 앱은 열림, #1281)
Future<void> startFirebase(
  List<Future<void> Function()> serviceStarters, {
  Future<void> Function() initializeFirebase = _initializeFirebaseApp,
}) => _initializeThenStart(
  initializeFirebase,
  serviceStarters,
).timeout(firebaseStartTimeout, onTimeout: () {});

// google-services.json / GoogleService-Info.plist 설정으로 초기화 (같은 프로세스 두 번째 엔진이면 기존 앱 재사용)
Future<void> _initializeFirebaseApp() => Firebase.initializeApp();

Future<void> _initializeThenStart(
  Future<void> Function() initializeFirebase,
  List<Future<void> Function()> serviceStarters,
) async {
  // 초기화 실패 > 서비스 전부 생략 (기본 구현이 아무것도 하지 않음)
  if (!await _isStepSucceeded(initializeFirebase)) return;
  // 서비스별 실패 격리
  await Future.wait<bool>(serviceStarters.map(_isStepSucceeded));
}

Future<bool> _isStepSucceeded(Future<void> Function() step) async {
  try {
    await step();
    return true;
  } catch (error, stackTrace) {
    AppLogger.error('firebase', error, stackTrace);
    return false;
  }
}
