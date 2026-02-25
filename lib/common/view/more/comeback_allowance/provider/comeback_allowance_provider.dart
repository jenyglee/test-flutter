import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/comeback_allowance/model/comeback_allowance_request.dart';
import 'package:plandar/common/view/more/comeback_allowance/repository/comeback_allowance_repository.dart';
import 'package:plandar/config/baseurl.dart';

final comebackAllowanceRepositoryProvider =
    StateNotifierProvider<ComebackAllowanceNotifier, AsyncValue<void>>((ref) {
  final dio = Dio();
  dio.options.headers['Content-Type'] = 'multipart/form-data';
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = ComebackAllowanceRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return ComebackAllowanceNotifier(repository);
});

class ComebackAllowanceNotifier extends StateNotifier<AsyncValue<void>> {
  final ComebackAllowanceRepository repository;

  ComebackAllowanceNotifier(this.repository) : super(const AsyncValue.data(null));

  Future<void> requestComebackAllowance({
    required BuildContext context,
    required String phoneNumber,
    required String bankName,
    required String accountHolder,
    required String accountNumber,
    required File idCardImage,
    required File bankbookImage,
    required File messageImage,
  }) async {
    state = const AsyncValue.loading();

    try {
      loggerNoStack.f("컴백 수당 신청 시작");

      // request 객체 생성 및 JSON 변환
      final requestData = ComebackAllowanceRequest(
        phoneNumber: phoneNumber,
        bankName: bankName,
        accountHolder: accountHolder,
        accountNumber: accountNumber,
      );
      final requestJson = jsonEncode(requestData.toJson());

      final response = await repository.requestComebackAllowance(
        request: requestJson,
        idCardImage: idCardImage,
        bankbookImage: bankbookImage,
        messageImage: messageImage,
      );
      loggerNoStack.f("컴백 수당 신청 response :: $response");

      if (response.code == "S200") {
        loggerNoStack.f("컴백 수당 신청 성공");
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (_) {
            return PopupBasic(
              title: "신청 완료",
              content: "관리자 검토 후 알림이 발송됩니다.",
              buttonTextFirst: "확인",
              onPressFirst: () {
                context.pop('success');
                context.pop('success');
              },
            );
          },
        );

        state = AsyncValue.data(null);
      } else {
        throw Exception('Failed to submit comeback allowance');
      }
    } on DioException catch (e) {
      loggerNoStack.e("컴백 수당 신청 실패: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
