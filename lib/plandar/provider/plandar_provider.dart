import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/incentive_request.dart';
import 'package:plandar/plandar/model/monthly_sales_info_v2.dart';
import 'package:plandar/plandar/model/patch_monthly_target.dart';
import 'package:plandar/plandar/model/monthly_level_plan_v2.dart';
import 'package:plandar/plandar/model/plandar_monthly_sales.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/plandar/state/patch_monthly_target_notifier.dart';
import 'package:plandar/plandar/state/post_incentive_notifier.dart';
import 'package:plandar/plandar/state/recommend_monthly_target_notifier.dart';
import 'package:plandar/sales/view/staff_detail_screen.dart';

import '../../common/const/data.dart';
import '../../sales/provider/target_saved_provider.dart';

// Repository provider
final plandarRepositoryProvider = Provider<PlandarRepository>((ref) {
  final dio = ref.read(dioProvider);
  return PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

// Patch StateNotifierProvider
final patchMonthlyTargetSalesV2Provider = StateNotifierProvider.family<
    PatchMonthlyTargetSalesV2Notifier,
    AsyncValue<ApiResponse>,
    PatchMonthlyTargetParams>((ref, params) {
  final repo = ref.read(plandarRepositoryProvider);
  return PatchMonthlyTargetSalesV2Notifier(repo, params);
});

// Recommend FutureProvider.family
/// level/date 를 넘겨주면 RecommendMonthlyTargetNotifier 를 생성
final recommendMonthlyTargetProvider = StateNotifierProvider.family<RecommendMonthlyTargetNotifier,
    AsyncValue<ApiResponse<MonthlyLevelPlanV2>>, PatchMonthlyTargetParams>((ref, params) {
  final repo = ref.read(plandarRepositoryProvider);
  return RecommendMonthlyTargetNotifier(repo, params);
});

/// PostIncentiveStateNotifierProvider
final postIncentiveNotifierProvider =
    StateNotifierProvider.family<PostIncentiveNotifier, AsyncValue<ApiResponse>, IncentiveRequest>(
        (ref, params) {
  final repo = ref.read(plandarRepositoryProvider);
  return PostIncentiveNotifier(repo, params);
});

final salesInfoProvider = FutureProvider.family<PlandarMonthlySales?, String>((ref, staffId) async {
  final currentFocusedDay = ref.watch(focusedDayProvider);
  return await getDetailSalesInfo(currentFocusedDay, staffId);
});

final salesInfoProvider2 = FutureProvider.family<MonthlySalesInfoV2?, String>((ref, staffId) async {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  final response = await repository.getMonthlySalesV2(
    designerId: staffId,
    date: DateFormat('yyyy-MM').format(ref.watch(focusedDayProvider)),
  );

  // 변경! fromJson으로 모델 변환
  if (response.data != null) {
    return MonthlySalesInfoV2.fromJson(response.data);
  } else {
    return null;
  }
});
