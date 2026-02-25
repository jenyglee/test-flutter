import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/apply_history/model/apply_history_model.dart';
import 'package:plandar/common/view/more/apply_history/repository/apply_history_repository.dart';
import 'package:dio/dio.dart';

// 랭킹 목록 상태를 관리하는 Provider
final applyHistoryProvider =
    StateNotifierProvider<ApplyHistoryListNotifier, ApplyHistoryListState>((ref) {
  final repository = ref.read(applyHistoryRepositoryProvider);
  return ApplyHistoryListNotifier(repository);
});

class ApplyHistoryListState {
  final List<ApplyHistoryModel> applyHistories;
  final int currentPage;
  final bool last;
  final bool isLoading;
  final String? error;
  final String? errorCode;

  ApplyHistoryListState({
    this.applyHistories = const [],
    this.currentPage = 0,
    this.last = true,
    this.isLoading = false,
    this.error,
    this.errorCode,
  });

  ApplyHistoryListState copyWith({
    List<ApplyHistoryModel>? applyHistories,
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
  }) {
    return ApplyHistoryListState(
      applyHistories: applyHistories ?? this.applyHistories,
      currentPage: currentPage ?? this.currentPage,
      last: last ?? this.last,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
    );
  }
}

class ApplyHistoryListNotifier extends StateNotifier<ApplyHistoryListState> {
  final ApplyHistoryRepository repository;

  ApplyHistoryListNotifier(this.repository) : super(ApplyHistoryListState());

  Future<void> getApplyHistories({
    required String applicationType,
    required int page,
  }) async {
    loggerNoStack.i('getApplyHistories called with type: $applicationType, page: $page');

    if (state.isLoading) {
      loggerNoStack.i('getApplyHistories 조회중이기에 무시: applicationType=$applicationType, page=$page');
      return;
    }

    try {
      loggerNoStack.i('getApplyHistories 조회 시작');
      state = state.copyWith(isLoading: true, error: null);

      final response = await repository.getApplyHistories(
        applicationType: applicationType,
        page: page,
      );

      if (response.code == "S200") {
        final histories = response.data?.contents ?? [];
        final isLastPage = response.data?.last ?? false;

        state = state.copyWith(
          applyHistories: page == 0 ? histories : [...state.applyHistories, ...histories],
          currentPage: page,
          last: isLastPage,
          isLoading: false,
        );

        loggerNoStack.i('getApplyHistories 조회 성공 ${histories.length}건');
      } else {
        throw DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'getApplyHistories 조회 실패: ${response.message}',
        );
      }
    } catch (e) {
      loggerNoStack.e('getApplyHistories 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // 추가: 더 많은 데이터를 로드하는 메서드
  Future<void> loadMore({
    required String applicationType,
  }) async {
    if (state.last || state.isLoading) {
      loggerNoStack.i('더 이상 로드할 데이터가 없거나 이미 로딩 중입니다.');
      return;
    }
    await getApplyHistories(
      applicationType: applicationType,
      page: state.currentPage + 1,
    );
  }

  // 추가: 데이터를 새로 고침하는 메서드
  Future<void> refresh({
    required String applicationType,
  }) async {
    state = state.copyWith(
      applyHistories: [],
      currentPage: 0,
      last: false,
      isLoading: false,
      error: null,
      errorCode: null,
    );
    await getApplyHistories(
      applicationType: applicationType,
      page: 0,
    );
  }
}
