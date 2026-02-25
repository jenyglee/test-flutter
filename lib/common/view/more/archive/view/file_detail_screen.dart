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
import 'package:plandar/common/components/popup/popup_download.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/view/more/archive/model/archive_detail_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_filelist_model.dart';
import 'package:plandar/common/view/more/archive/provider/archive_provider.dart';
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

class FileDetailScreen extends ConsumerStatefulWidget {
  final String id;
  final String categoryName;

  const FileDetailScreen({
    super.key,
    required this.id,
    required this.categoryName,
  });

  @override
  ConsumerState<FileDetailScreen> createState() => _FileDetailScreenState();
}

class _FileDetailScreenState extends ConsumerState<FileDetailScreen> {
  late Future<ArchiveDetailModel> future;
  final FlutterTts tts = FlutterTts();
  final TextEditingController con = TextEditingController();
  InAppWebViewController? controller;

  Uri myUrl = Uri.parse("https://prod-admin.plandar.co.kr:3099/detail");
  bool isLoading = false; // 웹뷰 로딩 상태

  // 추가된 다운로드 상태 변수
  bool _isDownloading = false;
  double _downloadProgress = 0.0;

  @override
  void initState() {
    super.initState();
    tts.setLanguage("ko-KR");
    tts.setSpeechRate(0.6);
    future = getDetailPage();
    loggerNoStack.f("아이디값 : ${widget.id}");
  }

  // 수정된 _showPopupDownload 메서드: ThemeMode를 인자로 받음
  Future<void> _showPopupDownload(
      BuildContext context, ThemeMode mode, List<ArchiveFileListModel> fileList) async {
    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => PopupDownload(
        mode: mode,
        archiveFileListModel: fileList,
        isMarketingorderDownload: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width;
    loggerNoStack.d("maxWidth : $maxWidth");

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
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
              loggerNoStack.i("텍스트 읽기 시작");
              await ref.read(archiveFileListProvider.notifier).fetchArchiveFileList(
                    archiveId: int.parse(widget.id),
                  );
              // await _showPopupDownload(context, mode); // mode 전달

              // 상태 읽기
              final state = ref.read(archiveFileListProvider);
              if (state.isLoading) {
                // 여전히 로딩 중인 경우 (예상치 못한 상황)
                loggerNoStack.i('파일 리스트 로딩 중...');
                return;
              }

              if (state.error != null) {
                // 에러가 발생한 경우 처리
                _showSnackBar('파일 리스트 로드 실패: ${state.error}');
              } else {
                // 성공적으로 데이터가 로드된 경우
                final fileList = state.archiveFileListModel;
                if (fileList.isNotEmpty) {
                  // 파일 리스트를 사용하여 원하는 작업 수행
                  // 예: 팝업 표시, 파일 처리 등
                  loggerNoStack.i('파일 리스트 로드 성공: ${fileList.length}개');
                  loggerNoStack.i('파일 리스트 로드 성공: ${fileList}');
                  if (fileList.length > 1) {
                    await _showPopupDownload(context, mode, fileList);
                  } else if (fileList.length == 1) {
                    /*_showSnackBar('파일이 하나존재.');*/
                    await _downloadFile(int.parse(fileList[0].archiveFileId.toString()));
                  }
                  // await _showPopupDownload(context, mode, fileList);
                } else {
                  _showSnackBar('파일이 존재하지 않습니다.');
                }
              }
            },
          ),
          body: FutureBuilder<ArchiveDetailModel>(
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
                          onLoadStop: (controller, url) async {
                            setState(() {
                              isLoading = false;
                            });
                            await _loadHtml(url.toString(), maxWidth, data, mode);

                            // CSS 주입: 텍스트 선택 비활성화
                            await controller.evaluateJavascript(source: """
                                  var style = document.createElement('style');
                                  style.type = 'text/css';
                                  style.innerHTML = '* { -webkit-user-select: none; -moz-user-select: none; -ms-user-select: none; user-select: none; }';
                                  document.head.appendChild(style);
                                """);

                            // JavaScript 주입: 복사 이벤트 차단
                            await controller.evaluateJavascript(source: """
                                  document.addEventListener('copy', function(e) {
                                    e.preventDefault();
                                    alert('복사는 허용되지 않습니다.');
                                  });
                                """);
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
                  // 다운로드 중일 때 표시되는 오버레이
                  if (_isDownloading)
                    Container(
                      color: Colors.black54,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              value: _downloadProgress,
                              strokeWidth: 6.0,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                            SizedBox(height: 20),
                            Text(
                              '파일압축 중... ${(_downloadProgress * 100).toStringAsFixed(0)}%',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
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

        // 안드로이드 버전 체크
        int sdkInt = await getAndroidSdkInt();
        loggerNoStack.f("안드로이드 버전 체크 :: $sdkInt");

        if (sdkInt >= 33) {
          // Android 13 이상
          loggerNoStack.f("sdkInt 33 이상");
          await _saveFileInDirectory(fileId);
        } else if (sdkInt >= 30) {
          // Android 11 이상 (Scoped Storage 적용)
          loggerNoStack.f("sdkInt 30이하");
          await _saveFileInDirectory(fileId);

          // MANAGE_EXTERNAL_STORAGE 권한 요청
          if (await _requestManageExternalStoragePermission()) {
            loggerNoStack.f("MANAGE_EXTERNAL_STORAGE 권한이 허용되었습니다.");
            await _saveFileInDirectory(fileId);
          } else {
            loggerNoStack.f("xxx"); // 권한 거부된 경우
            /*_showSnackBar('모든 파일 접근 권한이 필요합니다.');*/
            if (await Permission.manageExternalStorage.isPermanentlyDenied) {
              loggerNoStack.f("xxx222 권한이 영구적으로 거부됨.");
              openAppSettings();
            }
          }
        } else if (sdkInt >= 29) {
          // Android 10 이하: 기존 저장소 권한 사용
          loggerNoStack.f("안드로이드 버전은 10 이하입니다.");

          if (await _requestPermission(Permission.storage)) {
            loggerNoStack.f("저장소 권한이 허용되었습니다.");
            await _saveFileInDirectory(fileId);
          } else {
            loggerNoStack.f("저장소 권한이 거부됨.");
            _showSnackBar('저장소 권한이 필요합니다.');
            if (await Permission.storage.isPermanentlyDenied) {
              loggerNoStack.f("저장소 권한이 영구적으로 거부됨.");
              openAppSettings();
            }
          }
        } else {
          // 그 외의 경우: 다른 버전 처리
          _showSnackBar('지원되지 않는 안드로이드 버전입니다.');
          loggerNoStack.f("지원되지 않는 안드로이드 버전");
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

  Future<bool> _requestManageExternalStoragePermission() async {
    if (await Permission.manageExternalStorage.isGranted) {
      return true; // 권한이 이미 허용된 경우
    } else {
      final status = await Permission.manageExternalStorage.request();
      return status.isGranted; // 권한이 허용되었는지 확인
    }
  }

  // 디렉터리 생성 및 파일 저장 로직 (다운로드 디렉토리 사용)
  Future<void> _saveFileInDirectory(int fileId) async {
    loggerNoStack.f("디렉터리 생성 및 파일 저장 로직 _saveFileInDirectory");

    // DownloadsPathProvider 대신 path_provider 사용
    final directory = await getExternalStorageDirectory();
    if (directory == null) {
      loggerNoStack.w('저장소 경로를 찾을 수 없습니다.');
      _showSnackBar('저장소 경로를 찾을 수 없습니다.');
      return;
    }

    // "Plandar" 폴더 생성 (외부 저장소 내 Downloads 폴더 사용)
    String newPath = '${directory.path}/Plandar'; // 다운로드 폴더 내 Plandar 폴더
    final newDirectory = Directory(newPath);

    // 폴더가 없다면 생성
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
      setState(() {
        _isDownloading = true;
        _downloadProgress = 0.0;
      });

      final storageRefreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
      final storageAccessToken = await storage.read(key: ACCESS_TOKEN_KEY);
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));

      // 바이너리 데이터로 파일 다운로드
      final response = await dio.get(
        '${BaseUrlConstants.baseUrl}/api/v1/archive-file/${fileId}/download',
        options: Options(
          headers: {
            'authorization': storageAccessToken,
            'Cookie': 'refresh_token=$storageRefreshToken;',
          },
          responseType: ResponseType.bytes, // 바이너리로 응답 받기
        ),
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              _downloadProgress = received / total;
            });
          }
        },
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

      // iOS에서 sharePositionOrigin 필수 (iPad 대응)
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles(
        [files],
        sharePositionOrigin: box != null && box.hasSize
            ? box.localToGlobal(Offset.zero) & box.size
            : null,
      );

      // iOS 파일 공유
      if (isIOS) {
        // XFile file = XFile(fullPath);
        // await Share.shareXFiles([file], text: "파일을 다운로드 했어요", subject: "file");
      }
    } catch (e) {
      loggerNoStack.e('파일 다운로드 에러: $e');
      _showSnackBar('다운로드 중 오류가 발생했습니다.');
    } finally {
      setState(() {
        _isDownloading = false;
        _downloadProgress = 0.0;
      });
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
        // 알림 및 권한을 요청합니다.
        Map<Permission, PermissionStatus> statuses = await [
          Permission.storage,
        ].request();
        // 요청 결과를 확인합니다.
        print("Storage Permission Status: ${statuses[Permission.storage]}");
        return false;
      }
    }
  }

  // 파일 다운로드 성공/실패 시 스낵바 표시
  void _showSnackBar(String message) {
    showToast(context, message, PopupToastType.normal, 70);
  }

  // 웹뷰에 HTML 데이터 로드
  Future<void> _loadHtml(
      String url, double maxWidth, ArchiveDetailModel data, ThemeMode mode) async {
    String themeString = mode == ThemeMode.dark ? 'dark' : 'light';
    loggerNoStack.i("게시글 컨텐츠 : ${data.contents}");
    loggerNoStack.i("게시글 제목 : ${data.title}");

    final jsonString = jsonEncode({
      "device_width": maxWidth - 32,
      "NoticeDetailResponse": {
        "description": "게시글 상세 조회 Response",
        "title": data.title ?? "",
        "organization": data.organization ?? "",
        "createdDate": data.createdDate ?? "",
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
    loggerNoStack.w("getDetailPage 파일 실행");

    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));

    try {
      final repository = ArchiveRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      final resp = await repository.getArchiveDetail(archiveId: int.parse(widget.id));
      if (resp.code == "S200") {
        loggerNoStack.i("응답 성공!!!");
        final ArchiveDetailModel data = resp.data!;
        loggerNoStack.w("상세 응답 데이터 : ${resp.data}");
        loggerNoStack.w("상세 응답 데이터 : ${data.title}");
        loggerNoStack.w("상세 응답 데이터 : ${data.createdDate}");
        loggerNoStack.w("상세 응답 데이터 : ${data.contents}");
        loggerNoStack.w("상세 응답 데이터 : ${data.contents}");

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

  Future<String?> getExternalStoragePath() async {
    if (Platform.isAndroid) {
      return (await getExternalStorageDirectory())?.path;
    }
    return null;
  }
}
