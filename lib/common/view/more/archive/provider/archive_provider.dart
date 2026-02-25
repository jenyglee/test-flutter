import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/archive/model/archive_categories_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_detail_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_filelist_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:dio/dio.dart';
import '../repository/archive_repository.dart';

final archiveRepositoryProvider = Provider<ArchiveRepository>((ref) {
  final dio = ref.read(dioProvider);
  return ArchiveRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

// 자료실 카테고리 조회 상태를 관리하는 Provider
final archiveCategoriesProvider = StateNotifierProvider.autoDispose<ArchiveCategoriesNotifier,
    AsyncValue<List<ArchiveCategoriesModel>>>((ref) {
  final repository = ref.read(archiveRepositoryProvider);
  return ArchiveCategoriesNotifier(repository);
});

// 자료실 목록 상태를 관리하는 Provider
final archiveListProvider =
    StateNotifierProvider.autoDispose<ArchiveListNotifier, ArchiveListState>((ref) {
  final repository = ref.read(archiveRepositoryProvider);
  return ArchiveListNotifier(repository);
});

// 자료실 검색 상태를 관리하는 Provider
final archiveSearchProvider =
    StateNotifierProvider<ArchiveSearchNotifier, AsyncValue<ApiResponsePaging<ArchiveModel>>>(
        (ref) {
  final repository = ref.read(archiveRepositoryProvider);
  return ArchiveSearchNotifier(repository);
});

// 자료실 상세 조회 상태를 관리하는 Provider
final archiveDetailProvider =
    StateNotifierProvider.family<ArchiveDetailNotifier, AsyncValue<ArchiveDetailModel>, int>(
        (ref, archiveId) {
  final repository = ref.read(archiveRepositoryProvider);
  return ArchiveDetailNotifier(repository, archiveId);
});

// 파일 다운로드 상태를 관리하는 Provider
final archiveDownloadProvider = FutureProvider.family<ApiResponse, int>((ref, archiveId) async {
  final repository = ref.read(archiveRepositoryProvider);
  return repository.getArchiveFileDownload(archiveId: archiveId);
});

// 파일 리스트 목록 조회
final archiveFileListProvider =
    StateNotifierProvider<ArchiveFileListNotifier, ArchiveListState>((ref) {
  final repository = ref.read(archiveRepositoryProvider);
  return ArchiveFileListNotifier(repository);
});

class ArchiveListState {
  final List<ArchiveModel> archives;
  final List<ArchiveFileListModel> archiveFileListModel;
  final int currentPage;
  final bool last;
  final bool isLoading;
  final String? error;

  ArchiveListState({
    this.archives = const [],
    this.archiveFileListModel = const [],
    this.currentPage = 0,
    this.last = true,
    this.isLoading = false,
    this.error,
  });

  ArchiveListState copyWith({
    List<ArchiveModel>? archives,
    List<ArchiveFileListModel>? archiveFileListModel,
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
  }) {
    return ArchiveListState(
      archives: archives ?? this.archives,
      archiveFileListModel: archiveFileListModel ?? this.archiveFileListModel,
      currentPage: currentPage ?? this.currentPage,
      last: last ?? this.last,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ArchiveCategoriesNotifier extends StateNotifier<AsyncValue<List<ArchiveCategoriesModel>>> {
  final ArchiveRepository repository;

  ArchiveCategoriesNotifier(this.repository) : super(const AsyncValue.loading()) {
    fetchArchiveCategories();
  }

  Future<void> fetchArchiveCategories() async {
    try {
      state = const AsyncValue.loading();
      // API 응답이 List<ArchiveCategoriesModel>인지 확인
      final ApiResponse<List<ArchiveCategoriesModel>> response =
          await repository.getArchiveCategories();
      if (response.code == "S200" && response.data != null) {
        final categories = response.data!;
        state = AsyncValue.data(categories);
        loggerNoStack.i('자료실 카테고리 조회 성공');
      } else {
        throw Exception('자료실 카테고리 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 카테고리 조회 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}

class ArchiveListNotifier extends StateNotifier<ArchiveListState> {
  final ArchiveRepository repository;

  ArchiveListNotifier(this.repository) : super(ArchiveListState());

  /// 화면 전환 시 이전 데이터를 즉시 지우기 위한 헬퍼
  void clearArchives() {
    state = state.copyWith(
      archives: [],
      isLoading: false,
      last: false,
      currentPage: 0,
      error: null,
    );
  }

  Future<void> fetchArchiveList({
    required int categoryId,
    bool isLoadMore = false,
  }) async {
    loggerNoStack
        .i('fetchArchiveList called with categoryId: $categoryId, isLoadMore: $isLoadMore');
    if (state.isLoading) {
      loggerNoStack.i('자료실 목록 조회 중이므로 무시: categoryId=$categoryId, isLoadMore');
      return;
    }

    if (isLoadMore && state.last) {
      loggerNoStack.i('마지막 페이지입니다. 더 이상 데이터를 가져올 수 없습니다.');
      return;
    }

    try {
      loggerNoStack.i('자료실 목록 조회 시작: categoryId=$categoryId, isLoadMore=$isLoadMore');
      state = state.copyWith(isLoading: true, error: null);

      final page = isLoadMore ? state.currentPage + 1 : 0;
      final response = await repository.getArchiveList(
        categoryId: categoryId,
        page: page,
      );

      if (response.code == "S200") {
        final newArchives = response.data?.contents ?? [];
        final last = response.data?.last ?? false;

        final updatedArchives = isLoadMore ? [...state.archives, ...newArchives] : newArchives;

        state = state.copyWith(
          archives: updatedArchives,
          currentPage: page,
          last: last,
          isLoading: false,
        );

        loggerNoStack.i('자료실 목록 조회 성공: 페이지 $page');
      } else {
        throw Exception('자료실 목록 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 목록 조회 실패: ${e.message}');
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refreshArchiveList({required int categoryId}) async {
    // 1) 기존 데이터 클리어
    clearArchives();

    // 2) 로딩 상태로 전환
    state = state.copyWith(isLoading: true, error: null);

    try {
      // 3) 첫 페이지 API 호출
      final response = await repository.getArchiveList(
        categoryId: categoryId,
        page: 0,
      );

      if (response.code == "S200" && response.data != null) {
        final archives = response.data!.contents;
        final last = response.data!.last;

        // 4) 새로운 데이터로 상태 업데이트
        state = state.copyWith(
          archives: archives,
          currentPage: 0,
          last: last,
          isLoading: false,
        );
        loggerNoStack.i('자료실 목록 새로고침 성공: 페이지 0');
      } else {
        throw Exception('자료실 목록 새로고침 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 목록 새로고침 실패: ${e.message}');
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

class ArchiveSearchNotifier extends StateNotifier<AsyncValue<ApiResponsePaging<ArchiveModel>>> {
  final ArchiveRepository repository;

  ArchiveSearchNotifier(this.repository) : super(const AsyncValue.loading());

  Future<void> searchArchives({required String target, required int page}) async {
    try {
      state = const AsyncValue.loading();
      final response = await repository.getSearchArchiveFile(
        target: target,
        page: page,
      );
      if (response.code == "S200") {
        state = AsyncValue.data(response);
        loggerNoStack.i('자료실 검색 성공: 페이지 $page');
      } else {
        throw Exception('자료실 검색 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 검색 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}

class ArchiveDetailNotifier extends StateNotifier<AsyncValue<ArchiveDetailModel>> {
  final ArchiveRepository repository;
  final int archiveId;

  ArchiveDetailNotifier(this.repository, this.archiveId) : super(const AsyncValue.loading()) {
    fetchArchiveDetail();
  }

  Future<void> fetchArchiveDetail() async {
    try {
      state = const AsyncValue.loading();
      final response = await repository.getArchiveDetail(archiveId: archiveId);
      if (response.code == "S200" && response.data != null) {
        state = AsyncValue.data(response.data!);
        loggerNoStack.i('자료실 상세 조회 성공: archiveId=$archiveId');
      } else {
        throw Exception('자료실 상세 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 상세 조회 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}

class ArchiveFileListNotifier extends StateNotifier<ArchiveListState> {
  final ArchiveRepository repository;

  ArchiveFileListNotifier(this.repository) : super(ArchiveListState());

  Future<void> fetchArchiveFileList({
    required int archiveId,
  }) async {
    // 요청 시작 시 isLoading을 true로 설정
    state = state.copyWith(isLoading: true, error: null);
    try {
      loggerNoStack.i('fetchArchiveFileList called with archiveId: $archiveId');

      final response = await repository.getArchiveFileList(archiveId: archiveId);
      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i('자료실 파일리스트 조회 성공: archiveId=$archiveId');
        loggerNoStack.i('자료실 파일리스트 조회 성공: ${response.data!}');
        state = state.copyWith(
          isLoading: false,
          archiveFileListModel: response.data!,
        );
        loggerNoStack.i('자료실 파일리스트 조회 완료: archiveId=$archiveId');
      } else {
        throw Exception('자료실 상세 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('자료실 상세 조회 실패: ${e.message}');
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e, stack) {
      loggerNoStack.e('예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
