// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:plandar/common/const/data.dart';
// import 'package:plandar/common/dio/dio.dart';
// import 'package:plandar/common/logging/logger.dart';
// import 'package:plandar/common/view/more/archive/model/archive_categories_model.dart';
// import 'package:plandar/common/view/more/archive/repository/archive_repository.dart';
// import 'package:plandar/config/baseurl.dart';
//
// class ArchiveCategoryState {
//   final List<ArchiveCategoriesModel> categories;
//   final bool isLoading;
//
//   ArchiveCategoryState({
//     this.categories = const [],
//     this.isLoading = false,
//   });
//
//   ArchiveCategoryState copyWith({
//     List<ArchiveCategoriesModel>? categories,
//     bool? isLoading,
//   }) {
//     return ArchiveCategoryState(
//       categories: categories ?? this.categories,
//       isLoading: isLoading ?? this.isLoading,
//     );
//   }
// }
//
// final archiveCategoryProvider =
//     StateNotifierProvider<ArchiveCategoryNotifier, ArchiveCategoryState>(
//   (ref) => ArchiveCategoryNotifier(),
// );
//
// class ArchiveCategoryNotifier extends StateNotifier<ArchiveCategoryState> {
//   ArchiveCategoryNotifier() : super(ArchiveCategoryState());
//
//   Future<int?> getArchiveCategories() async {
//     if (state.isLoading) return null;
//
//     state = state.copyWith(isLoading: true);
//     final dio = Dio();
//     dio.interceptors.add(CustomInterceptor(storage: storage));
//     final repository = ArchiveRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
//
//     try {
//       final response = await repository.getArchiveCategories();
//
//       if (response != null && response.data != null) {
//         final categories = response.data!;
//         state = state.copyWith(categories: categories, isLoading: false);
//
//         // Return the first category's ID
//         loggerNoStack.f("카테고리 아이디 채크 : ${categories.first.contractorCategoryId}");
//         return categories.isNotEmpty ? categories.first.contractorCategoryId : null;
//       } else {
//         state = state.copyWith(isLoading: false);
//         return null;
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("카테고리 조회 에러: ${e.response!.data["message"]}");
//       state = state.copyWith(isLoading: false);
//       return null;
//     }
//   }
// }
