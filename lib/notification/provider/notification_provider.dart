import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notification/repository/notification_repository.dart';

import '../../common/const/data.dart';

final statusIsNotificationProvider = StateProvider<bool>((ref) => false);

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  return NotificationRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

class NotificationState {
  final bool isNotification;
  final bool hasMBTI;

  NotificationState({
    required this.isNotification,
    required this.hasMBTI,
  });
}

final notificationStateProvider =
    StateNotifierProvider<NotificationStateNotifier, NotificationState>((ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return NotificationStateNotifier(repository: repository);
});

class NotificationStateNotifier extends StateNotifier<NotificationState> {
  final NotificationRepository repository;

  NotificationStateNotifier({required this.repository})
      : super(NotificationState(isNotification: false, hasMBTI: false));

  // 여기서 checkNotifications 함수를 호출하면서 알림 조회여부를 확인합니다.
  Future<void> checkNotifications() async {
    loggerNoStack.f("알림 조회여부는 어떻게 되나요?");
    try {
      final resp = await repository.getCheckNotifications();
      if (resp.code == "S200") {
        loggerNoStack.f("알림 조회여부를 확인합니다");
        loggerNoStack.f(resp.data!.isNotification);
        loggerNoStack.f("MBTI 여부 확인합니다");
        loggerNoStack.f(resp.data!.hasMBTI);
        state = NotificationState(
          isNotification: resp.data!.isNotification,
          hasMBTI: resp.data!.hasMBTI,
        );
      }
    } on DioException catch (e) {
      print("조회 여부 변경 에러 : ${e.response?.data["message"] ?? e.message}");
    }
  }
}
