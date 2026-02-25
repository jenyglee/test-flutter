import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/plandar/model/monthly_level_plan_v2.dart';
import 'package:plandar/plandar/model/patch_monthly_target.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_response.dart';

typedef RecommendMonthlyTargetState = AsyncValue<ApiResponse<MonthlyLevelPlanV2>>;

class RecommendMonthlyTargetNotifier extends StateNotifier<RecommendMonthlyTargetState> {
  final PlandarRepository _repository;
  final PatchMonthlyTargetParams _params;

  RecommendMonthlyTargetNotifier(this._repository, this._params)
      : super(const AsyncValue.loading()) {
    _fetchRecommendMonthlyTargetSales();
  }

  Future<void> _fetchRecommendMonthlyTargetSales() async {
    try {
      state = const AsyncValue.loading();
      final resp = await _repository.getRecommendMonthlyTargetSales(
        targetSalesLevel: _params.targetSalesLevel,
        date: _params.date,
      );
      state = AsyncValue.data(resp);
      loggerNoStack.i('추천 월간 목표 매출 불러오기 성공');
    } on DioException catch (e, st) {
      loggerNoStack.e('추천 매출 실패: \${e.message}');
      state = AsyncValue.error(e, st);
    } catch (e, st) {
      loggerNoStack.e('예기치 못한 오류: \$e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> retry() => _fetchRecommendMonthlyTargetSales();
}
