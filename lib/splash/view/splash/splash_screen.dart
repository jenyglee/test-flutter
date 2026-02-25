import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/provider/mbti_provider.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/splash/repository/splash_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/utils/data_utils.dart';
import 'package:plandar/common/utils/permission_utils.dart';
import 'package:plandar/config/fcm/firebase_options.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';

final deviceIDProvider = StateProvider<String?>((ref) => null);
final appVersionProvider = StateProvider<String?>((ref) => null);
final fcmTokenProvider = StateProvider<String?>((ref) => null);
String _authStatus = 'Unknown';
var _deviceType = "";
final _firebaseMessaging = FirebaseMessaging.instance;

Future<void> resetMBTIPopupShown() async {
  loggerNoStack.w("resetMBTIPopupShown 실행");
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('hasShownMBTIPopup', false);
}

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});
  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  final storage = FlutterSecureStorage();
  DefaultFirebaseOptions defaultFirebaseOptions = DefaultFirebaseOptions();
  late Future<void> _initDeviceInfoFuture;
  late StreamSubscription<String> _tokenRefreshSubscription;

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("SplashScreen initState 실행");
    defaultFirebaseOptions.initNotifications(context);
    resetMBTIPopupShown();
    PermissionUtils.permissionNotificationCheck();

    // 플랫폼별 초기화
    if (Platform.isAndroid) {
      _initDeviceInfoFuture = _initAndroid();
    } else {
      _initDeviceInfoFuture = _initIOS();
    }

    // 모든 플랫폼에서 토큰 갱신 이벤트 구독
    _tokenRefreshSubscription =
        FirebaseMessaging.instance.onTokenRefresh.listen((String newToken) async {
      loggerNoStack.f("FCM Token refreshed: $newToken");
      ref.read(fcmTokenProvider.notifier).state = newToken;
      await Future.delayed(const Duration(milliseconds: 500)); // 0.5초 딜레이
      await updateTokenOnServer(newToken);
    });
  }

  // 업데이트된 토큰을 서버에 전달하는 함수 (토큰 갱신 시 사용)
  Future<void> updateTokenOnServer(String token) async {
    loggerNoStack.f("updateTokenOnServer 실행");
    try {
      final deviceID = ref.read(deviceIDProvider.notifier).state ?? "";
      final appVersion = ref.read(appVersionProvider.notifier).state ?? "";
      final deviceType = Platform.isIOS ? 'IOS' : 'ANDROID';

      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = SplashRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

      // 여기서는 repository.postDeviceInfo 엔드포인트를 사용해 토큰을 업데이트합니다.
      final resp = await repository.postDeviceInfo(
        fcmToken: token,
        deviceNumber: deviceID,
        appVersion: appVersion,
        deviceType: deviceType,
      );
      if (resp.code == "S200") {
        loggerNoStack.f("updateTokenOnServer Success");
      } else {
        loggerNoStack.w("updateTokenOnServer failed: ${resp.message}");
      }
    } on DioException catch (e) {
      logger.e("updateTokenOnServer error: $e");
    }
  }

  Future<void> _initAndroid() async {
    // Android API 레벨 검사
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    int sdkVersion = androidInfo.version.sdkInt;
    loggerNoStack.f("현재의 SDK 버전은 $sdkVersion 입니다.");
    if (sdkVersion < 29) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return PopupBasic(
            title: "안내",
            content: "해당 기기는 지원하지 않는 안드로이드 버전입니다.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              exit(0);
            },
          );
        },
      );
    }
    // Android는 initPlugin() 불필요하므로 바로 디바이스 정보를 초기화
    await initDeviceInfo();
  }

  Future<void> _initIOS() async {
    // iOS는 App Tracking Transparency 초기화 후 디바이스 정보 초기화
    await initPlugin();
    await initDeviceInfo();
  }

  @override
  void dispose() {
    _tokenRefreshSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          themeMode: mode,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: Scaffold(
            backgroundColor: mode == ThemeMode.dark ? Colors.black : Colors.white,
            body: FutureBuilder(
              future: _initDeviceInfoFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Lottie.asset('assets/animations/lottie_owner.json'),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                      style: TextStyle(color: mode == ThemeMode.dark ? Colors.white : Colors.black),
                    ),
                  );
                } else {
                  return Center(
                    child: Lottie.asset('assets/animations/lottie_owner.json'),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }

  // iOS에서 App Tracking Transparency 초기화
  Future<void> initPlugin() async {
    final TrackingStatus status = await AppTrackingTransparency.trackingAuthorizationStatus;
    setState(() => _authStatus = '$status');
    if (status == TrackingStatus.notDetermined) {
      await Future.delayed(const Duration(milliseconds: 200));
      final TrackingStatus newStatus = await AppTrackingTransparency.requestTrackingAuthorization();
      setState(() => _authStatus = '$newStatus');
    }
    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    print("UUID: $uuid");
  }

  // 디바이스 정보 초기화 및 백엔드 전송
  Future<void> initDeviceInfo() async {
    try {
      await Future.wait([
        checkDeviceID(),
        checkAppVersion(),
        getFCMToken(), // 토큰은 상태 업데이트만 수행
      ]);
      // 초기 등록 시 postDeviceInfo()를 한 번만 호출
      await postDeviceInfo();
    } catch (e) {
      logger.e('Error during initialization: $e');
      context.goNamed(loginRouteName);
    }
  }

  // FCM 토큰 가져오기 (토큰 상태 업데이트만 수행)
  Future<void> getFCMToken() async {
    loggerNoStack.f("getFCM Token 실행");
    try {
      bool isSim = await isSimulator();
      if (isSim) {
        loggerNoStack.f("시뮬레이터에서는 FCM 토큰을 가져오지 않습니다. 더미 토큰을 설정합니다.");
        ref.read(fcmTokenProvider.notifier).state = "simulator_dummy_token";
        return;
      }
      String? token;
      if (Platform.isIOS) {
        String? apnsToken;
        int retryCount = 0;
        const int maxRetries = 5;
        while (apnsToken == null && retryCount < maxRetries) {
          loggerNoStack.f("APNS 토큰 대기: $apnsToken");
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          loggerNoStack.f("APNS 토큰 값: $apnsToken");
          if (apnsToken == null) {
            await Future.delayed(Duration(seconds: 1));
            retryCount++;
          }
        }
        if (apnsToken != null) {
          token = await FirebaseMessaging.instance.getToken();
        } else {
          loggerNoStack.f("APNs 토큰을 가져오지 못했습니다.");
        }
      } else {
        token = await FirebaseMessaging.instance.getToken();
      }
      if (token != null) {
        ref.read(fcmTokenProvider.notifier).state = token;
        loggerNoStack.f("FCM Token: $token");
      } else {
        loggerNoStack.f("FCM 토큰을 가져오지 못했습니다. 더미 토큰을 설정합니다.");
        ref.read(fcmTokenProvider.notifier).state = "no_token_available";
      }
    } catch (e) {
      logger.e('Error getting FCM Token: $e');
      if (!await isSimulator()) {
        throw Exception('Failed to get FCM Token');
      } else {
        ref.read(fcmTokenProvider.notifier).state = "error_fetching_token";
      }
    }
  }

  // 시뮬레이터 여부 확인 (iOS)
  Future<bool> isSimulator() async {
    if (!Platform.isIOS) return false;
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    return !iosInfo.isPhysicalDevice;
  }

  Future<void> checkDeviceID() async {
    try {
      final String mobileId = await getMobileId();
      ref.read(deviceIDProvider.notifier).state = mobileId;
    } catch (e) {
      logger.e('Error checking Device ID: $e');
      throw Exception('Failed to check Device ID');
    }
  }

  Future<void> checkAppVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final String appVersion = packageInfo.version;
      ref.read(appVersionProvider.notifier).state = appVersion;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('appVersion', appVersion);
    } catch (e) {
      logger.e('Error checking App Version: $e');
      throw Exception('Failed to check App Version');
    }
  }

  // 백엔드에 디바이스 정보를 전송 (초기 등록용)
  Future<void> postDeviceInfo() async {
    loggerNoStack.i("postDeviceInfo 실행");
    try {
      _deviceType = Platform.isIOS ? 'IOS' : 'ANDROID';
      final deviceID = ref.read(deviceIDProvider.notifier).state ?? "";
      final fcmToken = ref.read(fcmTokenProvider.notifier).state ?? "";
      final appVersion = ref.read(appVersionProvider.notifier).state ?? "";
      loggerNoStack.i(
          "deviceID: $deviceID, fcmToken: $fcmToken, appVersion: $appVersion, deviceType: $_deviceType");
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = SplashRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

      // 시뮬레이터나 오류 토큰의 경우 dummy_token으로 처리
      String finalFcmToken = fcmToken;
      if (fcmToken == "simulator_dummy_token" ||
          fcmToken == "no_token_available" ||
          fcmToken == "error_fetching_token") {
        finalFcmToken = "dummy_token";
      }

      final resp = await repository.postDeviceInfo(
        fcmToken: finalFcmToken,
        deviceNumber: deviceID,
        appVersion: appVersion,
        deviceType: _deviceType,
      );

      loggerNoStack.f(resp);
      if (resp.code == "S200" && resp.data != null) {
        loggerNoStack.f("postDeviceInfo Success");
        loggerNoStack.f("Store URL: ${resp.data?.storeUrl}");
        loggerNoStack.f("Forced Update: ${resp.data?.forcedUpdate}");
        loggerNoStack.f("hasMBTI: ${resp.data?.hasMBTI}");
        ref.read(statusMbtiProvider.notifier).setMbti("${resp.data?.hasMBTI}");
        if (resp.data!.forcedUpdate == true) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return PopupBasic(
                title: "업데이트 안내",
                content: "안정적인 서비스 사용을 위해\n최신 버전으로 업데이트 해주세요.",
                buttonTextFirst: _deviceType == "IOS" ? "App Store로 이동" : "Play Store로 이동",
                onPressFirst: () {
                  _launchURL(resp.data!.storeUrl);
                },
              );
            },
          );
        } else {
          ref.read(statusMbtiProvider.notifier).setMbti("${resp.data?.hasMBTI}");
          checkToken();
        }
      } else {
        throw Exception('Failed to post device info');
      }
    } on DioException catch (e) {
      logger.e('Error posting device info: $e');
      throw Exception('Failed to post device info');
    }
  }

  void checkToken() async {
    loggerNoStack.f("checkToken START");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      final isSuccessLogin = prefs.getBool(LOGIN_COMPLETE_KEY);
      final isAutoLogin = prefs.getBool(AUTO_LOGIN_KEY);
      if (isAutoLogin == false || isAutoLogin == null) {
        context.pushReplacementNamed(loginRouteName);
        defaultFirebaseOptions.setupInteractedMessage(context);
        return;
      }
      if (isSuccessLogin == true) {
        final storageRefreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
        final storageAccessToken = await storage.read(key: ACCESS_TOKEN_KEY);
        final dio = Dio();
        try {
          final response = await dio.get(
            ApiEndpoints.token_check.value,
            options: Options(headers: {
              'authorization': storageAccessToken,
              'Cookie': 'refresh_token=$storageRefreshToken;',
            }),
          );
          final String accessToken = response.headers['authorization']![0];
          final String refreshToken =
              response.headers.map['set-cookie']![0].split('refresh_token=')[1].split("; ")[0];
          storage.write(key: REFRESH_TOKEN_KEY, value: refreshToken);
          storage.write(key: ACCESS_TOKEN_KEY, value: accessToken);
          defaultFirebaseOptions.setupInteractedMessage(context);
          context.pushReplacementNamed(rootTabRouteName);
        } on DioException catch (e) {
          loggerNoStack.w("로그인이 최종 완료되어 있지 않습니다. 로그인 페이지로 이동합니다.");
          prefs.setBool(LOGIN_COMPLETE_KEY, false);
          context.pushReplacementNamed(loginRouteName);
        }
      } else {
        context.pushReplacementNamed(loginRouteName);
      }
    } catch (e) {
      logger.e('Error checking token: $e');
    }
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}

Future<void> requestPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
    provisional: false,
  );
  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }
}
