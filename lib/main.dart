import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/localization.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/config/fcm/firebase_options.dart';
import 'common/const/capture_toast.dart';
import 'config/fcm/fcm_message_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
  final RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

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
  loggerNoStack.d("Handling a background message: ${message.notification?.title.toString()}");
  loggerNoStack.d("Handling a background message: ${message.notification?.body.toString()}");
  loggerNoStack.d("Handling a background message: ${message.data?.toString()}");
  logger.d("Handling a background message: ${message.messageId}");
}

class PlandarOwnerApp extends ConsumerStatefulWidget {
  final RemoteMessage? initialMessage;
  const PlandarOwnerApp({
    this.initialMessage,
    super.key,
  });

  @override
  ConsumerState<PlandarOwnerApp> createState() => _PlandarOwnerAppState();
}

class _PlandarOwnerAppState extends ConsumerState<PlandarOwnerApp> with WidgetsBindingObserver {
  static const platform = MethodChannel('co.kr.plandarowner.app/capture');

  @override
  void initState() {
    super.initState();

    if (widget.initialMessage != null) {
      // ① 첫 번째 프레임 이후에 실행
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(initialMessageProvider.notifier).state = widget.initialMessage;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return MaterialApp.router(
          scaffoldMessengerKey: scaffoldMessengerKey,
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white, // 라이트 테마 색상
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: backColor2,
              selectedItemColor: blue100,
              unselectedItemColor: grey400,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.white,
              titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, Colors.black),
            ),
            // 추가적인 라이트 테마 설정
          ),
          darkTheme: ThemeData(
            scaffoldBackgroundColor: Colors.black, // 다크 테마 색상
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: backColor2,
              selectedItemColor: blue100,
              unselectedItemColor: grey400,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.black,
              titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, Colors.white),
            ),
            // 추가적인 다크 테마 설정
          ),
          themeMode: mode, // ValueListenableBuilder의 mode를 사용
          debugShowCheckedModeBanner: false,
          routerConfig: routerConfig,
          localizationsDelegates: [
            // delegate from flutter_localization
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,

            // delegate from localization package.
            //json-file
            LocalJsonLocalization.delegate,
            //or map
            MapLocalization.delegate,
          ],
          supportedLocales: const [
            Locale('ko', 'KR'),
            Locale('en', 'US'),
          ],
          localeResolutionCallback: (locale, supportedLocales) {
            if (supportedLocales.contains(locale)) {
              return locale;
            }

            if (locale?.languageCode == 'ko') {
              return Locale('ko', 'KR');
            }

            return Locale('en', 'US');
          },
          title: '점주앱',
        );
      },
    );
  }
}
