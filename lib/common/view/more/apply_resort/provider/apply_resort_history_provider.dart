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
import 'package:plandar/common/view/more/apply_resort/model/apply_resort_history_model.dart';
import 'package:plandar/common/view/more/apply_resort/repository/apply_resort_history_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_designer_history_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_history_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/view/apply_top_designer_history.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final applyResortHistoryProvider =
    StateNotifierProvider<ApplyResortHistoryNotifer, ApplyResortHistoryState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ApplyResortHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return ApplyResortHistoryNotifer(repository); // ref 추가
});

class ApplyResortHistoryState {
  final bool isLoading;
  final String? error;
  final String? errorCode;
  late final ApplyResortHistoryModel? applyResortHistory;

  ApplyResortHistoryState({
    this.isLoading = false,
    this.error,
    this.errorCode, // 새로운 필드 추가
    this.applyResortHistory,
  });

  ApplyResortHistoryState copyWith({
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
    ApplyResortHistoryModel? applyResortHistory,
  }) {
    return ApplyResortHistoryState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      applyResortHistory: applyResortHistory ?? this.applyResortHistory,
    );
  }
}

class ApplyResortHistoryNotifer extends StateNotifier<ApplyResortHistoryState> {
  final ApplyResortHistoryRepository repository;

  ApplyResortHistoryNotifer(this.repository) : super(ApplyResortHistoryState());

  // 리조트 요청 상세 조회
  Future<void> getResortBenefit({
    required String resortBenefitId,
  }) async {
    try {
      final response = await repository.getResortBenefit(
        resortBenefitId: resortBenefitId,
      );

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i("리조트 상세 조회 성공");
        loggerNoStack.i("리조트 조회 결과: ${response.data}");
        final applyResortHistory = response.data;
        state = state.copyWith(isLoading: false, applyResortHistory: applyResortHistory);
      } else {
        throw Exception('Failed to fetch getPositionPromotion info');
      }
    } on DioException catch (e) {
      loggerNoStack.e("리조트 조회 실패 $e");
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  // 승급 요청 취소
  Future<void> patchResortBenefit({
    required String resortBenefitId,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true, error: null); // 상태를 로딩으로 설정

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.patchResortBenefit(
        resortBenefitId: resortBenefitId,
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
