import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/common/view/more/apply_history/model/apply_history_model.dart';
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_history_repository.g.dart';

final applyHistoryRepositoryProvider = Provider<ApplyHistoryRepository>((ref) {
  final dio = ref.read(dioProvider);
  return ApplyHistoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

@RestApi()
abstract class ApplyHistoryRepository {
  factory ApplyHistoryRepository(Dio dio, {String baseUrl}) = _ApplyHistoryRepository;

  /*
   * 신청 내역 목록 조회
   **/
  @GET("/api/v1/application-histories")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<ApplyHistoryModel>> getApplyHistories({
    @Query("applicationType") required String applicationType, // 조회 대상 (전체: all, 카테고리별: category)
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });
}
