// lib/archive/pages/file_detail_screen.dart
import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/view/more/archive/model/archive_detail_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/archive/repository/archive_repository.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notice/model/notice_detail_model.dart';
import 'package:plandar/notice/repository/notice_repository.dart';

class FileDetailScreen extends StatefulWidget {
  final String id;
  final String categoryName;

  const FileDetailScreen({
    super.key,
    required this.id,
    required this.categoryName,
  });

  @override
  State<FileDetailScreen> createState() => _FileDetailScreenState();
}

class _FileDetailScreenState extends State<FileDetailScreen> {
  late Future<ArchiveDetailModel> future;
  final FlutterTts tts = FlutterTts();
  final TextEditingController con = TextEditingController();
  InAppWebViewController? controller;

  Uri myUrl = Uri.parse("https://prod-admin.plandar.co.kr:3099/detail");
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    tts.setLanguage("ko-KR");
    tts.setSpeechRate(0.6);
    future = getDetailPage();
    loggerNoStack.f("아이디값 : ${widget.id}");
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width;
    loggerNoStack.d("maxWidth : $maxWidth");

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_center_title_download,
        title: widget.categoryName,
        onBack: () async {
          setState(() {
            isLoading = true;
          });
          await controller?.stopLoading();
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            context.pop();
          });
        },
        onTap: () async {
          loggerNoStack.i("파일 다운로드 시작");
          await _downloadFile(int.parse(widget.id));
          // tts.speak(con.text);
        },
      ),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return FutureBuilder<ArchiveDetailModel>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting || isLoading) {
                return Center(child: LoadingRotate());
              }
              if (snapshot.hasError) {
                loggerNoStack.e('에러: ${snapshot.error}');
                return Center(child: TextNotFound(value: '해당 게시글을 볼 수 있는 권한이 없습니다.'));
              }
              if (!snapshot.hasData) {
                return Center(child: TextNotFound(value: '데이터를 불러오지 못했습니다.'));
              }

              final data = snapshot.data!;
              return Stack(
                children: [
                  Column(
                    children: [
                      Expanded(
                        child: InAppWebView(
                          initialSettings: InAppWebViewSettings(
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
                          onLoadStop: (controller, url) async {
                            setState(() {
                              isLoading = false;
                            });
                            await _loadHtml(url.toString(), maxWidth, data, mode);
                          },
                          onWebViewCreated: (InAppWebViewController webViewController) {
                            controller = webViewController;

                            // 테마 변경 시 웹뷰에 반영
                            CustomThemeMode.themeMode.addListener(() {
                              ThemeMode newMode = CustomThemeMode.themeMode.value;
                              String themeString = newMode == ThemeMode.dark ? 'dark' : 'light';
                              controller?.evaluateJavascript(source: "applyTheme('$themeString')");
                            });
                          },
                          onJsAlert: (controller, jsAlertRequest) async {
                            return JsAlertResponse(
                              handledByClient: true,
                              action: JsAlertResponseAction.CONFIRM,
                            );
                          },
                          onConsoleMessage: (controller, consoleMessage) {
                            print(consoleMessage.message);
                          },
                          onJsConfirm: (controller, jsConfirmRequest) async {
                            return JsConfirmResponse(
                              handledByClient: true,
                              action: JsConfirmResponseAction.CONFIRM,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  // 추가적인 위젯이 필요하면 여기에 배치
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<int> getAndroidSdkInt() async {
    if (Platform.isAndroid) {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.version.sdkInt;
    }
    return 0;
  }

  // 파일 다운로드 메서드
  Future<void> _downloadFile(int fileId) async {
    try {
      if (Platform.isAndroid) {
        loggerNoStack.f("저장소 권한 체크");

        // Android 버전 체크
        int sdkInt = await getAndroidSdkInt();

        loggerNoStack.f("안드로이드 버전 채크 :: $sdkInt");

        if (sdkInt >= 33) {
          // Android 13 이상: 세분화된 권한 사용
          loggerNoStack.f("sdkInt는 33 이상이다.");
          // if (await _requestPermission(Permission.manageExternalStorage)) {
          await _saveFileInDirectory(fileId);
          // } else {
          //   _showSnackBar('사진/동영상 권한이 필요합니다.');
          // }
        } else if (sdkInt >= 30) {
          // Android 11 이상: Scoped Storage 사용 또는 MANAGE_EXTERNAL_STORAGE 권한 요청
          loggerNoStack.f("sdkInt는 30 이상이다.");
          if (await _requestPermission(Permission.manageExternalStorage)) {
            loggerNoStack.f("여기서 MANAGE_EXTERNAL_STORAGE 권한 요청에 대한 부분이 나오겠구만");
            await _saveFileInDirectory(fileId);
          } else {
            _showSnackBar('모든 파일 접근 권한이 필요합니다.');
            if (await Permission.manageExternalStorage.isPermanentlyDenied) {
              openAppSettings();
            }
          }
        } else {
          // Android 10 이하: 기존 저장소 권한 사용
          loggerNoStack.w("sdkInt는 30 미만이다.");
          if (await _requestPermission(Permission.storage)) {
            await _saveFileInDirectory(fileId);
          } else {
            _showSnackBar('저장소 권한이 필요합니다.');
            if (await Permission.storage.isPermanentlyDenied) {
              openAppSettings();
            }
          }
        }
      } else if (Platform.isIOS) {
        // iOS의 Documents 디렉터리 사용
        final directory = await getApplicationDocumentsDirectory();
        final defaultFilePath = '${directory.path}/file_$fileId';
        await _downloadAndSaveFile(fileId, defaultFilePath, isIOS: true);
      } else {
        _showSnackBar('지원되지 않는 플랫폼입니다.');
      }
    } catch (e) {
      loggerNoStack.e('다운로드 에러: $e');
      _showSnackBar('오류가 발생했습니다.');
    }
  }

  // 디렉터리 생성 및 파일 저장 로직
  Future<void> _saveFileInDirectory(int fileId) async {
    loggerNoStack.f("디렉터리 생성 및 파일 저장 로직 _saveFileInDirectory");
    final directory = await getExternalStorageDirectory();
    if (directory == null) {
      _showSnackBar('저장소 경로를 찾을 수 없습니다.');
      return;
    }

    // Android 폴더 제거 후 새로운 경로 설정
    String newPath = "";
    List<String> paths = directory.path.split("/");
    for (int x = 1; x < paths.length; x++) {
      String folder = paths[x];
      if (folder != "Android") {
        newPath += "/$folder";
      } else {
        break;
      }
    }
    newPath = "$newPath/Plandar";
    final newDirectory = Directory(newPath);

    if (!await newDirectory.exists()) {
      await newDirectory.create(recursive: true);
    }

    final defaultFilePath = '$newPath/file_$fileId';
    await _downloadAndSaveFile(fileId, defaultFilePath, isIOS: false);
  }

  // 파일 다운로드 및 저장 메서드
  Future<void> _downloadAndSaveFile(int fileId, String defaultFilePath,
      {required bool isIOS}) async {
    try {
      final storageRefreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
      final storageAccessToken = await storage.read(key: ACCESS_TOKEN_KEY);
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));

      // 바이너리 데이터로 파일 다운로드
      final response = await dio.get(
        '${BaseUrlConstants.baseUrl}/api/v1/archive/${fileId}/file-download',
        options: Options(
          headers: {
            'authorization': storageAccessToken,
            'Cookie': 'refresh_token=$storageRefreshToken;',
          },
          responseType: ResponseType.bytes, // 바이너리로 응답 받기
        ),
      );

      loggerNoStack.w("다운로드 statusCode : ${response.statusCode}");
      loggerNoStack.w("다운로드 realUri : ${response.realUri}");

      // 파일 이름 추출
      String fileName = _extractFileName(response.headers);
      String extension = fileName.contains('.') ? fileName.split('.').last : 'pdf';
      final filePath = '$defaultFilePath.$extension';

      // 파일 저장 경로 설정
      final directory =
          isIOS ? await getApplicationDocumentsDirectory() : await getExternalStorageDirectory();
      final fullPath = '${directory!.path}/$fileName';

      // 파일 쓰기
      final file = File(fullPath);
      await file.writeAsBytes(response.data); // 바이너리 데이터 파일에 쓰기

      loggerNoStack.i('파일 다운로드 성공: $fullPath');
      loggerNoStack.i('파일 다운로드 파일은?? : $file');
      // _showSnackBar('다운로드 완료: $fileName');

      // showToast(context, "다운로드가 완료되었습니다.", PopupToastType.normal, 800);
      XFile files = XFile(fullPath);
      await Share.shareXFiles([files]);
      _showSnackBar('다운로드가 완료되었습니다.');

      // iOS 파일 공유
      if (isIOS) {
        XFile file = XFile(fullPath);
        await Share.shareXFiles([file], text: "파일을 다운로드 했어요", subject: "file");
      }
    } catch (e) {
      loggerNoStack.e('파일 다운로드 에러: $e');
      _showSnackBar('다운로드 중 오류가 발생했습니다.');
    }
  }

// 파일 이름 추출 메서드
  String _extractFileName(Headers headers) {
    final contentDisposition = headers.value('content-disposition');
    if (contentDisposition != null) {
      final utf8Name = RegExp(r"filename\*=UTF-8''(.+)$").firstMatch(contentDisposition)?.group(1);
      if (utf8Name != null) {
        return Uri.decodeComponent(utf8Name);
      }

      final encodedName = RegExp(r'filename="(.+)"').firstMatch(contentDisposition)?.group(1);
      if (encodedName != null) {
        return utf8.decode(encodedName.runes.toList());
      }
    }
    return 'downloaded_file'; // 기본 파일 이름
  }

  // 파일 확장자 추출 메서드
  String _getExtensionFromContentType(String contentType) {
    switch (contentType.toLowerCase()) {
      case 'application/vnd.hancom.hwp':
        return 'hwp';
      case 'application/msword':
        return 'doc';
      case 'application/vnd.openxmlformats-officedocument.wordprocessingml.document':
        return 'docx';
      case 'application/vnd.ms-excel':
        return 'xls';
      case 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet':
        return 'xlsx';
      case 'application/vnd.ms-powerpoint':
        return 'ppt';
      case 'application/vnd.openxmlformats-officedocument.presentationml.presentation':
        return 'pptx';
      case 'application/pdf':
        return 'pdf';
      case 'image/jpeg':
        return 'jpg';
      case 'image/png':
        return 'png';
      default:
        return 'pdf'; // default extension
    }
  }

  // 저장소 권한 요청
  Future<bool> _requestPermission(Permission permission) async {
    loggerNoStack.i('저장소 권한 확인#1 : ${await permission}');
    loggerNoStack.i('저장소 권한 확인#2 : ${await permission.status}');
    if (await permission.isGranted) {
      loggerNoStack.i('저장소 권한이 이미 허용되어 있습니다.');
      return true;
    } else {
      loggerNoStack.i('저장소 권한 요청');
      final status = await permission.request();
      if (status.isGranted) {
        loggerNoStack.i('저장소 권한이 허용되었습니다.');
        return true;
      } else if (status.isPermanentlyDenied) {
        loggerNoStack.i('저장소 권한이 영구적으로 거부되었습니다.');
        return false;
      } else {
        loggerNoStack.i('저장소 권한이 거부되었습니다.');
        // 알림 및 카메라 퍼미션을 요청합니다.
        Map<Permission, PermissionStatus> statuses = await [
          Permission.storage,
        ].request();
        // 요청 결과를 확인합니다.
        print("Notification Permission Status: ${statuses[Permission.notification]}");
        print("알림허용 상태 : ${statuses[Permission.notification] == PermissionStatus.granted}");
        return false;
      }
    }
  }

  // 파일 다운로드 성공/실패 시 스낵바 표시
  void _showSnackBar(String message) {
    showToast(context, "다운로드가 완료되었습니다.", PopupToastType.normal, 70);
  }

  // 웹뷰에 HTML 데이터 로드
  Future<void> _loadHtml(
      String url, double maxWidth, ArchiveDetailModel data, ThemeMode mode) async {
    String themeString = mode == ThemeMode.dark ? 'dark' : 'light';

    final jsonString = jsonEncode({
      "device_width": maxWidth - 32,
      "NoticeDetailResponse": {
        "description": "게시글 상세 조회 Response",
        "title": "테스트 게시글",
        "organization": data.organization ?? "",
        "createdDate": data.createdDate ?? "",
        "hits": 0 ?? 0, // Adjust based on your data
        "contents": data.contents ?? "",
        "theme": themeString,
      }
    });

    if (controller != null) {
      await Future.delayed(Duration(milliseconds: 200));
      controller?.evaluateJavascript(source: "window.appToWeb($jsonString)");
      controller?.evaluateJavascript(source: "window.getLastUrl('$url')");
    }
  }

  // 게시글 상세 정보 가져오기
  Future<ArchiveDetailModel> getDetailPage() async {
    loggerNoStack.w("getDetailPage 실행");
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));

    try {
      final repository = ArchiveRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      final resp = await repository.getArchiveDetail(archiveId: int.parse(widget.id));
      if (resp.code == "S200") {
        loggerNoStack.i("응답 성공!!!");
        // loggerNoStack.i("title: ${resp.data!.fileName}");
        return resp.data!;
      } else {
        print("에러");
        throw Exception("Failed to load notice details");
      }
    } on DioException catch (e) {
      loggerNoStack.e("파일 상세페이지 변경 에러 : ${e.response?.data["message"] ?? e.message}");
      throw Exception("Failed to load notice details");
    }
  }
}
