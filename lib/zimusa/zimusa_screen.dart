import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:tosspayments_widget_sdk_flutter/model/tosspayments_url.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';

class ZimusaScreen extends StatefulWidget {
  ZimusaScreen({
    super.key,
  });

  @override
  State<ZimusaScreen> createState() => _ZimusaScreenState();
}

class _ZimusaScreenState extends State<ZimusaScreen> {
  late InAppWebViewController _webViewController;
  double webProgress = 0;
  String? _accessToken;
  String? _defaultUA;
  bool _hasCapturedUA = false;

  @override
  void initState() {
    super.initState();

    _initToken();
  }

  Future<void> _initToken() async {
    _accessToken = await storage.read(key: ACCESS_TOKEN_KEY);
    loggerNoStack.f("🟢 Zimusa access token: $_accessToken");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_zimusa,
        title: "지무사 쇼핑몰",
        onBack: () => context.pop(),
        onTap: () => _webViewController.loadUrl(
          urlRequest: URLRequest(url: WebUri('https://m.zimusa.co.kr')),
        ),
      ),
      body: SafeArea(
        child: WillPopScope(
          onWillPop: () async {
            if (await _webViewController.canGoBack()) {
              _webViewController.goBack();
              return false;
            }
            return true;
          },
          child: Column(
            children: [
              if (webProgress < 1)
                LinearProgressIndicator(
                  value: webProgress,
                  backgroundColor: Colors.black,
                  valueColor: AlwaysStoppedAnimation(Colors.blue),
                ),
              Expanded(
                child: InAppWebView(
                  initialUrlRequest: URLRequest(url: WebUri('https://m.zimusa.co.kr')),
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    useShouldOverrideUrlLoading: true,
                    mediaPlaybackRequiresUserGesture: false,
                    allowsInlineMediaPlayback: true,
                    javaScriptCanOpenWindowsAutomatically: true,
                    resourceCustomSchemes: ['intent', 'market'],
                  ),
                  onWebViewCreated: (controller) {
                    _webViewController = controller;
                  },
                  onJsAlert: (controller, jsAlertRequest) async {
                    final msg = jsAlertRequest.message;
                    if (msg!.contains('회원님은 인증 대기중입니다.')) {
                      // 기본 Alert 대신 Flutter 다이얼로그로 처리
                      final confirmed = await showDialog<bool>(
                        context: context,
                        barrierDismissible: false, // 바깥 탭으로 닫히지 않도록
                        builder: (_) => AlertDialog(
                          title: Text('알림'),
                          content: Text(msg),
                          actions: [
                            TextButton(
                              onPressed: () async {
                                context.pop(); // 다이얼로그 닫기
                                context.pop(); // 다이얼로그 닫기
                              },
                              child: Text('확인'),
                            ),
                          ],
                        ),
                      );

                      if (confirmed == true) {
                        // “확인” 버튼 눌렀을 때 처리 로직
                        loggerNoStack.f("🟢 사용자 인증 대기 팝업 확인 눌림");
                        // 예: 인증 대기 화면으로 이동
                        context.push('/auth-pending');
                      }

                      // JS 쪽에는 confirm 리턴
                      return JsAlertResponse(
                        handledByClient: true,
                        action: JsAlertResponseAction.CONFIRM,
                      );
                    }

                    // 그 외 메시지는 기본 알림창 그대로 띄우기
                    return JsAlertResponse(
                      handledByClient: false,
                      action: JsAlertResponseAction.CONFIRM,
                    );
                  },
                  // ② 리소스 요청 단계에서 intent/market/kb-acp 스킴 가로채기
                  onLoadResourceWithCustomScheme: (controller, schemeRequest) async {
                    final uri = schemeRequest.url;
                    if (['intent', 'market', 'kb-acp', 'woori'].contains(uri.scheme)) {
                      // 네트워크 요청 멈추기
                      await controller.stopLoading();
                      // 빈 응답 반환 → 에러 페이지 생성 방지
                      return CustomSchemeResponse(
                        data: Uint8List.fromList([]),
                        contentType: 'text/plain',
                      );
                    }
                    return null;
                  },
                  shouldOverrideUrlLoading: (controller, action) async {
                    // ── ① TossPayments Intent URL → 앱스킴 처리 ──
                    final uri = action.request.url!;
                    final tossPolicy = _handleTossPaymentsUrl(uri.rawValue);
                    if (tossPolicy == NavigationActionPolicy.CANCEL) {
                      return NavigationActionPolicy.CANCEL;
                    }
                    if (Platform.isIOS) {
                      final uri = action.request.url;
                      if (uri != null && uri.scheme != 'http' && uri.scheme != 'https') {
                        // 모든 non‑http(s) 스킴은 외부 앱으로
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        }
                        return NavigationActionPolicy.CANCEL;
                      }
                      return NavigationActionPolicy.ALLOW;
                    } else {
                      final uri = action.request.url;
                      final url = uri?.rawValue ?? uri?.toString() ?? '';

                      if (uri?.fragment == 'none' && url.contains("basket")) {
                        // 2) fragment 없이 새 Uri 생성
                        final clean = Uri(
                          scheme: uri?.scheme,
                          host: uri?.host,
                          port: uri?.port,
                          path: uri?.path,
                          query: uri?.query, // query도 그대로 복사
                        );
                        // 3) 원래 로딩은 취소하고, 깨끗한 URL로 다시 로드
                        await controller.loadUrl(
                          urlRequest: URLRequest(url: WebUri(clean.toString())),
                        );
                        return NavigationActionPolicy.CANCEL;
                      }

                      // if (url.startsWith('intent://')) {
                      //   final frag = url.split('#Intent;').last;
                      //   final scheme = RegExp(r'scheme=([^;]+);').firstMatch(frag)?.group(1);
                      //   final pkg = RegExp(r'package=([^;]+);').firstMatch(frag)?.group(1);
                      //   final pathAndQ = url.substring('intent://'.length).split('#Intent;').first;
                      //
                      //   if (Platform.isAndroid && scheme != null) {
                      //     final deepLink = '$scheme://$pathAndQ';
                      //     try {
                      //       await AndroidIntent(
                      //         action: 'action_view',
                      //         data: deepLink,
                      //         flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
                      //       ).launch();
                      //     } catch (_) {
                      //       if (pkg != null) {
                      //         await AndroidIntent(
                      //           action: 'action_view',
                      //           data: 'market://details?id=$pkg',
                      //           flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
                      //         ).launch();
                      //       }
                      //     }
                      //   } else if (Platform.isIOS && scheme != null) {
                      //     final deepLink = '$scheme://$pathAndQ';
                      //     await launchUrl(Uri.parse(deepLink),
                      //         mode: LaunchMode.externalApplication);
                      //   }
                      //
                      //   return NavigationActionPolicy.CANCEL;
                      // }
                      return NavigationActionPolicy.ALLOW;
                    }
                  },
                  onLoadStart: (controller, url) {
                    setState(() => webProgress = 0);
                  },
                  onProgressChanged: (controller, progress) {
                    setState(() => webProgress = progress / 100);
                  },
                  onLoadStop: (controller, url) async {
                    setState(() => webProgress = 1);
                    final u = url?.toString() ?? '';

                    // 1) 최초 한 번만, JS로 실제 UA 가져오기
                    if (!_hasCapturedUA) {
                      try {
                        final rawUa =
                        await controller.evaluateJavascript(source: 'navigator.userAgent');
                        // runJavascriptReturningResult는 "..." 형태로 감싸서 옵니다
                        final ua =
                        (rawUa is String) ? rawUa.replaceAll(RegExp(r'^"|"$'), '') : null;
                        if (ua != null) {
                          _defaultUA = ua;
                          _hasCapturedUA = true;
                          loggerNoStack.f("📱 iOS system UA captured: $_defaultUA");
                          // 2) UA 토큰 모드가 필요하면 여기서 바로 설정
                          if (_accessToken != null) {
                            await controller.setSettings(
                              settings: InAppWebViewSettings(
                                userAgent: _accessToken,
                                javaScriptEnabled: true,
                                useShouldOverrideUrlLoading: true,
                                mediaPlaybackRequiresUserGesture: false,
                                allowsInlineMediaPlayback: true,
                                javaScriptCanOpenWindowsAutomatically: true,
                                resourceCustomSchemes: ['intent', 'market'],
                              ),
                            );
                            loggerNoStack.f("🔑 iOS ua set to token mode");
                          }
                        }
                      } catch (e) {
                        loggerNoStack.e("UA 캡처 실패: $e");
                      }
                    }

                    Future.delayed(const Duration(milliseconds: 250), () {
                      controller.evaluateJavascript(source: 'performLogin();');
                    });

                    Future.delayed(const Duration(milliseconds: 250), () {
                      loggerNoStack.f("JS toApp() 호출");
                      controller.evaluateJavascript(source: 'toApp();');
                    });

                    const target = 'https://m.zimusa.co.kr';
                    loggerNoStack.w("웹뷰 로드 완료: $u");

                    // 3) 장바구니/결제 페이지라면 defaultUA로 복원
                    if (u.contains('basket') || u.contains('order') || u.contains('orderform')) {
                      loggerNoStack.f("🛒 장바구니/주문 페이지 진입");
                      loggerNoStack.f("↩ defaultUA: $_defaultUA");
                      await controller.setSettings(
                        settings: InAppWebViewSettings(
                          userAgent: _defaultUA,
                          javaScriptEnabled: true,
                          useShouldOverrideUrlLoading: true,
                          mediaPlaybackRequiresUserGesture: false,
                          javaScriptCanOpenWindowsAutomatically: true,
                          allowsInlineMediaPlayback: true,
                          resourceCustomSchemes: ['intent', 'market'],
                        ),
                      );
                    } else if (u == target) {
                      loggerNoStack.w("완전 동일....");
                      await controller.setSettings(
                        settings: InAppWebViewSettings(
                          userAgent: _accessToken,
                          javaScriptEnabled: true,
                          useShouldOverrideUrlLoading: true,
                          mediaPlaybackRequiresUserGesture: false,
                          javaScriptCanOpenWindowsAutomatically: true,
                          allowsInlineMediaPlayback: true,
                          resourceCustomSchemes: ['intent', 'market'],
                        ),
                      );
                    }

                    // 4) JS 쿠키 토큰 주입 (필요하다면)
                    if (_accessToken != null) {
                      await controller.evaluateJavascript(
                          source: "setCookieToken('$_accessToken');");
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<NavigationActionPolicy> _handleTossPaymentsUrl(String url) async {
    final appScheme = ConvertUrl(url);
    if (appScheme.isAppLink()) {
      // 앱 실행은 비동기이므로 await 처리
      await appScheme.launchApp(mode: LaunchMode.externalApplication);
      return NavigationActionPolicy.CANCEL;
    }
    return NavigationActionPolicy.ALLOW;
  }
}
