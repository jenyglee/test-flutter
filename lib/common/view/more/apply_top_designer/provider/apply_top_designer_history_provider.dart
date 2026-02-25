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
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final applyTopDesignerHistoryProvider =
    StateNotifierProvider<ApplyTopDesignerHistoryNotifer, ApplyTopDesignerHistoryState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ApplyTopDesignerHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return ApplyTopDesignerHistoryNotifer(repository); // ref 추가
});

class ApplyTopDesignerHistoryState {
  final bool isLoading;
  final String? error;
  final String? errorCode;
  final String? stateCode;
  final bool isCancelled;
  late final ApplyTopDesignerHistoryModel? applyTopDesignerHistory;

  ApplyTopDesignerHistoryState({
    this.isLoading = false,
    this.error,
    this.errorCode, // 새로운 필드 추가
    this.applyTopDesignerHistory,
    this.isCancelled = false,
    this.stateCode, // 새로운 필드 추가
  });

  ApplyTopDesignerHistoryState copyWith({
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
    String? stateCode,
    bool? isCancelled, // 새로운 필드 추가
    ApplyTopDesignerHistoryModel? applyTopDesignerHistory,
  }) {
    return ApplyTopDesignerHistoryState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      stateCode: stateCode,
      applyTopDesignerHistory: applyTopDesignerHistory ?? this.applyTopDesignerHistory,
      isCancelled: isCancelled ?? this.isCancelled,
    );
  }
}

class ApplyTopDesignerHistoryNotifer extends StateNotifier<ApplyTopDesignerHistoryState> {
  final ApplyTopDesignerHistoryRepository repository;

  ApplyTopDesignerHistoryNotifer(this.repository) : super(ApplyTopDesignerHistoryState());

  // 승급 요청 상세 조회
  Future<void> getPositionPromotion({
    required String topDesignerPromotionId,
  }) async {
    try {
      final response = await repository.getPositionPromotion(
        topDesignerPromotionId: topDesignerPromotionId,
      );

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i("승급 상세 조회 성공");
        loggerNoStack.i("승급 상세 조회 결과: ${response.data}");
        final applyTopDesignerHistory = response.data;
        state = state.copyWith(isLoading: false, applyTopDesignerHistory: applyTopDesignerHistory);
      } else {
        throw Exception('Failed to fetch getPositionPromotion info');
      }
    } on DioException catch (e) {
      loggerNoStack.e("승급 상세 조회 실패 $e");
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  // 승급 요청 취소
  Future<void> patchPositionPromotion({
    required String topDesignerPromotionId,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true, error: null); // 상태를 로딩으로 설정

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.patchPositionPromotion(
        topDesignerPromotionId: topDesignerPromotionId,
      );

      if (response.code == "S200" && response.data != null) {
        state = state.copyWith(
          isLoading: false,
          applyTopDesignerHistory: null, // 필요한 경우 상태 업데이트
          isCancelled: true, // 취소 성공 표시
        );
        state = state.copyWith(isLoading: false, stateCode: "S200");
        context.pop('cancel');
        context.pop('cancel');
        loggerNoStack.i("승급 요청 취소 성공");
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
