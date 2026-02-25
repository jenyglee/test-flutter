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
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_request.dart';
import 'package:plandar/common/view/more/apply_position_change/repository/apply_position_change_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_request.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/repository/apply_ultra_farm_repository.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final applyUltraFarmProvider =
    StateNotifierProvider<ApplyUltraFarmNotifer, AsyncValue<void>>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ApplyUltraFarmRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return ApplyUltraFarmNotifer(repository); // ref 추가
});

class ApplyUltraFarmNotifer extends StateNotifier<AsyncValue<void>> {
  final ApplyUltraFarmRepository repository;

  ApplyUltraFarmNotifer(this.repository) : super(const AsyncValue.data(null));

  // 울트라팜 정산 신청
  Future<void> requestUltraFarmSettlement({
    required BuildContext context,
    required String ultraFarmId,
    required String residentRegistrationFirstNumber,
    required String residentRegistrationSecondNumber,
    required String bankName,
    required String accountHolder,
    required String accountNumber,
  }) async {
    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      loggerNoStack.f("직책 승급 요청 시작");
      loggerNoStack.f("ultraFarmId: $ultraFarmId");
      loggerNoStack.f("residentRegistrationFirstNumber: $residentRegistrationFirstNumber");
      loggerNoStack.f("residentRegistrationSecondNumber: $residentRegistrationSecondNumber");
      loggerNoStack.f("bankName: $bankName");
      loggerNoStack.f("accountHolder: $accountHolder");
      loggerNoStack.f("accountNumber: $accountNumber");
      // 승급 요청 객체 생성
      final ultraFarmRequest = ApplyUltraFarmRequest(
        ultraFarmId: ultraFarmId,
        residentRegistrationFirstNumber: residentRegistrationFirstNumber,
        residentRegistrationSecondNumber: residentRegistrationSecondNumber,
        bankName: bankName,
        accountHolder: accountHolder,
        accountNumber: accountNumber,
      );

      // API 호출: 울트라팜 요청
      final response = await repository.requestUltraFarmAdjustment(body: ultraFarmRequest);

      // 응답 처리
      if (response.code == "S200") {
        loggerNoStack.f("울트라팜 정산 신청 성공");

        // 승급 신청 완료 다이얼로그 띄우기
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
        state = AsyncValue.data(null); // 성공 상태로 변경
      } else {
        throw Exception('Failed to submit promotion request'); // 실패 시 예외 처리
      }
    } on DioException catch (e) {
      loggerNoStack.e("매장 방문 요청 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
    }
  }

  Future<String> getCheckUltraFarmId(String ultraFarmId) async {
    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      // 울트라팜 아이디 cafe24 확인
      final response = await repository.getCheckUltraFarmId(ultraFarmId: ultraFarmId);

      if (response.code == "S200") {
        loggerNoStack.f("디자이너 목록 조회 완료: ${response.data}");
        state = AsyncValue.data(response.code); // 상태를 성공 코드로 설정
        return response.code; // 코드 반환
      } else {
        state = AsyncValue.error(response.message, StackTrace.current); // 상태를 에러로 설정
        throw Exception(response.message); // 예외 발생
      }
    } on DioException catch (e) {
      loggerNoStack.e("디자이너 목록 조회 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // 상태를 에러로 설정
      throw e; // 예외 발생
    }
  }

  // 내 매장 정보 조회
  Future<ApplyUltraFarmHistory?> getHistoryMyUltraFarm() async {
    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.getHistoryMyUltraFarm();

      if (response.code == "S200" && response.data != null) {
        final applyUltraFarmHistory = response.data!;
        return applyUltraFarmHistory; // Return store name string
      } else {
        throw Exception('Failed to fetch getHistoryMyUltraFarm');
      }
    } on DioException catch (e) {
      loggerNoStack.e("내 매장 정보 조회 실패, 데이터 없음 $e");
      state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  Future<StoreNameModel> getUserInfo() async {
    try {
      final response = await repository.getUserInfo();
      if (response.code == "S200") {
        final userInfo = response.data!;
        return userInfo;
      } else {
        throw Exception('Failed to fetch store name');
      }
    } on DioException catch (e) {
      throw e;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: 'getUserInfo'),
        error: e.toString(),
      );
    }
  }
}
