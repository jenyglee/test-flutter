import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/comeback_allowance/model/comeback_allowance_history_model.dart';
import 'package:plandar/common/view/more/comeback_allowance/repository/comeback_allowance_history_repository.dart';
import 'package:plandar/config/baseurl.dart';

// State class
class ComebackAllowanceHistoryState {
  final ComebackAllowanceHistoryModel? comebackAllowanceHistory;
  final bool isLoading;
  final String? error;

  ComebackAllowanceHistoryState({
    this.comebackAllowanceHistory,
    this.isLoading = false,
    this.error,
  });

  ComebackAllowanceHistoryState copyWith({
    ComebackAllowanceHistoryModel? comebackAllowanceHistory,
    bool? isLoading,
    String? error,
  }) {
    return ComebackAllowanceHistoryState(
      comebackAllowanceHistory: comebackAllowanceHistory ?? this.comebackAllowanceHistory,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Provider
final comebackAllowanceHistoryProvider =
    StateNotifierProvider<ComebackAllowanceHistoryNotifier, ComebackAllowanceHistoryState>((ref) {
  final dio = Dio();
  dio.options.headers['Content-Type'] = 'application/json';
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository =
      ComebackAllowanceHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return ComebackAllowanceHistoryNotifier(repository);
});

// Notifier
class ComebackAllowanceHistoryNotifier extends StateNotifier<ComebackAllowanceHistoryState> {
  final ComebackAllowanceHistoryRepository repository;

  ComebackAllowanceHistoryNotifier(this.repository)
      : super(ComebackAllowanceHistoryState());

  Future<void> getComebackAllowanceHistory({
    required String comebackAllowanceId,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await repository.getComebackAllowanceHistory(
        comebackAllowanceId: comebackAllowanceId,
      );

      loggerNoStack.f("컴백 수당 신청 내역 조회 response :: $response");

      if (response.code == "S200") {
        state = state.copyWith(
          comebackAllowanceHistory: response.data,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: "Failed to load comeback allowance history",
        );
      }
    } on DioException catch (e) {
      loggerNoStack.e("컴백 수당 신청 내역 조회 실패: $e");
      state = state.copyWith(
        isLoading: false,
        error: e.message,
      );
    }
  }

  Future<void> cancelComebackAllowance({
    required BuildContext context,
    required String comebackAllowanceId,
  }) async {
    try {
      final response = await repository.cancelComebackAllowance(
        comebackAllowanceId: comebackAllowanceId,
      );

      loggerNoStack.f("컴백 수당 신청 취소 response :: $response");

      if (response.code == "S200") {
        loggerNoStack.f("컴백 수당 신청 취소 성공");
        context.pop("cancel"); // 'cancel' 결과 반환
        context.pop("cancel"); // 한 번 더 pop하여 신청 내역 화면으로
      } else {
        throw Exception('Failed to cancel comeback allowance');
      }
    } on DioException catch (e) {
      loggerNoStack.e("컴백 수당 신청 취소 실패: $e");
      rethrow;
    }
  }
}
