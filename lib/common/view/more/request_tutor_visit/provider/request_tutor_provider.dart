import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/archive/model/archive_detail_model.dart';
import 'package:plandar/common/view/more/request_tutor_visit/model/request_tutor_detail_model.dart';
import 'package:plandar/common/view/more/request_tutor_visit/model/request_tutor_model.dart';
import 'package:plandar/common/view/more/request_tutor_visit/repository/request_tutor_repository.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:dio/dio.dart';

final requestTutorRepositoryProvider = Provider<RequestTutorRepository>((ref) {
  final dio = ref.read(dioProvider);
  return RequestTutorRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

// 방문 강사 요청 카테고리 조회 상태를 관리하는 Provider
final requestTutorCategoriesProvider = StateNotifierProvider.autoDispose<
    RequestTutorCategoriesNotifier, AsyncValue<List<TopTabBarModel>>>((ref) {
  final repository = ref.read(requestTutorRepositoryProvider);
  return RequestTutorCategoriesNotifier(repository);
});

// 방문 강사 요청 목록 상태를 관리하는 Provider
final requestTutorListProvider =
    StateNotifierProvider<RequestTutorListNotifier, RequestTutorListState>((ref) {
  final repository = ref.read(requestTutorRepositoryProvider);
  return RequestTutorListNotifier(repository);
});

// 방문 강사 요청 상세 조회 상태를 관리하는 Provider
final requestTutorDetailProvider = StateNotifierProvider.family<RequestTutorDetailNotifier,
    AsyncValue<RequestTutorDetailModel>, int>((ref, archiveId) {
  final repository = ref.read(requestTutorRepositoryProvider);
  return RequestTutorDetailNotifier(repository, archiveId);
});

class RequestTutorListState {
  final List<RequestTutorModel> requestTutors;
  final int currentPage;
  final bool last;
  final bool isLoading;
  final String? error;

  RequestTutorListState({
    this.requestTutors = const [],
    this.currentPage = 0,
    this.last = true,
    this.isLoading = false,
    this.error,
  });

  RequestTutorListState copyWith({
    List<RequestTutorModel>? requestTutors,
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
  }) {
    return RequestTutorListState(
      requestTutors: requestTutors ?? this.requestTutors,
      currentPage: currentPage ?? this.currentPage,
      last: last ?? this.last,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class RequestTutorCategoriesNotifier extends StateNotifier<AsyncValue<List<TopTabBarModel>>> {
  final RequestTutorRepository repository;

  RequestTutorCategoriesNotifier(this.repository) : super(const AsyncValue.loading()) {
    fetchRequestTutorCategories();
  }

  Future<void> fetchRequestTutorCategories() async {
    try {
      state = const AsyncValue.loading();
      final ApiResponse<List<TopTabBarModel>> response =
          await repository.getRequestTutorCategories();

      if (response.code == "S200" && response.data != null) {
        // 1) 기본 '전체' 카테고리 추가
        final defaultCategory = TopTabBarModel(categoryId: 0, name: '전체');
        final List<TopTabBarModel> categories = [
          defaultCategory,
          ...response.data!,
        ];

        state = AsyncValue.data(categories);
        loggerNoStack.i('방문 강사 요청 카테고리 조회 성공 (${categories.length}개)');
      } else {
        throw Exception('방문 강사 요청 카테고리 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('방문 강사 요청 카테고리 조회 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('방문 강사 요청 예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}

class RequestTutorListNotifier extends StateNotifier<RequestTutorListState> {
  final RequestTutorRepository repository;

  RequestTutorListNotifier(this.repository) : super(RequestTutorListState());

  Future<void> fetchRequestTutorList({
    required int categoryId,
    bool isLoadMore = false,
  }) async {
    loggerNoStack
        .i('fetchArchiveList called with categoryId: $categoryId, isLoadMore: $isLoadMore');
    if (state.isLoading) {
      loggerNoStack.i('방문 강사 목록 조회 중이므로 무시: categoryId=$categoryId, isLoadMore');
      return;
    }

    if (isLoadMore && state.last) {
      loggerNoStack.i('마지막 페이지입니다. 더 이상 데이터를 가져올 수 없습니다.');
      return;
    }

    try {
      loggerNoStack.i('방문 강사 목록 조회 시작: categoryId=$categoryId, isLoadMore=$isLoadMore');
      state = state.copyWith(isLoading: true, error: null);

      final page = isLoadMore ? state.currentPage + 1 : 0;
      final response = await repository.getRequestTutorList(
        categoryId: categoryId == 0 ? null : categoryId,
        page: page,
      );

      if (response.code == "S200") {
        final newArchives = response.data?.contents ?? [];
        final last = response.data?.last ?? false;

        final requestTutors = isLoadMore ? [...state.requestTutors, ...newArchives] : newArchives;

        state = state.copyWith(
          requestTutors: requestTutors,
          currentPage: page,
          last: last,
          isLoading: false,
        );

        loggerNoStack.i('방문 강사 목록 조회 성공: 페이지 $page');
      } else {
        throw Exception('방문 강사 목록 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('방문 강사 목록 조회 실패: ${e.message}');
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e, stack) {
      loggerNoStack.e('방문 강사 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refreshRequestTutorList({required int categoryId}) async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null, currentPage: 0, last: true);

      final response = await repository.getRequestTutorList(
        categoryId: categoryId == 0 ? null : categoryId,
        page: 0,
      );

      if (response.code == "S200" && response.data != null) {
        final requestTutors = response.data!.contents ?? [];
        final last = response.data!.last;

        state = state.copyWith(
          requestTutors: requestTutors,
          currentPage: 0,
          last: last,
          isLoading: false,
        );
        loggerNoStack.i('방문 강사 목록 새로고침 성공: 페이지 0');
      } else {
        throw Exception('방문 강사 목록 새로고침 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('방문 강사 목록 새로고침 실패: ${e.message}');
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e, stack) {
      loggerNoStack.e('refreshArchiveList 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

class RequestTutorDetailNotifier extends StateNotifier<AsyncValue<RequestTutorDetailModel>> {
  final RequestTutorRepository repository;
  final int archiveId;

  RequestTutorDetailNotifier(this.repository, this.archiveId) : super(const AsyncValue.loading()) {
    fetchRequestTutorDetail();
  }

  Future<void> fetchRequestTutorDetail() async {
    try {
      state = const AsyncValue.loading();
      final response = await repository.getDetailRequestTutor(visitInstructorAskId: archiveId);
      if (response.code == "S200" && response.data != null) {
        state = AsyncValue.data(response.data!);
        loggerNoStack.i('방문 강사 상세 조회 성공: archiveId=$archiveId');
      } else {
        throw Exception('방문 강사 상세 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('방문 강사 상세 조회 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}
