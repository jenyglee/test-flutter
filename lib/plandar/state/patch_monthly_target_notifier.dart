import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/plandar/model/patch_monthly_target.dart';

class PatchMonthlyTargetSalesV2Notifier extends StateNotifier<AsyncValue<ApiResponse>> {
  final PlandarRepository _repository;
  final PatchMonthlyTargetParams _params;

  PatchMonthlyTargetSalesV2Notifier(
    this._repository,
    this._params,
  ) : super(const AsyncValue.loading()) {
    _patchMonthlyTargetSales();
  }

  Future<ApiResponse?> patch() async {
    await _patchMonthlyTargetSales();
    return state.valueOrNull;
  }

  Future<void> _patchMonthlyTargetSales() async {
    try {
      state = const AsyncValue.loading();
      final response = await _repository.patchMonthlyTargetSalesV2(
        targetSalesLevel: _params.targetSalesLevel,
        date: _params.date,
      );
      state = AsyncValue.data(response);
      loggerNoStack.i('월간 목표 매출 설정 성공');
    } on DioException catch (e, stack) {
      loggerNoStack.e('월간 목표 매출 설정 실패: \${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('월간 목표 매출 설정 중 예기치 못한 오류: \$e');
      state = AsyncValue.error(e, stack);
    }
  }
}
