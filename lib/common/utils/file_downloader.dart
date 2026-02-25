// lib/utils/file_downloader.dart
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:share_plus/share_plus.dart';

import '../const/data.dart'; // REFRESH_TOKEN_KEY, ACCESS_TOKEN_KEY 등
import '../dio/dio.dart'; // CustomInterceptor 등
import '../logging/logger.dart'; // loggerNoStack

class FileDownloader {
  final Dio dio;
  final FlutterSecureStorage storage;
  final isMarketingorderDownload;

  FileDownloader({
    Dio? dioInstance,
    required this.storage,
    required this.isMarketingorderDownload,
  }) : dio = dioInstance ?? Dio() {
    // 필요한 경우 인터셉터 추가
    dio.interceptors.add(CustomInterceptor(storage: storage));
  }

  /// 외부에서 호출할 수 있는 파일 다운로드 메서드
  /// [onProgress] 콜백을 통해 다운로드 진행률(0.0 ~ 1.0)을 전달합니다.
  Future<void> downloadFile(
    int fileId, {
    void Function(double progress)? onProgress,
  }) async {
    try {
      if (Platform.isAndroid) {
        loggerNoStack.f("저장소 권한 체크");

        // 안드로이드 버전 체크
        int sdkInt = await _getAndroidSdkInt();
        loggerNoStack.f("안드로이드 버전 체크 :: $sdkInt");

        if (sdkInt >= 33) {
          // Android 13 이상
          loggerNoStack.f("sdkInt 33 이상");
          await _saveFileInDirectory(fileId, onProgress: onProgress);
        } else if (sdkInt >= 30) {
          // Android 11 이상 (Scoped Storage 적용)
          loggerNoStack.f("sdkInt 30이하");
          await _saveFileInDirectory(fileId, onProgress: onProgress);

          // MANAGE_EXTERNAL_STORAGE 권한 요청
          if (await _requestManageExternalStoragePermission()) {
            loggerNoStack.f("MANAGE_EXTERNAL_STORAGE 권한이 허용되었습니다.");
            await _saveFileInDirectory(fileId, onProgress: onProgress);
          } else {
            loggerNoStack.f("권한 거부됨");
            if (await Permission.manageExternalStorage.isPermanentlyDenied) {
              loggerNoStack.f("권한이 영구적으로 거부됨.");
              openAppSettings();
            }
          }
        } else if (sdkInt >= 29) {
          // Android 10 이하: 기존 저장소 권한 사용
          loggerNoStack.f("안드로이드 버전은 10 이하입니다.");

          if (await _requestPermission(Permission.storage)) {
            loggerNoStack.f("저장소 권한이 허용되었습니다.");
            await _saveFileInDirectory(fileId, onProgress: onProgress);
          } else {
            loggerNoStack.f("저장소 권한이 거부됨.");
            if (await Permission.storage.isPermanentlyDenied) {
              loggerNoStack.f("저장소 권한이 영구적으로 거부됨.");
              openAppSettings();
            }
          }
        } else {
          loggerNoStack.f("지원되지 않는 안드로이드 버전");
          throw Exception('지원되지 않는 안드로이드 버전입니다.');
        }
      } else if (Platform.isIOS) {
        // iOS의 Documents 디렉터리 사용
        final directory = await getApplicationDocumentsDirectory();
        final defaultFilePath = '${directory.path}/file_$fileId';
        await _downloadAndSaveFile(
          fileId,
          defaultFilePath,
          isIOS: true,
          onProgress: onProgress,
        );
      } else {
        throw Exception('지원되지 않는 플랫폼입니다.');
      }
    } catch (e) {
      loggerNoStack.e('다운로드 에러: $e');
      rethrow;
    }
  }

  Future<int> _getAndroidSdkInt() async {
    if (Platform.isAndroid) {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.version.sdkInt;
    }
    return 0;
  }

  Future<bool> _requestManageExternalStoragePermission() async {
    if (await Permission.manageExternalStorage.isGranted) {
      return true;
    } else {
      final status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }
  }

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      final status = await permission.request();
      return status.isGranted;
    }
  }

  /// 다운로드 폴더 내 "Plandar" 폴더에 파일을 저장
  Future<void> _saveFileInDirectory(
    int fileId, {
    void Function(double progress)? onProgress,
  }) async {
    loggerNoStack.f("디렉터리 생성 및 파일 저장 로직 _saveFileInDirectory");

    // 외부 저장소 경로 얻기
    final directory = await getExternalStorageDirectory();
    if (directory == null) {
      loggerNoStack.w('저장소 경로를 찾을 수 없습니다.');
      throw Exception('저장소 경로를 찾을 수 없습니다.');
    }

    // "Plandar" 폴더 생성
    String newPath = '${directory.path}/Plandar';
    final newDirectory = Directory(newPath);

    if (!await newDirectory.exists()) {
      await newDirectory.create(recursive: true);
    }

    final defaultFilePath = '$newPath/file_$fileId';
    await _downloadAndSaveFile(
      fileId,
      defaultFilePath,
      isIOS: false,
      onProgress: onProgress,
    );
  }

  /// 파일 다운로드 및 저장 메서드
  /// [onProgress] 콜백을 통해 다운로드 진행률을 전달합니다.
  Future<void> _downloadAndSaveFile(
    int fileId,
    String defaultFilePath, {
    required bool isIOS,
    void Function(double progress)? onProgress,
  }) async {
    final storageRefreshToken = await storage.read(key: REFRESH_TOKEN_KEY);
    final storageAccessToken = await storage.read(key: ACCESS_TOKEN_KEY);

    final downloadApiUrl = isMarketingorderDownload
        ? '${BaseUrlConstants.baseUrl}/api/v1/marketing-order-reply-file/${fileId}/download'
        : '${BaseUrlConstants.baseUrl}/api/v1/archive-file/${fileId}/download';

    final response = await dio.get(
      downloadApiUrl,
      options: Options(
        headers: {
          'authorization': storageAccessToken,
          'Cookie': 'refresh_token=$storageRefreshToken;',
        },
        responseType: ResponseType.bytes,
      ),
      onReceiveProgress: (received, total) {
        if (total != -1) {
          double progress = received / total;
          if (onProgress != null) {
            onProgress(progress);
          }
          loggerNoStack.i('다운로드 진행률: ${(progress * 100).toStringAsFixed(0)}%');
        }
      },
    );

    loggerNoStack.w("다운로드 statusCode : ${response.statusCode}");
    loggerNoStack.w("다운로드 realUri : ${response.realUri}");

    // 파일 이름 추출
    String fileName = _extractFileName(response.headers);
    String extension = fileName.contains('.') ? fileName.split('.').last : 'pdf';
    final filePath = '$defaultFilePath.$extension';

    // 저장 경로 결정
    final directory =
        isIOS ? await getApplicationDocumentsDirectory() : await getExternalStorageDirectory();
    final fullPath = '${directory!.path}/$fileName';

    // 파일 저장
    final file = File(fullPath);
    await file.writeAsBytes(response.data);
    loggerNoStack.i('파일 다운로드 성공: $fullPath');

    // 파일 공유 (Share 플러그인 사용)
    // iOS에서 sharePositionOrigin 필수 (iPad 대응)
    XFile xFile = XFile(fullPath);
    await Share.shareXFiles(
      [xFile],
      sharePositionOrigin: Rect.fromLTWH(0, 0, 1, 1), // 기본값 설정
    );
  }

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
    return 'downloaded_file';
  }
}
