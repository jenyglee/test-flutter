import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/fcm/firebase_options.dart';
import 'package:plandar/config/flavors.dart';
import 'package:plandar/main.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlavorConfig(
    flavor: Flavor.production,
    name: 'PROD',
    apiBaseUrl: 'https://prod-owner.plandar.co.kr',
    // showDebugBanner: false,
    // reportErrors: true,
    // sentryDsn: 'https://your-production-sentry-dsn',
  );

  // 시스템 밝기 상태 감지
  final Brightness systemBrightness =
      SchedulerBinding.instance.platformDispatcher.platformBrightness;

  // 시스템 밝기에 따라 초기 테마 설정
  if (systemBrightness == Brightness.dark) {
    CustomThemeMode.themeMode.value = ThemeMode.dark;
  } else {
    CustomThemeMode.themeMode.value = ThemeMode.light;
  }

  // Firebase 초기화
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 백그라운드 메시지 핸들러 설정
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  final RemoteMessage? initialMessage =
      await FirebaseMessaging.instance.getInitialMessage();

  // 토큰 리프레시 처리
  await DefaultFirebaseOptions().isTokenRefresh();

  // 앱 실행
  runApp(
    ProviderScope(
        child: PlandarOwnerApp(
      initialMessage: initialMessage,
    )),
  );
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  loggerNoStack.d(
      "Handling a background message: ${message.notification?.title.toString()}");
  loggerNoStack.d(
      "Handling a background message: ${message.notification?.body.toString()}");
  loggerNoStack.d("Handling a background message: ${message.data?.toString()}");
  logger.d("Handling a background message: ${message.messageId}");
}
