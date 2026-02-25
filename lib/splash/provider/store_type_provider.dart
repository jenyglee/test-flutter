// import 'dart:io';
//
// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:plandar/common/const/data.dart';
// import 'package:plandar/common/dio/dio.dart';
// import 'package:plandar/common/network/api_router.dart';
// import 'package:plandar/splash/repository/splash_repository.dart';
//
// final storeTypeProvider = StateNotifierProvider<storeTypeStateNotifier, bool>((ref) {
//   final repository = ref.watch(SplashRepositoryProvider);
//   final notifier = appVersionStateNotifier(repository: repository);
//   return notifier;
// });
//
// class storeTypeStateNotifier extends StateNotifier<String> {
//   final SplashRepository repository;
//
//   appVersionStateNotifier({required this.repository}) : super(false) {
//     initUpdateInfo();
//   }
//
//   initUpdateInfo() async {
//     final deviceType = Platform.isIOS ? 'IOS' : 'ANDROID';
//     PackageInfo packageInfo = await PackageInfo.fromPlatform();
//     final String userCurrentAppVersion = packageInfo.version;
//
//     final resp = await repository.appVersion(deviceType: deviceType);
//     if (resp.data?.appVersion != null) {
//       final String serverAppVersion = resp.data!.appVersion;
//       int comparisonResult = compareVersions(userCurrentAppVersion, serverAppVersion);
//
//       if (comparisonResult == 0) {
//         // loggerNoStack.i("최신버전입니다.");
//         state = false;
//       } else if (comparisonResult < 0) {
//         // loggerNoStack.i("업데이트가 필요합니다.");
//         state = true;
//       } else {
//         // loggerNoStack.i("앱 버전이 서버 버전보다 높습니다.");
//         state = false;
//       }
//     } else {
//       state = false;
//     }
//   }
//
//
// }
