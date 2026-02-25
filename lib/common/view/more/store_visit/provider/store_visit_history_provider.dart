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
import 'package:plandar/common/view/more/store_visit/model/store_visit_history_model.dart';
import 'package:plandar/common/view/more/store_visit/model/store_visit_model.dart';
import 'package:plandar/common/view/more/store_visit/repository/store_visit_history_repository.dart';
import 'package:plandar/common/view/more/store_visit/repository/store_visit_repository.dart';
import 'package:plandar/config/baseurl.dart';

// Provider for the SubmitCommentNotifier
final storeVisitHistoryProvider =
    StateNotifierProvider<StoreVisitNotifier, StoreVisitHistoryState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = StoreVisitHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return StoreVisitNotifier(repository); // ref 추가
});

class StoreVisitHistoryState {
  final bool isLoading;
  final String? error;
  final String? errorCode;
  final StoreVisitHistoryModel? storeVisitHistoryHistory;

  StoreVisitHistoryState({
    this.isLoading = false,
    this.error,
    this.errorCode, // 새로운 필드 추가
    this.storeVisitHistoryHistory,
  });

  StoreVisitHistoryState copyWith({
    bool? isLoading,
    String? error,
    String? errorCode,
    StoreVisitHistoryModel? storeVisitHistoryHistory,
  }) {
    return StoreVisitHistoryState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      storeVisitHistoryHistory: storeVisitHistoryHistory ?? this.storeVisitHistoryHistory,
    );
  }
}

class StoreVisitNotifier extends StateNotifier<StoreVisitHistoryState> {
  final StoreVisitHistoryRepository repository;

  StoreVisitNotifier(this.repository) : super(StoreVisitHistoryState());

  // 승급 요청 상세 조회
  Future<void> getStoreVisitHistory({
    required String storeVisitId,
  }) async {
    try {
      final response = await repository.getStoreVisitHistory(
        storeVisitId: storeVisitId,
      );

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i("매장 방문 히스토리 조회 성공");
        loggerNoStack.i("매장 방문 히스토리 상세 조회 결과: ${response.data}");
        final storeVisitHistoryHistory = response.data;
        state =
            state.copyWith(isLoading: false, storeVisitHistoryHistory: storeVisitHistoryHistory);
      } else {
        throw Exception('Failed to fetch 매장 방문 히스토리 info');
      }
    } on DioException catch (e) {
      loggerNoStack.e("매장 방문 히스토리 상세 조회 실패 $e");
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  // 승급 요청 취소
  Future<void> patchStoreVisit({
    required String storeVisitId,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true, error: null); // 상태를 로딩으로 설정

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.patchStoreVisit(
        storeVisitId: storeVisitId,
      );

      if (response.code == "S200" && response.data != null) {
        context.pop('cancel');
        context.pop('cancel');
      } else {
        throw Exception('매장 방문 취소 실패');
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
