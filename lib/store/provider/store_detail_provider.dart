// store_data_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/store/model/side_bar_details_info.dart';
import 'package:plandar/store/model/store_quickscroll_model.dart';
import 'package:plandar/store/repository/store_repository.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/logging/logger.dart';

final storeDataProvider = FutureProvider.autoDispose<StoreQuickscrollModel?>((ref) async {
  final selectedDate = ref.watch(selectedDateProvider);
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  String date = '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}';

  try {
    final resGrade = await repository.getStoreGrade();
    final resSales = await repository.getStoreMonthlySales(date: date);
    loggerNoStack.w("resGrade::::⚡️ ${resGrade.data}");
    loggerNoStack.w("resSales::::⚡️⭐️ ${resSales.data}");
    final jsonGrade = resGrade.data!.toJson();
    final jsonSales = resSales.data!.toJson();
    StoreQuickscrollModel newResponse =
        StoreQuickscrollModel.fromJson({...jsonGrade, ...jsonSales});
    return newResponse;
  } on DioException catch (e) {
    loggerNoStack.w(e.message);
    loggerNoStack.w(e.response?.data);
    ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
    if (errorResponse.code == "M034") {
      // 특정 에러 처리
      throw Exception("M034");
    }
    throw Exception(e.message);
  }
});

// store_details_provider.dart

final storeDetailsProvider = FutureProvider<SideBarDetailsInfoModel?>((ref) async {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  try {
    final resp = await repository.getDetailsInfo();
    loggerNoStack.w("test: $resp");
    loggerNoStack.w(resp.data);
    return resp.data;
  } on DioException catch (e) {
    loggerNoStack.w(e.message);
    loggerNoStack.w(e.response?.data);
    ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
    if (errorResponse.code == "M034") {
      // 특정 에러 처리
      throw Exception("M034");
    }
    throw Exception(e.message);
  }
});

// selected_date_provider.dart

// selected_date_provider.dart

class SelectedDate {
  final int year;
  final int month;

  SelectedDate({required this.year, required this.month});

  SelectedDate copyWith({int? year, int? month}) {
    return SelectedDate(
      year: year ?? this.year,
      month: month ?? this.month,
    );
  }
}

class SelectedDateNotifier extends StateNotifier<SelectedDate> {
  SelectedDateNotifier()
      : super(SelectedDate(year: DateTime.now().year, month: DateTime.now().month));

  void updateDate(int year, int month) {
    state = state.copyWith(year: year, month: month);
  }
}

final selectedDateProvider = StateNotifierProvider<SelectedDateNotifier, SelectedDate>((ref) {
  return SelectedDateNotifier();
});
