import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/plandar/model/incentive_request.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';

class PostIncentiveNotifier extends StateNotifier<AsyncValue<ApiResponse>> {
  final PlandarRepository _repository;
  final IncentiveRequest _params;

  PostIncentiveNotifier(
    this._repository,
    this._params,
  ) : super(const AsyncValue.loading());

  Future<ApiResponse?> post() async {
    await _postIncentive();
    return state.valueOrNull;
  }

  Future<void> _postIncentive() async {
    try {
      state = const AsyncValue.loading();
      final response = await _repository.postPlandarIncentive(rate: _params);
      state = AsyncValue.data(response);
      loggerNoStack.i('인센티브 설정 성공');
    } on DioException catch (e, stack) {
      loggerNoStack.e('인센티브 설정 실패: ${e.message}');
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('인센티브 설정 중 예기치 못한 오류: $e');
      state = AsyncValue.error(e, stack);
    }
  }
}
