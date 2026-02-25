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
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_designer_history_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_history_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/view/apply_top_designer_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history_detail.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/repository/apply_ultra_farm_history_repository.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final applyUltraFarmHistoryProvider =
    StateNotifierProvider<ApplyUltraFarmHistoryNotifier, ApplyUltraFarmHistoryState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ApplyUltraFarmHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return ApplyUltraFarmHistoryNotifier(repository); // ref 추가
});

class ApplyUltraFarmHistoryState {
  final bool isLoading;
  final String? error;
  final String? errorCode;
  final ApplyUltraFarmHistoryDetail? applyUltraFarmHistoryDetail;

  ApplyUltraFarmHistoryState({
    this.isLoading = false,
    this.error,
    this.errorCode, // 새로운 필드 추가
    this.applyUltraFarmHistoryDetail,
  });

  ApplyUltraFarmHistoryState copyWith({
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
    ApplyUltraFarmHistoryDetail? applyUltraFarmHistoryDetail,
  }) {
    return ApplyUltraFarmHistoryState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      applyUltraFarmHistoryDetail: applyUltraFarmHistoryDetail ?? this.applyUltraFarmHistoryDetail,
    );
  }
}

class ApplyUltraFarmHistoryNotifier extends StateNotifier<ApplyUltraFarmHistoryState> {
  final ApplyUltraFarmHistoryRepository repository;

  ApplyUltraFarmHistoryNotifier(this.repository) : super(ApplyUltraFarmHistoryState());

  // 승급 요청 상세 조회
  Future<void> getUltraFarmAdjustment({
    required String ultraFarmAdjustmentId,
  }) async {
    try {
      final response = await repository.getUltraFarmAdjustment(
        ultraFarmAdjustmentId: ultraFarmAdjustmentId,
      );

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i("울트라팜 상세 조회 성공");
        loggerNoStack.i("울트라팜 상세 조회 결과: ${response.data}");
        final applyUltraFarmHistoryDetail = response.data;
        state = state.copyWith(
          isLoading: false,
          applyUltraFarmHistoryDetail: applyUltraFarmHistoryDetail,
        );
      } else {
        throw Exception('Failed to fetch 울트라팜 info');
      }
    } on DioException catch (e) {
      loggerNoStack.e("울트라팜 상세 조회 실패 $e");
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  // 승급 요청 취소
  Future<void> patchUltraFarmAdjustment({
    required String ultraFarmAdjustmentId,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true, error: null); // 상태를 로딩으로 설정

    try {
      // API 호출: 울트라팜 신청 취소
      final response = await repository.patchUltraFarmAdjustment(
        ultraFarmAdjustmentId: ultraFarmAdjustmentId,
      );

      if (response.code == "S200" && response.data != null) {
        context.pop('cancel');
        context.pop('cancel');
      } else {
        throw Exception('Failed to fetch store name');
      }
    } on DioException catch (e) {
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      switch (errorResponse.code) {
        case "AH002":
          loggerNoStack.w("AH002이 나옴");
          // state = state.copyWith(isLoading: false, hasPermissionError: true);
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (_) {
              return PopupBasic(
                title: "다시 시도해주세요.",
                content: "신청 취소가 불가능한 상태입니다.\n페이지를 새로고침 합니다.",
                buttonTextFirst: "예",
                onPressFirst: () async {
                  try {
                    context.pop('cancel');
                    context.pop('cancel');
                    context.pop('cancel');
                  } catch (e) {
                    loggerNoStack.e("방문 요청 취소 실패: $e");
                  }
                },
              );
            },
          );
          break; // break가 없으면 다른 case로 넘어갈 수 있음
        default:
          break;
      }
    }
  }
}
