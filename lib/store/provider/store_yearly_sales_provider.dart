// owner_list_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/store/model/owner_list_model.dart';
import 'package:plandar/store/model/store_yearly_sales_model.dart';
import 'package:plandar/store/repository/store_repository.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/logging/logger.dart';

// 연도를 인자로 받는 FutureProvider.family으로 변경
final yearlySalesProvider = FutureProvider.family<StoreYearlySalesModel?, int>((ref, year) async {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  try {
    final resp = await repository.getStoreYearlySales(year: year.toString());
    loggerNoStack.w("test: $resp");
    loggerNoStack.w(resp.data);
    return resp.data; // 데이터 파싱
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
