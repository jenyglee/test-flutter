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
import 'package:plandar/common/view/more/apply_resort/model/apply_resort_model.dart';
import 'package:plandar/common/view/more/apply_resort/repository/apply_resort_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_repository.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final applyResortProvider = StateNotifierProvider<ApplyResortNotifer, AsyncValue<void>>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ApplyResortRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return ApplyResortNotifer(repository); // ref 추가
});

class ApplyResortNotifer extends StateNotifier<AsyncValue<void>> {
  final ApplyResortRepository repository;

  ApplyResortNotifer(this.repository) : super(const AsyncValue.data(null));

  // 승급 요청
  Future<void> applyResort({
    required BuildContext context,
    required String joinDate, // 가입 날짜 (예: "2024-12-12")
    required String resort, // 리조트 이름 (예: "HANHWA")
    required String accommodation, // 숙박 형태
    required String roomType, // 방 종류
    required String name, // 이름
    required String phoneNumber, // 전화번호
    required int numberOfPeople, // 인원 수
  }) async {
    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      // 승급 요청 객체 생성
      final applyResort = ApplyResortModel(
        joinDate: joinDate,
        resort: resort, // 리조트 이름 (예: "HANHWA")
        accommodation: accommodation, // 숙박 형태
        roomType: roomType, // 방 종류
        name: name, // 이름
        phoneNumber: phoneNumber, // 전화번호
        numberOfPeople: numberOfPeople, // 인원 수
      );

      // API 호출: 승급 요청
      final response = await repository.requestResortBenefit(body: applyResort);
      loggerNoStack.f("매장 방문 요청 response :: $response");

      // 응답 처리
      if (response.code == "S200") {
        loggerNoStack.f("탑디자이너 승급 신청 완료");

        // 승급 신청 완료 다이얼로그 띄우기
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (_) {
            return PopupBasic(
              title: "리조트 이용 혜택 신청 완료",
              content: "입력하신 정보로 신청이 완료되었습니다.\n관리자 검토 후 알림이 발송됩니다.",
              buttonTextFirst: "확인",
              onPressFirst: () {
                context.pop('success');
                context.pop('success');
              },
            );
          },
        );

        state = AsyncValue.data(null); // 성공 상태로 변경
      } else {
        throw Exception('Failed to submit promotion request'); // 실패 시 예외 처리
      }
    } on DioException catch (e) {
      loggerNoStack.e("매장 방문 요청 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
    }
  }
}
