import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/contractor/model/contractor_category_model.dart';
import 'package:plandar/contractor/repository/contractor_repository.dart';

class ContractorCategoryState {
  final List<ContractorCategoryModel> categories;
  final bool isLoading;

  ContractorCategoryState({
    this.categories = const [],
    this.isLoading = false,
  });

  ContractorCategoryState copyWith({
    List<ContractorCategoryModel>? categories,
    bool? isLoading,
  }) {
    return ContractorCategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

final contractorCategoryProvider =
    StateNotifierProvider.autoDispose<ContractorCategoryNotifier, ContractorCategoryState>(
  (ref) => ContractorCategoryNotifier(),
);

class ContractorCategoryNotifier extends StateNotifier<ContractorCategoryState> {
  ContractorCategoryNotifier() : super(ContractorCategoryState());

  Future<int?> loadCategories(String type) async {
    if (state.isLoading) return null;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = ContractorRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getContractorCategories(type: type);

      if (response != null && response.data != null) {
        final categories = response.data!;
        state = state.copyWith(categories: categories, isLoading: false);

        // Return the first category's ID
        loggerNoStack.f("카테고리 아이디 채크 : ${categories.first.categoryId}");
        return categories.isNotEmpty ? categories.first.categoryId : null;
      } else {
        state = state.copyWith(isLoading: false);
        return null;
      }
    } on DioException catch (e) {
      loggerNoStack.e("카테고리 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
      return null;
    }
  }
}
