import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/contractor/model/contractor_model.dart';
import 'package:plandar/contractor/repository/contractor_repository.dart';

// contractorNotifierProvider를 정의합니다.
final contractorNotifierProvider =
    StateNotifierProvider.autoDispose<ContractorNotifier, ContractorState>(
  (ref) => ContractorNotifier(),
);

class ContractorState {
  final List<ContractorResponse?> contractors;
  final bool isLoadingInitial;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasPermissionError;

  ContractorState({
    this.contractors = const [],
    this.isLoadingInitial = false,
    this.isLoadingMore = false,
    this.currentPage = 0,
    this.hasPermissionError = false,
  });

  ContractorState copyWith({
    List<ContractorResponse?>? contractors,
    bool? isLoadingInitial,
    bool? isLoadingMore,
    int? currentPage,
    bool? hasPermissionError,
  }) {
    return ContractorState(
      contractors: contractors ?? this.contractors,
      isLoadingInitial: isLoadingInitial ?? this.isLoadingInitial,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasPermissionError: hasPermissionError ?? this.hasPermissionError,
    );
  }
}

class ContractorNotifier extends StateNotifier<ContractorState> {
  ContractorNotifier() : super(ContractorState());

  Future<void> loadMore({required int categoryId, required String type}) async {
    loggerNoStack.f("loadMore called with categoryId: $categoryId");
    if (state.isLoadingInitial || state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true);
    final newPage = state.currentPage + 1;
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = ContractorRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getContractorList(
        categoryId: categoryId,
        page: newPage,
        type: type,
      );

      if (response.data != null) {
        loggerNoStack.f("loadMore response: ${response.data!.salonInfos}");
        state = state.copyWith(
          contractors: [...state.contractors, ...response.data!.salonInfos],
          currentPage: newPage,
          isLoadingMore: false,
        );
      } else {
        state = state.copyWith(isLoadingMore: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("업체 조회 에러11: ${e.response!.data["message"]}");
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.e("업체 조회 에러11 ${errorResponse.message}");
      loggerNoStack.w(e.response!.statusCode);
      state = state.copyWith(isLoadingMore: false);
    }
  }

  Future<void> refresh({required int categoryId, required String type}) async {
    if (state.isLoadingInitial || state.isLoadingMore) return;

    state = state.copyWith(isLoadingInitial: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = ContractorRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getContractorList(
        categoryId: categoryId,
        page: 0,
        type: type,
      );

      if (response.data != null) {
        state = state.copyWith(
          contractors: response.data!.salonInfos,
          currentPage: 0,
          isLoadingInitial: false,
          hasPermissionError: false,
        );
      } else {
        state = state.copyWith(isLoadingInitial: false, hasPermissionError: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("업체 조회 에러22: ${e.response!.data["message"]}");
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.w(e.response!.statusCode);
      loggerNoStack.w(errorResponse.message);
      loggerNoStack.w(errorResponse.code);
      switch (errorResponse.code) {
        case "CC002":
          loggerNoStack.w("CC002가 나왔다");
          state = state.copyWith(isLoadingInitial: false, hasPermissionError: true);
          break;
        default:
          state = state.copyWith(isLoadingInitial: false, hasPermissionError: true);
          break;
      }
    }
  }

  // 새로 추가: contractorId를 기반으로 contractor detail API 호출 메서드
  Future<void> fetchContractorDetail({required int salonId}) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = ContractorRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getContractorDetail(salonId: salonId);
      if (response.code == "S200" && response.data != null) {
        loggerNoStack.i("Contractor Detail 조회 성공: ${response.data}");
      } else {
        loggerNoStack.e("Contractor Detail 조회 에러: ${response.message}");
        throw Exception("Contractor Detail 조회 실패");
      }
    } on DioException catch (e) {
      loggerNoStack.e("Contractor Detail DioException: ${e.response?.data}");
      throw Exception(e.message);
    }
  }
}
