import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/const/secure_storage.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:riverpod/riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final dio = Dio();
  dio.options.headers['Content-Type'] = 'application/json';
  dio.interceptors.add(
    CustomInterceptor(storage: storage),
  );
  return dio;
});

class CustomInterceptor extends Interceptor {
  final FlutterSecureStorage storage;

  CustomInterceptor({
    required this.storage,
  });

  // 1. 요청 보낼때
  // 만약 요청의 Header에 accessToken: true라는 값이 있다면
  // 실제 토큰을 가져와서 (storage에서)
  // { authorization: $accessToken, refresh_token=$refreshToken }으로 헤더를 변경한다.
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    loggerNoStack.e('[REQ] [${options.method}}] ${options.uri}');

    // 요청 본문 출력
    // print('Request Body: ${options.data}');
    // loggerNoStack.f(options.headers['accessToken']);
    // loggerNoStack.f(options.headers['refreshToken']);

    if (options.headers['accessToken'] == null && options.headers['refreshToken'] == null) {
      final accessToken = await storage.read(key: ACCESS_TOKEN_KEY);
      final refreshToken = await storage.read(key: REFRESH_TOKEN_KEY);

      // accessToken이나 refreshToken이 null인 경우 기본값 설정
      final headers = {
        "authorization": accessToken ?? 'defaultAccessToken',
        'Cookie': 'refresh_token=${refreshToken ?? 'defaultRefreshToken'};',
        'Content-Type': 'application/json',
      };

      // 헤더에 설정
      options.headers.addAll({
        "authorization": "$accessToken",
        'Cookie': 'refresh_token=$refreshToken;',
        'Content-Type': 'application/json',
      });
    }

    if (options.headers['accessToken'] == 'true') {
      // accessToken='true'로 되어있는 키값 삭제
      options.headers.remove('accessToken');

      final accessToken = await storage.read(key: ACCESS_TOKEN_KEY);
      final refreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
      // loggerNoStack.f("accessToken : $accessToken");
      // loggerNoStack.f("refreshToken : $refreshToken");
      // 실제 토큰으로 대체
      options.headers.addAll({
        "authorization": "$accessToken",
        'Cookie': 'refresh_token=$refreshToken;',
        'Content-Type': 'application/json',
      });
    }

    if (options.headers['refreshToken'] == 'true') {
      // refreshToken='true'로 되어있는 키값 삭제
      options.headers.remove('refreshToken');
      final accessToken = await storage.read(key: ACCESS_TOKEN_KEY);
      final refreshToken = await storage.read(key: REFRESH_TOKEN_KEY);

      // 실제 토큰으로 대체
      options.headers.addAll({
        "authorization": "$accessToken",
        'Cookie': 'refresh_token=$refreshToken;',
        'Content-Type': 'application/json',
      });
    }

    return super.onRequest(options, handler);
  }

  // 2. 응답 받을때
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // print('[RES] [${response.requestOptions.method}] ${response.requestOptions.uri}');
    // logger.i('[RES] [${response.requestOptions.method}] ${response.requestOptions.uri}');
    loggerNoStack.d('[응답 전체] :: ${response}');
    super.onResponse(response, handler);
  }

  // 3. 에러가 났을때
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    loggerNoStack.d('[에러 전체] :: ${err}');
    loggerNoStack.d(err.response!.data);
    // if (err.response != null) {
    //   print("에러면 여기로 와라");
    //   final Map<String, dynamic> jsonResponse = err.response!.data;
    //   final errorResponse = ErrorResponse.fromJson(jsonResponse, (json) => json);
    //   // 에러 응답을 처리하는 추가적인 작업 수행
    //   // 예를 들어, 특정 에러 코드에 따른 처리 등
    //   print('Error message: ${errorResponse.message}');
    //   print('Error status: ${errorResponse.status}');
    //   print('Error code: ${errorResponse.code}');
    //   print('Error erros: ${errorResponse.errors}');
    //   return super.onError(err, handler);
    //   // ...
    // } else {
    //   // 서버로부터 응답을 받지 못한 경우 처리
    //   print('Error: ${err.message}');
    // }

    // super.onError(err, handler);

    // 401에러가 났을 때, 토큰을 재발급 받는 시도를하고, 토큰이 재발급 되면 다시 새로운 토큰으로 요청을 한다
    final storageAccessToken = await storage.read(key: ACCESS_TOKEN_KEY);
    final storageRefreshToken = await storage.read(key: REFRESH_TOKEN_KEY);

    // loggerNoStack.i("현재 가지고 있는 access토큰 : $storageAccessToken");
    // loggerNoStack.i("현재 가지고 있는 refresh토큰 : $storageAccessToken");

    // refresh token 아예 없으면
    // 에러를 던진다.
    if (storageRefreshToken == null) {
      // 에러를 던질 때는 handler.reject를 사용한다.
      print(err.message);
      return handler.reject(err);
    }

    final isStatus401 = err.response?.statusCode == 401;
    final isStatus403 = err.response?.statusCode == 403;

    final isPathRefresh = err.requestOptions.path == '/api/v1/token-check';

    if (isStatus401 && !isPathRefresh) {
      final dio = Dio();

      try {
        // loggerNoStack.f("이쪽으로 오긴하나");
        final response = await dio.get(
          '${BaseUrlConstants.baseUrl}/api/v1/token-check',
          options: Options(headers: {
            'authorization': storageAccessToken,
            'Cookie': 'refresh_token=$storageRefreshToken;',
          }),
        );
        // loggerNoStack.w("이쪽으로 오긴하나222");

        // 응답 결과 추출
        final data = response.data; // 응답 데이터
        final headers = response.headers; // 응답 헤더
        final statusCode = response.statusCode; // 상태 코드
        final statusMessage = response.statusMessage; // 상태 메시지

        // 응답 결과 출력

        // loggerNoStack.f('Data: $data ');
        // loggerNoStack.f('====================');
        // loggerNoStack.w('Headers: $headers');
        // loggerNoStack.w('====================');
        // loggerNoStack.e('Status Code: $statusCode');
        // loggerNoStack.e('====================');
        // loggerNoStack.e('Status Message: $statusMessage');
        // if (statusCode == 'C007') {
        //   loggerNoStack.i("에러 표시");
        // }

        // JSON 데이터에서 code 값 확인
        final String responseCode = data['code'];
        // loggerNoStack.w("응답코드 : $responseCode");
        if (responseCode == 'C007') {
          onLogout();
          // throw Exception("Token Valid Error: C007");
        }

        final String accessToken = response.headers['authorization']![0];
        final String refreshToken =
            response.headers.map['set-cookie']![0].split('refresh_token=')[1].split("; ")[0];

        storage.write(key: REFRESH_TOKEN_KEY, value: refreshToken);
        storage.write(key: ACCESS_TOKEN_KEY, value: accessToken);

        final options = err.requestOptions;

        // loggerNoStack.f("new AccessToken : $accessToken");
        // loggerNoStack.f("new RefreshToken : $refreshToken");

        // 토큰 변경하기
        options.headers.addAll({
          "authorization": "$accessToken",
          'Cookie': 'refresh_token=$storageRefreshToken;',
        });

        // 요청 재전송
        final newResponse = await dio.fetch(options);
        return handler.resolve(newResponse);
      } on DioException catch (e) {
        loggerNoStack.w("에러 메시지로 왔음");
        loggerNoStack.w(e.response!.statusCode);
        if (e.response!.statusCode == 401) {
          onLogout();
        }
        return handler.reject(e);
      }
    } else if (isStatus401) {
      onLogout();
    }
    super.onError(err, handler);
  }
}

void onLogout() async {
  loggerNoStack.w("로그아웃이 됩니다");
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.remove(LOGIN_COMPLETE_KEY);
  prefs.remove(AUTO_LOGIN_KEY);
  storage.deleteAll();

  // WebView 쿠키 삭제 (지무사 쇼핑몰 세션 동기화)
  try {
    final cookieManager = CookieManager.instance();
    final zimusaUrl = WebUri('https://huuimcm73.godomall.com');

    // 지무사 도메인의 모든 쿠키 삭제
    await cookieManager.deleteCookies(
      url: zimusaUrl,
      domain: '.huuimcm73.godomall.com',
    );
    loggerNoStack.i("지무사 쇼핑몰 WebView 쿠키 삭제 완료");
  } catch (e) {
    loggerNoStack.e("WebView 쿠키 삭제 실패: $e");
  }

  // Navigator를 사용하여 로그인 페이지로 이동
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    navigatorKey.currentContext?.replaceNamed(loginRouteName);
  });
}
