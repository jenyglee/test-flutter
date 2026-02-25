import 'dart:async'; // Timer를 위한 import
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notice/component/button_circle.dart';
import 'package:plandar/notice/model/notice_detail_model.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/notice/repository/notice_repository.dart';
import 'package:plandar/reply/provider/comment_list_provider.dart';
import 'package:plandar/reply/template/reply_template.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:url_launcher/url_launcher.dart'; // 외부 브라우저 열기 위한 패키지 추가
import 'package:flutter_svg/flutter_svg.dart';

/// Provider for the notice ID
final noticeIdProvider = StateProvider<String>((ref) {
  return ''; // 초기값 설정
});

// 글씨 크기 변경량을 관리하는 StateProvider
final fontSizeDeltaProvider = StateProvider<int>((ref) => 0);
int _fontSizeDelta = 0; // 초기 상태는 0

// 글씨 크기 비율을 계산하는 Provider
final fontSizePercentageProvider = Provider<String>((ref) {
  final updateData = ref.watch(fontSizeDeltaProvider);
  switch (updateData) {
    case -4:
      return "50%";
    case -2:
      return "75%";
    case 0:
      return "100%";
    case 2:
      return "150%";
    case 4:
      return "200%";
    default:
      return "100%";
  }
});

// StateProvider for managing the speaking state
final isSpeakingProvider = StateProvider<bool>((ref) => false);

class HomeDetailScreen extends ConsumerStatefulWidget {
  final String postId;
  final String categoryName;

// Optional parameters
  final String? noticeId;
  final String? parentReplyId;
  final String? childReplyId;
  final String? type;

  const HomeDetailScreen({
    super.key,
    required this.postId,
    required this.categoryName,
    this.noticeId,
    this.parentReplyId,
    this.childReplyId,
    this.type,
  });

  @override
  ConsumerState<HomeDetailScreen> createState() => _HomeDetailScreenState();
}

class _HomeDetailScreenState extends ConsumerState<HomeDetailScreen> {
  bool _isSkipAction = false;
  double _currentSpeechRate = 1.0;
  late Future<NoticeDetailModel> future;
  String? _plainText; // HTML 파싱 후 순수 텍스트 저장
  final FlutterTts tts = FlutterTts();
  final TextEditingController con = TextEditingController();
  late String? isParentReplyId;
  final GlobalKey<ScaffoldState> _replyTemplateScaffoldKey = GlobalKey<ScaffoldState>();
  OverlayEntry? _overlayEntry;

  InAppWebViewController? controller;

  Uri myUrl = Uri.parse("https://prod-admin.plandar.co.kr:3099/detail");
// Uri myUrl = Uri.parse("http://dev-admin.plandar.co.kr:3009/detail");
  bool isLoading = false;
  final GlobalKey _onTapSecondKey = GlobalKey();

// 문단 관리
  List<String> paragraphs = []; // 각 문단을 저장할 List
  int currentParagraphIndex = 0; // 현재 재생 중인 문단 인덱스
  bool isParagraphsInitialized = false; // 문단 초기화 플래그

// 추가 상태 변수
  bool showButton = true;
  int previousScrollY = 0;
  Timer? _scrollEndTimer; // 스크롤 종료 타이머

// 추가: persistent TTS 컨트롤 UI 표시 여부
  bool _showTtsControl = false;

  @override
  void initState() {
    super.initState();
    if (Platform.isIOS) {
      _setIOSCategory();
    }

    if (widget.parentReplyId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        // Delay for 0.6 seconds
        await Future.delayed(Duration(milliseconds: 600));
        _openReplyModal();
      });
    }

    tts.setLanguage("ko-KR");
    tts.setSpeechRate(0.5);
    future = getDetailPage(widget.postId);

    tts.setStartHandler(() {
      ref.read(isSpeakingProvider.notifier).state = true;
    });

    tts.setCompletionHandler(() {
      if (_isSkipAction) {
        _isSkipAction = false; // 정지 후 플래그 초기화
        ref.read(isSpeakingProvider.notifier).state = false; // 실제로 정지된 경우에만 false로 바꿈
        return;
      }
      currentParagraphIndex++;
      if (currentParagraphIndex < paragraphs.length) {
        _playTts();
// 다음 문장으로 바로 넘어가므로 isSpeakingProvider 상태는 true 유지
      } else {
        loggerNoStack.i("모든 문단 재생 완료");
        currentParagraphIndex = 0;
        ref.read(isSpeakingProvider.notifier).state = false; // 끝났으니 실제로 정지
      }
    });
// 수정된 cancel handler
    tts.setCancelHandler(() {
      ref.read(isSpeakingProvider.notifier).state = false;
      loggerNoStack.i("setCancelHandler 완료");
// if (!_isSkipAction) {
//   currentParagraphIndex = 0;
// }
    });

    tts.setErrorHandler((msg) {
      ref.read(isSpeakingProvider.notifier).state = false;
      loggerNoStack.e("TTS 오류 발생: $msg");
      currentParagraphIndex = 0;
    });

    Future.microtask(() async {
      isParentReplyId = widget.parentReplyId;
      ref.read(noticeIdProvider.notifier).state = widget.postId;
      ref.read(commentProvider.notifier).clearComments();

      final data = await future;
      _plainText = TextUtils.extractTextFromHtml(data.contents);
      loggerNoStack.i("📄 Extracted plainText 길이: ${_plainText?.length}");
    });
  }

  Future _setIOSCategory() async {
    await tts.setIosAudioCategory(
      IosTextToSpeechAudioCategory.playback,
      [
        IosTextToSpeechAudioCategoryOptions.allowBluetooth,
        IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
        IosTextToSpeechAudioCategoryOptions.mixWithOthers,
      ],
    );
  }

// 기존 showModalBottomSheet를 사용하는 _showTtsControls()는 제거하고,
// TTS 컨트롤 UI 표시 여부를 토글하는 메서드를 추가합니다.
  void _toggleTtsControls() {
    setState(() {
      _showTtsControl = !_showTtsControl;
    });
  }

  @override
  void dispose() {
    _scrollEndTimer?.cancel();
    _removeOverlay();
    tts.stop();
    super.dispose();
  }

// 댓글 모달 오픈 메서드 (기존 그대로 유지)
  void _openReplyModal() {
    showModalBottomSheet(
      backgroundColor: backColor2,
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SafeArea(
          bottom: true,
          child: ReplyTemplate(
            noticeId: widget.noticeId,
            parentReplyId: isParentReplyId,
            childReplyId: widget.childReplyId,
          ),
        );
      },
    ).whenComplete(() async {
      loggerNoStack.e("댓글 모달 종료");
      await Future.delayed(Duration(milliseconds: 500));
      ref.read(commentProvider.notifier).clearComments();
      isParentReplyId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final commentTotalCount = ref.watch(commentTotalCountProvider);
    final maxWidth = MediaQuery.of(context).size.width;
    loggerNoStack.d("maxWidth : $maxWidth");

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_center_title_headphone_font,
        title: widget.categoryName,
        onBack: () async {
          ScaffoldMessenger.of(context).clearSnackBars();
          setState(() {
            isLoading = true;
          });
          await controller?.stopLoading();
// TTS를 즉시 중지하고 완료될 때까지 기다린 후 페이지를 닫음
          await _stopTts();
          context.pop();
        },
        disabled: _showTtsControl,
// 수정: showModalBottomSheet 대신 persistent UI 토글
        onTap: () {
          print("듣기 기능 !!!");
          _toggleTtsControls(); // 토글 상태를 먼저 변경합니다.
          if (_showTtsControl) {
// 컨트롤 UI가 보일 때 즉시 재생 시작
            _playTts();
          } else {
// 컨트롤 UI가 숨겨지면 즉시 정지
            _stopTts();
          }
        },

        onTapSecond: () async {
          _showOverlayMenu(context);
        },
        onConfirm: () async {
          tts.speak(con.text);
        },
      ),
      body: SafeArea(
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: CustomThemeMode.themeMode, // 테마 변경 감지
          builder: (context, mode, child) {
            return FutureBuilder<NoticeDetailModel>(
              future: future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting || isLoading) {
                  return Center(child: LoadingRotate());
                }
                if (snapshot.hasError) {
                  return Center(child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."));
                }
                if (!snapshot.hasData) {
                  return Center(child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."));
                }

                final data = snapshot.data!;

// 데이터가 받아지면 _plainText를 HTML 파싱 후 저장
                if (!isParagraphsInitialized) {
                  loggerNoStack.f("데이터를 받아옴");
                  loggerNoStack.i("게시글 상세 조회 Response: ${data.contents}");
                  _plainText = TextUtils.extractTextFromHtml(data.contents);
                  loggerNoStack.i("Extracted plainText: $_plainText");
                }

                return Stack(
                  children: [
                    Column(
                      children: [
                        Expanded(
                          child: InAppWebView(
                            initialSettings: InAppWebViewSettings(
                              useHybridComposition: false,
                              transparentBackground: true,
                              mediaPlaybackRequiresUserGesture: true,
                              javaScriptEnabled: true,
                              builtInZoomControls: false,
                              allowsInlineMediaPlayback: true,
                              useWideViewPort: true,
                            ),
                            initialUrlRequest: URLRequest(
                              url: WebUri.uri(myUrl),
                            ),
                            gestureRecognizers: Set()
                              ..add(
                                Factory<VerticalDragGestureRecognizer>(
                                  () => VerticalDragGestureRecognizer(),
                                ),
                              ),
// 외부 링크 클릭 시 외부 브라우저로 이동
                            shouldOverrideUrlLoading: (controller, navigationAction) async {
                              var uri = navigationAction.request.url;
                              if (uri != null &&
                                  (uri.scheme.startsWith("http") ||
                                      uri.scheme.startsWith("https"))) {
                                if (!isInternalLink(uri)) {
                                  if (navigationAction.navigationType ==
                                      NavigationType.LINK_ACTIVATED) {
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
                            onLoadStop: (controller, url) async {
                              setState(() {
                                isLoading = false;
                                loggerNoStack.i("onLoadStop - URL: $url");
                              });
                              await _loadHtml(url.toString(), maxWidth, data, mode);
// 텍스트 선택 비활성화 CSS 주입
                              await controller.evaluateJavascript(source: """
                                  var style = document.createElement('style');
                                  style.type = 'text/css';
                                  style.innerHTML = '* { -webkit-user-select: none; -moz-user-select: none; -ms-user-select: none; user-select: none; }';
                                  document.head.appendChild(style);
                                """);
// 복사 이벤트 차단 JavaScript 주입
                              await controller.evaluateJavascript(source: """
                                  document.addEventListener('copy', function(e) {
                                    e.preventDefault();
                                    alert('복사는 허용되지 않습니다.');
                                  });
                                """);
                            },
                            onScrollChanged: (controller, x, y) {
                              if (y > previousScrollY && showButton) {
                                setState(() {
                                  showButton = false;
                                });
                              } else if (y < previousScrollY && !showButton) {
                                setState(() {
                                  showButton = true;
                                });
                              }
                              previousScrollY = y;
                              _scrollEndTimer?.cancel();
                              _scrollEndTimer = Timer(Duration(milliseconds: 300), () {
                                if (!showButton) {
                                  setState(() {
                                    showButton = true;
                                  });
                                }
                              });
                            },
                            onWebViewCreated: (InAppWebViewController webViewController) {
                              controller = webViewController;
                              CustomThemeMode.themeMode.addListener(() {
                                ThemeMode newMode = CustomThemeMode.themeMode.value;
                                String themeString = newMode == ThemeMode.dark ? 'dark' : 'light';
                                controller?.evaluateJavascript(
                                    source: "applyTheme('$themeString')");
                              });
                            },
                            onJsAlert: (controller, jsAlertRequest) async {
                              return JsAlertResponse(
                                  handledByClient: true, action: JsAlertResponseAction.CONFIRM);
                            },
                            onConsoleMessage: (controller, consoleMessage) {
                              print(consoleMessage.message);
                            },
                            onJsConfirm: (controller, jsConfirmRequest) async {
                              return JsConfirmResponse(
                                  handledByClient: true, action: JsConfirmResponseAction.CONFIRM);
                            },
                          ),
                        ),
                      ],
                    ),
// 'MANUAL' 타입이 아니면 ButtonCircle 표시 (기존 그대로)
                    if (widget.type != "MANUAL" || widget.type == null)
                      Positioned(
                        bottom: _showTtsControl ? 90 : 16,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: AnimatedOpacity(
                            opacity: showButton ? 1.0 : 0.0,
                            duration: Duration(milliseconds: 300),
                            child: Container(
                              width: 164,
                              height: 50,
                              child: ButtonCircle(
                                onPress: _openReplyModal,
                                count: commentTotalCount,
                              ),
                            ),
                          ),
                        ),
                      ),
// 추가: persistent TTS 컨트롤 UI (배경 스크롤 유지)
                    if (_showTtsControl)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
// 필요 시 터치 시 숨기려면 onTap에서 _toggleTtsControls 호출
                          onTap: () {
// 예를 들어, 컨트롤 영역 외부 터치 시 숨기도록 할 수도 있음.
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: grey800,
                              borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
                            ),
                            padding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                            ),
                            child: ValueListenableBuilder<ThemeMode>(
                              valueListenable: CustomThemeMode.themeMode,
                              builder: (BuildContext context, ThemeMode mode, Widget? child) {
                                return Consumer(
                                  builder: (context, ref, _) {
                                    bool isSpeaking = ref.watch(isSpeakingProvider);
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
// 상단 드래그 핸들 (옵션)
                                        Container(
                                          width: 40,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: grey800,
                                            borderRadius: BorderRadius.circular(2),
                                          ),
                                        ),
                                        SizedBox(height: 8),
// 배속 셀렉터와 컨트롤 버튼
                                        Stack(
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: DropdownButtonHideUnderline(
                                                child: DropdownButton2<double>(
                                                  isExpanded: false,
                                                  value: _currentSpeechRate,
                                                  onChanged: (newRate) {
                                                    if (newRate == null) return;
                                                    // 1) 상태 업데이트
                                                    setState(() => _currentSpeechRate = newRate);
                                                    // 2) TTS 속도 세팅 (패키지에 따라 offset 보정)
                                                    tts.setSpeechRate(newRate - 0.5);

                                                    // 3) 만약 지금 재생 중이라면, 즉시 정지 → 다시 재생
                                                    final isSpeaking = ref.read(isSpeakingProvider);
                                                    if (isSpeaking) {
                                                      _isSkipAction = true; // skip flag
                                                      tts.stop(); // 즉시 정지
                                                      Future.delayed(Duration(milliseconds: 100),
                                                          () {
                                                        _playTts(); // 같은 문단을 새 속도로 재생
                                                        _isSkipAction = false;
                                                      });
                                                    } else {
                                                      // 재생 중이 아니면, 속도 변경 안내 음성 혹은 바로 재생
                                                      tts.speak("배속 ${newRate} 배");
                                                    }
                                                  },

// ──────────────── 버튼(접힌 상태) 스타일 ────────────────
                                                  buttonStyleData: const ButtonStyleData(
                                                    width: 130, // 버튼 자체 폭 고정
                                                    padding: EdgeInsets.zero,
                                                    decoration: BoxDecoration(),
                                                  ),

// ──────────────── 화살표 아이콘 스타일 ────────────────
                                                  iconStyleData: const IconStyleData(
                                                    iconSize: 0, // 아이콘 자리 없애기
                                                    iconEnabledColor: Colors.transparent,
                                                    iconDisabledColor: Colors.transparent,
                                                  ),

// ──────────────── 드롭다운(펼친 상태) 스타일 ────────────────
                                                  dropdownStyleData: DropdownStyleData(
                                                    width: 130, // 메뉴 폭도 동일하게 고정
                                                    direction: DropdownDirection.right,
                                                    padding: EdgeInsets.zero,
                                                    decoration: BoxDecoration(
                                                      color: backColor2,
                                                      borderRadius: BorderRadius.circular(5),
                                                    ),
                                                    offset: const Offset(15, 200),
                                                    isOverButton: false,
                                                    useSafeArea: true,
                                                  ),

// ──────────────── 개별 아이템 스타일 ────────────────
                                                  menuItemStyleData: const MenuItemStyleData(
                                                    padding: EdgeInsets.only(
                                                      left: 0,
                                                      right: 0,
                                                      top: 0,
                                                      bottom: 0,
                                                    ),
                                                  ),

// ─ collapsed 상태에서 보여질 위젯 ────────────────────
                                                  selectedItemBuilder: (context) {
                                                    return [0.8, 1.0, 1.2, 1.4].map((rate) {
                                                      final label = rate == 0.8
                                                          ? "0.5x"
                                                          : rate == 1.0
                                                              ? "1.0x"
                                                              : rate == 1.2
                                                                  ? "1.5x"
                                                                  : "2.0x";
                                                      return Container(
                                                        alignment: Alignment.centerLeft,
                                                        width: 130,
                                                        padding: const EdgeInsets.only(
                                                            top: 10, bottom: 5, left: 25),
                                                        child: Text(label,
                                                            style: PlandarTextStyles.getTextStyle(
                                                                PlandarTextStyle.body3, white)),
                                                      );
                                                    }).toList();
                                                  },

// ───────────────────────────────────────────────────────
                                                  items: [0.8, 1.0, 1.2, 1.4]
                                                      .asMap()
                                                      .entries
                                                      .map((entry) {
                                                    final idx = entry.key;
                                                    final rate = entry.value;
                                                    final label = rate == 0.8
                                                        ? "0.5x"
                                                        : rate == 1.0
                                                            ? "1.0x"
                                                            : rate == 1.2
                                                                ? "1.5x"
                                                                : "2.0x";
                                                    return DropdownMenuItem<double>(
                                                      value: rate,
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        width: 130,
                                                        padding:
                                                            const EdgeInsets.symmetric(vertical: 5),
                                                        decoration: idx == 0
                                                            ? null
                                                            : BoxDecoration(
                                                                border: Border(
                                                                    top: BorderSide(
                                                                        color: grey600,
                                                                        width: 0.5)),
                                                              ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 20),
                                                          child: Text(label,
                                                              style: PlandarTextStyles.getTextStyle(
                                                                  PlandarTextStyle.body3, white)),
                                                        ),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
// 중앙의 재생/정지, 이전, 다음 버튼들
                                            Align(
                                              alignment: Alignment.center,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    iconSize: 40,
                                                    icon: SvgPicture.asset(
                                                      'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/rewind.svg',
                                                    ),
                                                    onPressed: isSpeaking ? _skipBackward : null,
                                                    tooltip: "이전 문단",
                                                  ),
                                                  const Gap(10),
                                                  IconButton(
                                                    iconSize: 40,
                                                    icon: isSpeaking
                                                        ? Semantics(
                                                            label: "정지",
                                                            child: SvgPicture.asset(
                                                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/play_stop.svg',
                                                            ),
                                                          )
                                                        : Semantics(
                                                            label: "재생",
                                                            child: SvgPicture.asset(
                                                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/play.svg',
                                                            ),
                                                          ),
                                                    onPressed: isSpeaking ? _stopTts : _playTts,
                                                    tooltip: isSpeaking ? "정지" : "재생",
                                                  ),
                                                  const Gap(10),
                                                  IconButton(
                                                    iconSize: 40,
                                                    icon: SvgPicture.asset(
                                                      'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/fast_forward.svg',
                                                    ),
                                                    onPressed: isSpeaking ? _skipForward : null,
                                                    tooltip: "다음 문단",
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

// 내부 링크 판별 함수
  bool isInternalLink(Uri uri) {
    final String internalDomain = "prod-admin.plandar.co.kr";
    return uri.host.contains(internalDomain);
  }

// _loadHtml: 테마 모드에 따라 HTML에 필요한 데이터를 주입
  Future<void> _loadHtml(
      String url, double maxWidth, NoticeDetailModel data, ThemeMode mode) async {
    String themeString = mode == ThemeMode.dark ? 'dark' : 'light';
    final jsonString = jsonEncode({
      "device_width": maxWidth - 32,
      "NoticeDetailResponse": {
        "description": "게시글 상세 조회 Response",
        "title": data.title,
        "organization": data.organization,
        "createdDate": data.createdDate,
        "hits": data.hits,
        "contents": data.contents,
        "theme": themeString,
      }
    });
    if (controller != null) {
      await Future.delayed(Duration(milliseconds: 200));
      loggerNoStack.i("게시글 상세 조회 Response: ${data.contents}");
      controller?.evaluateJavascript(source: "window.appToWeb($jsonString)");
      controller?.evaluateJavascript(source: "window.getLastUrl('$url')");
    }
  }

  Future<NoticeDetailModel> getDetailPage(String _noticeId) async {
    loggerNoStack.w("홈디테일 getDetailPage 실행");
    loggerNoStack.i("noticeId is $_noticeId");
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    final resp = await repository.getNoticeDetail(noticeId: _noticeId);
    try {
      if (resp.code == "S200") {
        loggerNoStack.i("응답 성공!!!");
        loggerNoStack.i("noticeId is $_noticeId");
        loggerNoStack.i(resp.data!.title);
        loggerNoStack.i(resp.data!.contents);
        ref.read(commentTotalCountProvider.notifier).state = resp.data?.replyCount ?? 0;
        return resp.data!;
      } else {
        loggerNoStack.e("게시글 상세 조회 에러: ${resp.message}");
        return resp.data!;
      }
    } on DioException catch (e) {
      loggerNoStack.w('게시글 상세 조회 에러: ${e.response?.data["message"] ?? e.message}');
      loggerNoStack.e('자료실 목록 새로고침 실패: ${e.message}');
      return NoticeDetailModel(
        noticeId: 0,
        title: '',
        organization: '',
        createdDate: '',
        hits: 0,
        contents: '',
      );
    } catch (e) {
      loggerNoStack.e('예기치 못한 오류: $e');
      return NoticeDetailModel(
        noticeId: 0,
        title: '',
        organization: '',
        createdDate: '',
        hits: 0,
        contents: '',
      );
    }
  }

// TTS 재생: 문단 단위로 재생
  void _playTts() async {
// 이 조건문을 제거하여, 정지 후 재생 버튼이 누르면 currentParagraphIndex에 따른 재생이 시작되게 합니다.
// if (ref.read(isSpeakingProvider)) {
//   _stopTts();
//   return;
// }

// _plainText가 비어있으면 읽을 내용이 없음 처리
    if (_plainText == null || _plainText!.isEmpty) {
      loggerNoStack.w("⚠️ _plainText가 비어 있습니다: $_plainText");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("음성으로 읽을 내용이 없습니다.")),
      );
      return;
    }

// 만약 문단 리스트가 비어있다면 _plainText에서 문단 분리 수행
    if (paragraphs.isEmpty) {
      paragraphs = _plainText!
          .split(RegExp(r'\n{2,}|\r\n{2,}'))
          .map((p) => p.trim())
          .where((p) => p.isNotEmpty)
          .toList();
      if (paragraphs.isEmpty) {
        paragraphs = _plainText!
            .split(RegExp(r'\n'))
            .map((p) => p.trim())
            .where((p) => p.isNotEmpty)
            .toList();
      }
// currentParagraphIndex는 기존 값을 유지하도록 합니다.
      loggerNoStack.i("📌 문단 초기화 완료 (${paragraphs.length}개)");
    }

    if (paragraphs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("읽을 문단이 없습니다.")),
      );
      return;
    }

    if (currentParagraphIndex < paragraphs.length) {
      loggerNoStack.i("▶️ 재생 시작 - 문단 ${currentParagraphIndex + 1}/${paragraphs.length}");
      await tts.speak(paragraphs[currentParagraphIndex]);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("마지막 문단입니다.")),
      );
    }
  }

  Future<void> _stopTts() async {
    _isSkipAction = true; // 정지 요청 flag 설정
    await tts.stop();
    ref.read(isSpeakingProvider.notifier).state = false;
  }

// 이전 문단으로 건너뛰기 (수정됨)
  void _skipBackward() {
    loggerNoStack.w("이전 문단으로 건너뛰기");
    if (currentParagraphIndex > 0) {
      _isSkipAction = true;
      tts.stop(); // await 제거하여 즉시 진행
      setState(() {
        currentParagraphIndex--;
      });
// 짧은 딜레이 후 바로 재생 시작 (예: 50ms)
      Future.delayed(Duration(milliseconds: 300), () {
        _playTts();
        _isSkipAction = false;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("이미 첫 번째 문단입니다.")),
      );
    }
  }

// 다음 문단으로 건너뛰기 (수정됨)
  void _skipForward() {
    loggerNoStack.w("다음 문단으로 건너뛰기");
    if (currentParagraphIndex < paragraphs.length - 1) {
      _isSkipAction = true;
      tts.stop(); // await 제거하여 즉시 진행
      setState(() {
        currentParagraphIndex++;
      });
// 짧은 딜레이 후 바로 재생 시작 (예: 50ms)
      Future.delayed(Duration(milliseconds: 300), () {
        _playTts();
        _isSkipAction = false;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("이미 마지막 문단입니다.")),
      );
    }
  }

// 오버레이 메뉴 표시 메서드
  void _showOverlayMenu(BuildContext context) {
    if (_overlayEntry != null) {
      return;
    }
    loggerNoStack.i("오버레이 메뉴 표시");
    double statusBarHeight = MediaQuery.of(context).padding.top;
    double appBarHeight = kToolbarHeight;
    double overlayTop = statusBarHeight + appBarHeight + 2;
    double overlayRight = 5;

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          _removeOverlay();
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.transparent,
              ),
            ),
            Positioned(
              top: overlayTop,
              right: overlayRight,
              child: Material(
                elevation: 4.0,
                color: Colors.transparent,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: backColor2,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
// 글씨 작게 버튼
                        Semantics(
                          label: "글씨 작게",
                          child: InkWell(
                            onTap: () {
                              _adjustFontSize(-2);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                              alignment: Alignment.center,
                              child: Text(
                                "가",
                                style: PlandarTextStyles.getTextStyle(
                                    PlandarTextStyle.body10, grey100),
                              ),
                            ),
                          ),
                        ),
                        VerticalDivider(
                          color: grey700,
                          thickness: 1,
                          width: 20,
                        ),
// 현재 글씨 크기 표시
                        Consumer(
                          builder: (context, ref, _) {
                            final fontSizeDelta = ref.watch(fontSizeDeltaProvider);
                            return Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                              alignment: Alignment.center,
                              child: Text(
                                "${_getFontSizePercentage(fontSizeDelta)}%",
                                style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.body11,
                                  grey100,
                                ),
                              ),
                            );
                          },
                        ),
                        VerticalDivider(
                          color: grey700,
                          thickness: 1,
                          width: 20,
                        ),
// 글씨 크게 버튼
                        Semantics(
                          label: "글씨 크게",
                          child: InkWell(
                            onTap: () {
                              _adjustFontSize(2);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                              alignment: Alignment.center,
                              child: Text(
                                "가",
                                style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.body11,
                                  grey100,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    Overlay.of(context)!.insert(_overlayEntry!);
  }

// 오버레이 제거 메서드
  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      loggerNoStack.i("오버레이 메뉴 제거");
    }
  }

  int _getFontSizePercentage(int delta) {
    switch (delta) {
      case -4:
        return 50;
      case -2:
        return 75;
      case 0:
        return 100;
      case 2:
        return 150;
      case 4:
        return 200;
      default:
        return 100;
    }
  }

  void _adjustFontSize(int delta) {
    setState(() {
      if ((_fontSizeDelta + delta) <= 4 && (_fontSizeDelta + delta) >= -4) {
        _fontSizeDelta += delta;
        loggerNoStack.i("현재 글씨 크기 변경량: $_fontSizeDelta");
        ref.read(fontSizeDeltaProvider.notifier).state = _fontSizeDelta;
        if (delta > 0) {
          loggerNoStack.i("글씨 크기를 크게 합니다. $delta");
          controller?.evaluateJavascript(source: "adjustFontSize(2)");
        } else {
          controller?.evaluateJavascript(source: "adjustFontSize(-2)");
        }
        print("현재 글씨 크기 변경량: $_fontSizeDelta");
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("글씨 크기 조절 한계에 도달했습니다.")),
        );
      }
    });
  }
}
