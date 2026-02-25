import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:dio/dio.dart';
import 'package:plandar/notice/view/ranking/model/ranking_country_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_popup_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_status_model.dart';

import '../repository/ranking_repository.dart';

//✨과제 ✨
// on DioException 파트가 중복되어 있음, 이부분의 중복을 제거하는 방법을 고안해보자...

//✨임시 주석✨
final rankingRepositoryProvider = Provider<RankingRepository>((ref) {
  final dio = ref.read(dioProvider);
  return RankingRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

// 랭킹 목록 상태를 관리하는 Provider
final rankingListProvider =
    StateNotifierProvider.autoDispose<RankingListNotifier, RankingListState>((ref) {
  final repository = ref.read(rankingRepositoryProvider);
  return RankingListNotifier(repository);
});

class RankingListState {
  final List<RankingModel> rankings;
  final int currentPage;
  final bool last;
  final bool isLoading;
  final String? error;
  final String? errorCode;
  final RankingModel? myRanking;
  final RankingPopupModel? deadlinePopup; // 팝업 데이터 추가
  final List<RankingCountryModel> rankingCountry;
  final RankingStatusModel? rankingStatus;

  RankingListState({
    this.rankings = const [],
    this.currentPage = 0,
    this.last = true,
    this.isLoading = false,
    this.error,
    this.errorCode, // 새로운 필드 추가
    this.myRanking,
    this.deadlinePopup,
    this.rankingCountry = const [],
    this.rankingStatus,
  });

  RankingListState copyWith({
    List<RankingModel>? rankings,
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
    RankingModel? myRanking,
    RankingPopupModel? deadlinePopup,
    List<RankingCountryModel>? rankingCountry,
    RankingStatusModel? rankingStatus,
  }) {
    return RankingListState(
      rankings: rankings ?? this.rankings,
      currentPage: currentPage ?? this.currentPage,
      last: last ?? this.last,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      myRanking: myRanking ?? this.myRanking,
      deadlinePopup: deadlinePopup ?? this.deadlinePopup,
      rankingCountry: rankingCountry ?? this.rankingCountry,
      rankingStatus: rankingStatus ?? this.rankingStatus,
    );
  }
}

class RankingListNotifier extends StateNotifier<RankingListState> {
  final RankingRepository repository;

  RankingListNotifier(this.repository) : super(RankingListState());

  Future<void> getRankingStatus({
    required String type,
    required String yearMonth,
  }) async {
    loggerNoStack.i('getRankingStatus called with type: $type, yearMonth: $yearMonth');

    if (state.isLoading) {
      loggerNoStack.i('getRankingStatus 조회중이기에 무시: type=$type, yearMonth=$yearMonth');
      return;
    }

    try {
      loggerNoStack.i('getRankingStatus 조회 시작');
      state = state.copyWith(isLoading: true, error: null);

      final response = await repository.getRankingStatus(
        type: type,
        yearMonth: yearMonth,
      );

      if (response.code == "S200") {
        final rankingStatus = response.data;
        state = state.copyWith(isLoading: false, rankingStatus: rankingStatus);
        loggerNoStack.i('getRankingStatus 조회 성공 ${rankingStatus?.toJson()}');
      } else {
        throw Exception('getRankingStatus 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('getRankingStatus 실패: ${e.message}');
      loggerNoStack.e('팝업 조회 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      loggerNoStack.w('getRankingStatus 실패: $errorCode');
      state = state.copyWith(
        isLoading: false,
        error: e.message,
        errorCode: errorCode,
      );
    } catch (e, stack) {
      loggerNoStack.e('getRankingStatus 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getMyRanking({
    required String type,
    required String yearMonth,
  }) async {
    loggerNoStack.i('getMyRanking called with type: $type, yearMonth: $yearMonth');

    if (state.isLoading) {
      loggerNoStack.i('나의 랭킹 조회 중이므로 무시: type=$type, yearMonth=$yearMonth');
      return;
    }

    try {
      loggerNoStack.i('나의 랭킹 조회 시작');
      state = state.copyWith(isLoading: true, error: null);

      final response = await repository.getMyRanking(
        type: type,
        yearMonth: yearMonth,
      );

      if (response.code == "S200") {
        final myRanking = response.data;
        state = state.copyWith(isLoading: false, myRanking: myRanking);
        loggerNoStack.i('나의 랭킹 조회 성공 ${myRanking?.toJson()}');
      } else {
        throw Exception('나의 랭킹 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('getRankingStatus 실패: ${e.message}');
      loggerNoStack.e('팝업 조회 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      loggerNoStack.w('getRankingStatus 실패: $errorCode');
      state = state.copyWith(
        isLoading: false,
        error: e.message,
        errorCode: errorCode,
      );
    } catch (e, stack) {
      loggerNoStack.e('getRankingStatus 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getDeadlinePopup({
    required String type,
  }) async {
    loggerNoStack.i('getDeadlinePopup called with type: $type');

    if (state.isLoading) {
      loggerNoStack.i('getDeadlinePopup 팝업 조회 중이므로 무시: type=$type');
      return;
    }

    try {
      state = state.copyWith(isLoading: true, error: null);

      loggerNoStack.i('getDeadlinePopup 팝업 조회 시작: type=$type');
      final response = await repository.getDeadlinePopup(
        type: type,
      );

      if (response.code == "S200") {
        loggerNoStack.f('팝업 조회 성공: ${response.data}');
        final popup = response.data;
        state = state.copyWith(isLoading: false, deadlinePopup: popup);
      } else {
        throw Exception('팝업 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('getRankingStatus 실패: ${e.message}');
      loggerNoStack.e('팝업 조회 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      loggerNoStack.w('getRankingStatus 실패: $errorCode');
      state = state.copyWith(
        isLoading: false,
        error: e.message,
        errorCode: errorCode,
      );
    } catch (e, stack) {
      loggerNoStack.e('getRankingStatus 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getRankingList({
    required String type,
    required String yearMonth,
    required int page,
    bool isLoadMore = false,
  }) async {
    loggerNoStack.i('getRankingList called with type: $type, yearMotnth: $yearMonth, page: $page');
    if (state.isLoading) {
      loggerNoStack.i('랭킹 리스트 조회 중이므로 무시: type=$type, yearMonth=$yearMonth');
      state = state.copyWith(isLoading: true, error: null);
    }

    if (isLoadMore && state.last) {
      loggerNoStack.i('마지막 페이지입니다. 더 이상 데이터를 가져올 수 없습니다.');
      return;
    }

    if (type == "COUNTRY") {
      state.rankings.clear();
      try {
        loggerNoStack.i("랭킹리스트 조회 시작");
        state = state.copyWith(isLoading: true, error: null);

        final response = await repository.getRankingList(
          type: type,
          yearMonth: yearMonth,
          page: 0,
        );

        if (response.code == "S200") {
          loggerNoStack.f("성공시의 타입은 무엇이었나? : + $type");
          loggerNoStack.i('랭킹 리스트 목록 조회 성공: ${response.data?.contents}');
          final newRankings = response.data?.contents ?? [];
          final last = response.data?.last ?? false;

          final updatedRankings = isLoadMore ? [...state.rankings, ...newRankings] : newRankings;

          state = state.copyWith(
            rankings: updatedRankings,
            currentPage: page,
            last: last,
            isLoading: false,
          );

          loggerNoStack.i('랭킹 리스트 목록  성공: 페이지 $page');
        } else {
          throw Exception('랭킹 리스트 목록 실패: ${response.message}');
        }
      } on DioException catch (e, stack) {
        loggerNoStack.e('getRankingStatus 실패: ${e.message}');
        loggerNoStack.e('팝업 조회 실패: ${e.message}');
        String? errorCode;
        if (e.response?.data != null) {
          try {
            final data = e.response!.data;
            if (data is Map<String, dynamic> && data.containsKey('code')) {
              errorCode = data['code'] as String?;
            }
          } catch (_) {}
        }
        loggerNoStack.w('getRankingStatus 실패: $errorCode');
        state = state.copyWith(
          isLoading: false,
          error: e.message,
          errorCode: errorCode,
        );
      } catch (e, stack) {
        loggerNoStack.e('getRankingStatus 예기치 못한 오류: $e');
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    } else {
      loggerNoStack.i("랭킹리스트 조회 시작");
      try {
        loggerNoStack.i("랭킹리스트 조회 시작");
        state = state.copyWith(isLoading: true, error: null);

        final page = isLoadMore ? state.currentPage + 1 : 0;
        final response = await repository.getRankingList(
          type: type,
          yearMonth: yearMonth,
          page: page,
        );

        if (response.code == "S200") {
          loggerNoStack.f("성공시의 타입은 무엇이었나? : + $type");
          loggerNoStack.i('랭킹 리스트 목록 조회 성공: ${response.data?.contents}');
          final newRankings = response.data?.contents ?? [];
          final last = response.data?.last ?? false;

          final updatedRankings = isLoadMore ? [...state.rankings, ...newRankings] : newRankings;

          state = state.copyWith(
            rankings: updatedRankings,
            currentPage: page,
            last: last,
            isLoading: false,
          );

          loggerNoStack.i('랭킹 리스트 목록  성공: 페이지 $page');
        } else {
          throw Exception('랭킹 리스트 목록 실패: ${response.message}');
        }
      } on DioException catch (e, stack) {
        loggerNoStack.e('getRankingStatus 실패: ${e.message}');
        loggerNoStack.e('팝업 조회 실패: ${e.message}');
        String? errorCode;
        if (e.response?.data != null) {
          try {
            final data = e.response!.data;
            if (data is Map<String, dynamic> && data.containsKey('code')) {
              errorCode = data['code'] as String?;
            }
          } catch (_) {}
        }
        loggerNoStack.w('getRankingStatus 실패: $errorCode');
        state = state.copyWith(
          isLoading: false,
          error: e.message,
          errorCode: errorCode,
        );
      } catch (e, stack) {
        loggerNoStack.e('getRankingStatus 예기치 못한 오류: $e');
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    }

    return null;
  }

  Future<void> refreshRankingList({
    required String type,
    required String yearMonth,
  }) async {
    loggerNoStack.i('refreshRankingList called with type: $type, yearMonth: $yearMonth');

    if (state.isLoading) {
      loggerNoStack.i('랭킹 목록 새로고침 중이므로 무시: type=$type, yearMonth=$yearMonth');
    }

    // 상태 초기화
    state = state.copyWith(isLoading: true, error: null, currentPage: 0, last: true);

    // 첫 페이지 데이터 로드
    await getRankingList(
      type: type,
      yearMonth: yearMonth,
      isLoadMore: false,
      page: 0,
    );

    loggerNoStack.i('랭킹 목록 새로고침 완료');
  }
}
