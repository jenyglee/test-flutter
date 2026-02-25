import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/brand/model/brand_model.dart'; // BrandInfoDetailResponse 포함
import 'package:plandar/brand/repository/brand_repository.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:plandar/common/const/custom_theme.dart';

class BrandDetailScreen2 extends StatefulWidget {
  final String brandInfoId;
  final String brandTitle;

  const BrandDetailScreen2({
    Key? key,
    required this.brandTitle,
    required this.brandInfoId,
  }) : super(key: key);

  @override
  State<BrandDetailScreen2> createState() => _BrandDetailScreen2State();
}

class _BrandDetailScreen2State extends State<BrandDetailScreen2> {
  late Future<BrandInfoDetailResponse> _futureBrandDetail;
  InAppWebViewController? _webController;
  bool isLoading = true;

  // 원격 서버에서 준비된 상세 템플릿 URL
  final Uri detailUrl = Uri.parse("https://prod-admin.plandar.co.kr:3099/brand");

  Future<BrandInfoDetailResponse> _getBrandInfoDetail(String brandInfoId) async {
    try {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = BrandRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      loggerNoStack.i("브랜드 정보 상세 조회 요청: brandInfoId=${widget.brandInfoId}");
      final resp = await repository.getBrandInfoDetail(brandInfoId: brandInfoId);
      if (resp.code == "S200" && resp.data != null) {
        loggerNoStack.i("브랜드 정보 상세 조회 성공: ${resp.data}");
        return resp.data!;
      } else {
        loggerNoStack.e("브랜드 정보 상세 조회 에러: ${resp.message}");
        throw Exception('브랜드 정보 상세 조회 실패: ${resp.message}');
      }
    } on DioException catch (e) {
      loggerNoStack.e("브랜드 정보 상세 조회 DioException: ${e.message}");
      throw Exception(e.message);
    } catch (e) {
      loggerNoStack.e("브랜드 정보 상세 조회 예기치 못한 오류: $e");
      throw Exception(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("브랜드 아이디: ${widget.brandInfoId}");
    _futureBrandDetail = _getBrandInfoDetail(widget.brandInfoId);
  }

  /// onLoadStop에서 호출되어, 원격 페이지 내 정의된 window.appToWeb 및 window.getLastUrl에
  /// JSON 형식의 브랜드 상세 데이터를 전달합니다.
  Future<void> _loadHtml(
      String url, double maxWidth, BrandInfoDetailResponse data, ThemeMode mode) async {
    String themeString = mode == ThemeMode.dark ? 'dark' : 'light';
    final jsonString = jsonEncode({
      "device_width": maxWidth - 104,
      "BrandDetailResponse": {
        "brandTitle": widget.brandTitle,
        "brandInfoId": data.brandInfoId,
        "representationImage": data.representationImage,
        "contents": data.contents,
        "theme": themeString,
      }
    });

    if (_webController != null) {
      await Future.delayed(Duration(milliseconds: 200));
      loggerNoStack.i("웹뷰에 데이터 주입: $jsonString");
      // 원격 페이지에 window.appToWeb 함수가 정의되어 있어야 합니다.
      await _webController!.evaluateJavascript(source: "window.appToWeb($jsonString)");
      await _webController!.evaluateJavascript(source: "window.getLastUrl('$url')");
    }
  }

  // 내부 링크 판별 함수
  bool isInternalLink(Uri uri) {
    final String internalDomain = "prod-admin.plandar.co.kr";
    return uri.host.contains(internalDomain);
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: widget.brandTitle,
        onBack: () {
          context.pop();
        },
      ),
      body: SafeArea(
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: CustomThemeMode.themeMode,
          builder: (context, mode, child) {
            return FutureBuilder<BrandInfoDetailResponse>(
              future: _futureBrandDetail,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('데이터를 불러오지 못했습니다.'));
                }
                if (!snapshot.hasData) {
                  return Center(child: Text('데이터가 없습니다.'));
                }
                final detail = snapshot.data!;
                return InAppWebView(
                  initialUrlRequest: URLRequest(url: WebUri(detailUrl.toString())),
                  initialSettings: InAppWebViewSettings(
                    useHybridComposition: false,
                    javaScriptEnabled: true,
                    transparentBackground: true,
                    useWideViewPort: true,
                  ),
                  onWebViewCreated: (controller) {
                    _webController = controller;
                  },
                  shouldOverrideUrlLoading: (controller, navigationAction) async {
                    var uri = navigationAction.request.url;
                    if (uri != null &&
                        (uri.scheme.startsWith("http") || uri.scheme.startsWith("https"))) {
                      if (!isInternalLink(uri)) {
                        if (navigationAction.navigationType == NavigationType.LINK_ACTIVATED) {
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                            return NavigationActionPolicy.CANCEL;
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("해당 URL을 열 수 없습니다.")),
                            );
                            return NavigationActionPolicy.CANCEL;
                          }
                        }
                      }
                    }
                    return NavigationActionPolicy.ALLOW;
                  },
                  onCreateWindow: (controller, createWindowRequest) async {
                    // target="_blank" 등으로 새 창을 열 때도 외부 브라우저로
                    final uri = createWindowRequest.request.url;
                    if (uri != null && !isInternalLink(uri)) {
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      }
                      return true; // 새 WebView 생성하지 않음
                    }
                    return false; // 새 WebView 생성 (내부 링크일 때만)
                  },
                  onLoadStop: (controller, url) async {
                    setState(() {
                      isLoading = false;
                    });
                    await _loadHtml(url.toString(), maxWidth, detail, mode);
                  },
                  onConsoleMessage: (controller, consoleMessage) {
                    loggerNoStack.i("웹뷰 콘솔: ${consoleMessage.message}");
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
