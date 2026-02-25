// lib/store_visit/provider/store_visit_provider.dart

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_repository.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/splash/model/apply_history_count_model.dart';
import 'package:plandar/splash/model/brand_list_model.dart';
import 'package:plandar/splash/repository/more_repository.dart';

// Provider for the SubmitCommentNotifier
final moreProvider = StateNotifierProvider<MoreNotifer, AsyncValue<void>>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = MoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return MoreNotifer(repository); // ref 추가
});

final brandListProvider = FutureProvider.autoDispose<List<BrandListModel>>((ref) async {
  // moreProvider의 Notifier를 통해 API 호출
  return await ref.read(moreProvider.notifier).getBrandList();
});

class MoreNotifer extends StateNotifier<AsyncValue<void>> {
  final MoreRepository repository;

  MoreNotifer(this.repository) : super(const AsyncValue.data(null));

  // 내 매장 정보 조회
  Future<String?> getMyBrandType() async {
    // 이미 상태가 AsyncValue.loading 이거나 AsyncValue.data 상태일 경우 다시 호출하지 않도록 방지
    if (state is AsyncValue<String?> && state.isLoading) {
      loggerNoStack.f("내 매장 정보 조회 중 - 이미 로딩 중입니다.");
      return null; // 또는 적절한 처리를 할 수 있습니다.
    }

    loggerNoStack.f("내 매장 정보 조회 시작");

    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.getMyBrand();

      if (response.code == "S200" && response.data != null) {
        // Assuming response.data contains the store name as a string
        String? brandType = response.data?.brandType; // Extract store name from response

        loggerNoStack.f("내 매장 유형 정보 조회 완료: $brandType");

        state = AsyncValue.data(brandType); // Return the store name
        return brandType; // Return store name string
      } else {
        throw Exception('Failed to fetch brandType name');
      }
    } on DioException catch (e) {
      loggerNoStack.e("내 매장 정보 조회 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  // 내 신청 내역 히스토리 조회
  Future<String?> getApplyHistoryCount() async {
    // 이미 상태가 AsyncValue.loading 이거나 AsyncValue.data 상태일 경우 다시 호출하지 않도록 방지
    if (state is AsyncValue<String?> && state.isLoading) {
      loggerNoStack.f("카운팅 - 이미 로딩 중입니다.");
      return null; // 또는 적절한 처리를 할 수 있습니다.
    }

    loggerNoStack.f("히스토리 정보 조회 시작");

    state = const AsyncValue.loading(); // 상태를 로딩으로 설정

    try {
      // API 호출: 카운팅 히스토리 조회
      final response = await repository.getApplyHistoryCount();

      if (response.code == "S200" && response.data != null) {
        // Assuming response.data contains the store name as a string
        String? waitingCount = response.data?.waitingCount.toString();
        // String? waitingCount = "0";

        loggerNoStack.f("내 매장 유형 정보 조회 완료: $waitingCount");

        state = AsyncValue.data(waitingCount); // Return the store name
        return waitingCount; // Return store name string
      } else {
        throw Exception('Failed to fetch brandType name');
      }
    } on DioException catch (e) {
      loggerNoStack.e("내 매장 정보 조회 실패: $e");
      state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }

  Future<List<BrandListModel>> getBrandList() async {
    try {
      final response = await repository.getBrandList();

      if (response.code == "S200" && response.data != null) {
        return response.data!;
      } else {
        throw Exception('Failed to fetch brand list');
      }
    } on DioException catch (e) {
      loggerNoStack.e("브랜드 정보 조회 실패: $e");
      rethrow;
    }
  }
}
