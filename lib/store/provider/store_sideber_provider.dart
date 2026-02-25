// store_monthly_sales_state.dart

import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/store/model/store_monthly_sales_model.dart';
// store_monthly_sales_notifier.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/logging/logger.dart';

import 'package:plandar/store/repository/store_repository.dart';

import '../../common/const/data.dart';

final storeMonthlySalesProvider =
    StateNotifierProvider<StoreMonthlySalesNotifier, StoreMonthlySalesState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // storage가 정의되어 있다고 가정
  final repository = StoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return StoreMonthlySalesNotifier(repository: repository);
});

enum Status { Idle, Loading, Success, Error }

class StoreMonthlySalesState {
  final Status status;
  final StoreMonthlySalesModel? data;
  final String? error;

  StoreMonthlySalesState({
    required this.status,
    this.data,
    this.error,
  });

  StoreMonthlySalesState copyWith({
    Status? status,
    StoreMonthlySalesModel? data,
    String? error,
  }) {
    return StoreMonthlySalesState(
      status: status ?? this.status,
      data: data ?? this.data,
      error: error ?? this.error,
    );
  }
}

class StoreMonthlySalesNotifier extends StateNotifier<StoreMonthlySalesState> {
  final StoreRepository repository;

  StoreMonthlySalesNotifier({required this.repository})
      : super(StoreMonthlySalesState(status: Status.Idle)) {
    fetchStoreMonthlySales();
  }

  Future<void> fetchStoreMonthlySales() async {
    state = state.copyWith(status: Status.Loading);
    try {
      final response = await repository.getStoreMonthlySales(date: '2021-09');

      if (response.message == "success" && response.data != null) {
        loggerNoStack.i('response.data: ${response.data}');
        state = state.copyWith(
          status: Status.Success,
          data: response.data,
        );
      } else {
        state = state.copyWith(
          status: Status.Error,
          error: response.message ?? '알 수 없는 오류가 발생했습니다.',
        );
      }
    } catch (e) {
      state = state.copyWith(
        status: Status.Error,
        error: e.toString(),
      );
    }
  }
}
