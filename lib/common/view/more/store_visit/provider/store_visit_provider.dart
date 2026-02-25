// lib/store_visit/provider/store_visit_provider.dart

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/store_visit/model/store_visit_model.dart';
import 'package:plandar/common/view/more/store_visit/repository/store_visit_repository.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final storeVisitRepositoryProvider =
    StateNotifierProvider<StoreVisitNotifier, AsyncValue<void>>((ref) {
  final dio = Dio();
  dio.options.headers['Content-Type'] = 'application/json';
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = StoreVisitRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return StoreVisitNotifier(repository); // ref 추가
});

class StoreVisitNotifier extends StateNotifier<AsyncValue<void>> {
  final StoreVisitRepository repository;

  StoreVisitNotifier(this.repository) : super(const AsyncValue.data(null));

  Future<void> requestStoreVisit({
    required BuildContext context,
    required String preferredSchedule,
    required String inquiryType,
    required String phoneNumber,
    required int headManagerNum,
  }) async {
    state = const AsyncValue.loading(); // Set state to loading

    try {
      // Construct the StoreVisit object
      final bool headManagerYn = headManagerNum == 1 ? true : false;

      final storeVisit = StoreVisitModel(
        preferredSchedule: preferredSchedule,
        inquiryType: inquiryType,
        phoneNumber: phoneNumber,
        headManagerYn: headManagerYn,
      );

      loggerNoStack.f("inquiryType :: $inquiryType");

      // Call the repository method
      loggerNoStack.f("매장 방문 요청 시작 :: $storeVisit");
      loggerNoStack.f("담겨있는 폰 : ${storeVisit.phoneNumber}");
      loggerNoStack.f("담겨있는 일정 : ${storeVisit.preferredSchedule}");
      loggerNoStack.f("담겨있는 문의유형 : ${storeVisit.inquiryType}");
      final response = await repository.requestStoreVisit(
        body: storeVisit,
      );
      loggerNoStack.f("매장 방문 요청 response :: $response");

      // Handle the response as needed
      if (response.code == "S200") {
        loggerNoStack.f("매장 방문 요청 성공");
        loggerNoStack.f("해당 일자에 이미 방문요청을 한 경우에 대한 UC");
        showDialog(
          context: context,
          builder: (_) {
            return PopupBasic(
              title: "방문 요청 완료",
              content: "희망 일정 검토 후 확정 알림이 발송됩니다.",
              buttonTextFirst: "확인",
              onPressFirst: () {
                context.pop('success');
                context.pop('success');
              },
            );
          },
        );

        state = AsyncValue.data(null); // Success
      } else {
        throw Exception('Failed to submit comment'); // Trigger error state
      }
    } on DioException catch (e) {
      loggerNoStack.e("매장 방문 요청 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // Error
    }
  }
}
