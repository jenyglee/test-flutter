import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kDebugMode, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../common/const/router.dart';
import '../../common/utils/data_utils.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();

  factory NavigationService() {
    return _instance;
  }

  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

class DefaultFirebaseOptions {
  final _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  Timer? _replyDebounce;
  // late SplashModel splashModel;

  // 앱 백그라운드나 종료됬을때 terminated
  Future<void> setupInteractedMessage(BuildContext context) async {
    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      handleMessage(context, initialMessage);
    }

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      loggerNoStack.w("onMessageOpenedApp 실행됨");
      handleMessage(context, event);
    });
  }

  void handleMessage(BuildContext context, RemoteMessage message) async {
    bool _hasExecuted = false;
    loggerNoStack.d("알림을 클릭했습니다");
    loggerNoStack.f(message.notification?.title.toString());
    loggerNoStack.f(message.notification?.body.toString());
    loggerNoStack.f(message.data['noticeId'].toString());
    loggerNoStack.f(message.data['categoryName'].toString());
    loggerNoStack.f(message.data['TYPE'].toString());
    final id = message.data['noticeId'];
    final categoryname = message.data['categoryName'];
    final type = message.data['TYPE'];
    final marketingOrderId = message.data['marketingOrderId'];

    // ========================================================================
    final noticeId = message.data['noticeId'];
    final parentReplyId = message.data['parentReplyId'];
    final childReplyId = message.data['childReplyId'];

    loggerNoStack.f("noticeId 값은 : $noticeId");
    loggerNoStack.f("parentReplyId 값은 : $parentReplyId");
    loggerNoStack.f("childReplyId 값은 : $childReplyId");

    loggerNoStack.f("id 값은 : $id");
    loggerNoStack.f("categoryName 값은 : $categoryname");
    loggerNoStack.f("TYPE 값은 : $type");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final isSuccessLogin = prefs.getBool(LOGIN_COMPLETE_KEY);
    final isAutoLogin = prefs.getBool(AUTO_LOGIN_KEY);

    switch (type) {
      case "POST":
        loggerNoStack.i("POST Clicked");
        if (isSuccessLogin == null || isSuccessLogin == false) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            navigatorKey.currentContext?.pushReplacementNamed(splashRouteName);
          });
        } else if (id == null && categoryname == null) {
          loggerNoStack.f("아이디랑 카테고리 null");
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            // navigatorKey.currentContext?.pushNamed(homeRouteName);
            navigatorKey.currentContext?.pushNamed(splashRouteName);
          });
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            // 0.5초 딜레이 추가
            await Future.delayed(Duration(milliseconds: 1000));

            loggerNoStack.f("아이디랑 카테고리 있음");
            navigatorKey.currentContext?.pushNamed(
              homeDetailRouteName,
              pathParameters: {
                "id": '$id',
                "categoryName": '$categoryname',
              },
              extra: {
                "type": "POST",
              },
            );
          });
        }
        return;
      case "MANUAL":
        loggerNoStack.i("MANUAL Clicked");
        if (isSuccessLogin == null || isSuccessLogin == false) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            navigatorKey.currentContext?.pushReplacementNamed(splashRouteName);
          });
        } else if (id == null && categoryname == null) {
          loggerNoStack.f("아이디랑 카테고리 null");
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            // navigatorKey.currentContext?.pushNamed(homeRouteName);
            navigatorKey.currentContext?.pushNamed(splashRouteName);
          });
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            // 0.5초 딜레이 추가
            await Future.delayed(Duration(milliseconds: 1000));
            loggerNoStack.f("아이디랑 카테고리 있음");
            navigatorKey.currentContext?.pushNamed(
              homeDetailRouteName,
              pathParameters: {
                "id": '$id',
                "categoryName": '$categoryname',
              },
              extra: {
                "type": "MANUAL",
              },
            );
          });
        }
        return;
      case "MARKETING":
        loggerNoStack.i("MARKETING Clicked");
        loggerNoStack.f("Category Name : $categoryname");
        if (isSuccessLogin == null || isSuccessLogin == false) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            navigatorKey.currentContext?.pushReplacementNamed(splashRouteName);
          });
        }
        return;
      case "REPLY":
        loggerNoStack.i("REPLY Clicked");

        // 디바운스 기간 설정 (예: 500밀리초)
        const debounceDuration = Duration(milliseconds: 500);

        // 기존 Timer가 활성화되어 있다면 무시
        if (_replyDebounce?.isActive ?? false) {
          loggerNoStack.w("REPLY 이벤트가 디바운스 중입니다.");
          return;
        }

        // 새로운 Timer 설정
        _replyDebounce = Timer(debounceDuration, () async {
          try {
            // 1초 딜레이 추가
            await Future.delayed(Duration(milliseconds: 1000));

            loggerNoStack.f("Reply 댓글 이동에 대해");

            // 페이지 이동
            await navigatorKey.currentContext?.pushNamed(
              homeDetailRouteName,
              pathParameters: {
                "id": '$id',
                "categoryName": '$categoryname',
              },
              extra: {
                "noticeId": noticeId,
                "parentReplyId": parentReplyId,
                "childReplyId": childReplyId,
              },
            );

            // 페이지 이동 직후 즉시 실행할 추가 동작
            await Future.delayed(Duration(milliseconds: 1300)); // 필요한 경우 딜레이 추가
            await logAndExecuteReplyAction(noticeId, parentReplyId, childReplyId);
            loggerNoStack.i("추가 동작 실행됨");
          } catch (e) {
            loggerNoStack.e("REPLY 케이스에서 오류 발생: $e");
          }
        });
        return;

      case "COMPLETE":
        loggerNoStack.i("COMPLETE Clicked");
        if (isSuccessLogin == null || isSuccessLogin == false) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            navigatorKey.currentContext?.pushNamed(loginRouteName);
          });
        } else {
          loggerNoStack.i("COMPLETE Clicked");
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            context.pushNamed(loginStoreRouteName, pathParameters: {
              "prevRoute": "login",
            });
          });
        }
        return;
      case "REFUSAL":
        loggerNoStack.i("REFUSAL Clicked");
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          navigatorKey.currentContext?.pushNamed(loginRouteName);
        });
        return;

      /*     case "REGISTER_REFUSAL":
        loggerNoStack.i("REGISTER_REFUSAL Clicked");
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          navigatorKey.currentContext?.pushNamed(loginRouteName);
        });
        return;
      case "REGISTER_COMPLETE":
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          navigatorKey.currentContext?.pushNamed(loginRouteName);
        });
        loggerNoStack.i("REGISTER_COMPLETE Clicked");
        return;*/
      // 마케팅 오더 답변 클릭
      case "MARKETING_ORDER_REPLY":
        loggerNoStack.i("MARKETING_ORDER_REPLY Clicked");
        loggerNoStack.f("MARKETING_ORDER_REPLY Clicked :: ${marketingOrderId}");

        WidgetsBinding.instance.addPostFrameCallback((_) async {
          await Future.delayed(Duration(milliseconds: 2000));

          loggerNoStack.f("아이디랑 카테고리 있음");
          await navigatorKey.currentContext?.pushNamed(
            marketingOrderDetail,
            pathParameters: {
              "id": '$marketingOrderId',
            },
          );
        });
      default:
        return;
    }
  }

  Future<void> logAndExecuteReplyAction(
      String noticeId, String parentReplyId, String childReplyId) async {
    loggerNoStack.w(
      "Reply Action 실행 - noticeId: $noticeId, parentReplyId: $parentReplyId, childReplyId: $childReplyId",
    );

    // 여기서 원하는 추가 동작을 정의할 수 있습니다.
    // 예: 특정 UI 업데이트, 네트워크 요청 등
  }

  Future<void> initNotifications(BuildContext context) async {
    loggerNoStack.i('Info message');
    logger.d("initNotifications 실행됨");

    requestNotificationPermission();

    FirebaseMessaging.onBackgroundMessage(handleBakcgroundMessage);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      if (kDebugMode) {
        logger.i("메시지 받았냐?");
        loggerNoStack.d(message.notification?.title.toString());
        loggerNoStack.d(message.notification?.body.toString());
      }

      loggerNoStack.d(message.notification?.android);
      loggerNoStack.d(message.notification?.title.toString());
      final id = message.data['id'];
      final test = message.data['test'];
      print('id를 보여줘 : $id');
      print('test를 보여줘 : $test');

      if (Platform.isAndroid) {
        initLocalNotification(context, message);
        showNotification(message);
      }

      if (Platform.isIOS) {
        forgroundMessage();
      }
    });
  }

  void initLocalNotification(BuildContext context, RemoteMessage message) async {
    loggerNoStack.w("initLocalNotification 실행");
    var androidInitializationSettings = const AndroidInitializationSettings('@mipmap/ic_launcher');
    var iOSInitializationSettings = const DarwinInitializationSettings();
    final InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iOSInitializationSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (payload) async {
        loggerNoStack.w("initLocalNotification 데이터 여기 받나요");
        payload.toString();
        loggerNoStack.w("데이터 여기 받나요 ~~~??");
        handleMessage(context, message);
      },
    );
  }

  Future forgroundMessage() async {
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> showNotification(RemoteMessage message) async {
    loggerNoStack.i("show notification 실행");
    loggerNoStack.i(message.notification?.title.toString());

    AndroidNotificationChannel androidNotificationChannel = AndroidNotificationChannel(
      Random.secure().nextInt(100000).toString(),
      'high_importance_channel',
      importance: Importance.max,
    );

    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      androidNotificationChannel.id.toString(),
      androidNotificationChannel.name.toString(),
      icon: '@mipmap/ic_launcher',
      // styleInformation: BigPictureStyleInformation(
      // DrawableResourceAndroidBitmap(''),
      // largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      // contentTitle: '이미지 알림',
      // summaryText: '이미지를 포함한 알림',
      // ),
      channelDescription: 'This channel is used for important notifications',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );

    Future.delayed(Duration.zero, () {
      _flutterLocalNotificationsPlugin.show(
        0,
        message.notification!.title.toString(),
        message.notification!.body.toString(),
        notificationDetails,
      );
    });
  }

  Future<void> isTokenRefresh() async {
    _firebaseMessaging.onTokenRefresh.listen((event) async {
      loggerNoStack.d("TokenRefresh : $event");
      event.toString();
      if (event.isNotEmpty) {
        // await initDeviceInfo();
      }
    });
  }

  Future<String?> checkDeviceID() async {
    final String mobileId = await getMobileId();
    // print('mobileId : $mobileId');
    loggerNoStack.i('mobileId : $mobileId');
    return mobileId;
  }

  Future<String?> checkAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final String appVersion = packageInfo.version;
    // print('appVersion : $appVersion');
    return appVersion;
  }

  void requestNotificationPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("user granted permission");
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print("user granted provisional permission");
    } else {
      print("user declined or has not accepted permission");
    }
  }

  @pragma('vm:entry-point')
  Future<void> handleBakcgroundMessage(RemoteMessage message) async {
    print('Title : ${message.notification?.title}');
    print('Title : ${message.notification?.body}');
    print('Title : ${message.data}');
    final id = message.data['id'];
    final title = message.data['title'];
    print('데이터를 보여줘 : $id');
    print('타이틀을 보여줘 : $title');
    if (id != null && title != null) {
      // checkToken(context!, id, title);
      logger.d("checkToken 실행됨");
    }
  }

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        print("current platform is android");
        return android;
      case TargetPlatform.iOS:
        print("current platform is ios");
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCQ-fXa95t3gmZQA7HYbsj7QBLYX9u2JiU',
    appId: '1:78250002277:android:a638ec401c4cb94f39c38c',
    messagingSenderId: '78250002277',
    projectId: 'plandar-owner',
    storageBucket: 'plandar-owner.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD5BGuIjGxssP0HQIjrMXbz4GFRrgabiKQ',
    appId: '1:78250002277:ios:5c02e2af59e93e0639c38c',
    messagingSenderId: '78250002277',
    projectId: 'plandar-owner',
    storageBucket: 'plandar-owner.appspot.com',
    iosBundleId: 'kr.co.huuimcm.plandarowner.plandar',
  );
}
