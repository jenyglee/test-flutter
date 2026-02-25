import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/splash/repository/splash_repository.dart';

final appVersionProvider = StateNotifierProvider<appVersionStateNotifier, bool>((ref) {
  final repository = ref.watch(SplashRepositoryProvider);
  final notifier = appVersionStateNotifier(repository: repository);
  return notifier;
});

class appVersionStateNotifier extends StateNotifier<bool> {
  final SplashRepository repository;

  appVersionStateNotifier({required this.repository}) : super(false) {
    initUpdateInfo();
  }

  initUpdateInfo() async {
    final deviceType = Platform.isIOS ? 'IOS' : 'ANDROID';
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final String userCurrentAppVersion = packageInfo.version;

    final resp = await repository.appVersion(deviceType: deviceType);
    if (resp.data?.appVersion != null) {
      final String serverAppVersion = resp.data!.appVersion;
      int comparisonResult = compareVersions(userCurrentAppVersion, serverAppVersion);

      if (comparisonResult == 0) {
        // loggerNoStack.i("최신버전입니다.");
        state = false;
      } else if (comparisonResult < 0) {
        // loggerNoStack.i("업데이트가 필요합니다.");
        state = true;
      } else {
        // loggerNoStack.i("앱 버전이 서버 버전보다 높습니다.");
        state = false;
      }
    } else {
      state = false;
    }
  }

  // 버전 비교 함수
  int compareVersions(String version1, String version2) {
    List<int> v1 = version1.split('.').map(int.parse).toList();
    List<int> v2 = version2.split('.').map(int.parse).toList();

    int len = v1.length > v2.length ? v1.length : v2.length;

    for (int i = 0; i < len; i++) {
      int num1 = i < v1.length ? v1[i] : 0;
      int num2 = i < v2.length ? v2[i] : 0;

      if (num1 > num2) {
        return 1; // version1 is greater
      }
      if (num1 < num2) {
        return -1; // version2 is greater
      }
    }
    return 0; // versions are equal
  }
}
