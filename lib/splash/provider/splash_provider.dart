// import 'package:flutter/cupertino.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:plandar/splash/model/post_deviceinfo_body.dart';
// import 'package:plandar/splash/model/splash_model.dart';
// import 'package:plandar/splash/repository/splash_repository.dart';
// import 'package:plandar/common/model/cursor_pagination_model.dart';
// import 'package:plandar/common/network/api_response.dart';
//
// final splashProvider = StateNotifierProvider<SplashProvider, List<SplashModel>>(
//   (ref) {
//     final repository = ref.watch(splashRepositoryProvider);
//
//     return SplashProvider(
//       repository: repository,
//     );
//   },
// );
//
// class SplashProvider extends StateNotifier<List<SplashModel>> {
//   final SplashRepository repository;
//
//   SplashProvider({
//     required this.repository,
//   }) : super([]) {
//     postOrder();
//   }
//
//
//   Future<void> postOrder() async {
//     await repository.postDeviceInfo(
//       body: SplashModel(
//         splash: state.map(
//               (e) => SplashModelItem(
//             installType: e.splash.installType,
//             deviceType: e.splash.deviceType,
//             version: e.splash.version,
//             storeUrl: e.splash.storeUrl,
//             forcedUpdate: e.splash.forcedUpdate,
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
