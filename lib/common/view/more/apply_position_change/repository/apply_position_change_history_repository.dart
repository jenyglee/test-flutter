import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_history_model.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_position_change_history_repository.g.dart';

@RestApi()
abstract class ApplyPositionChangeHistoryRepository {
  factory ApplyPositionChangeHistoryRepository(Dio dio, {String baseUrl}) =
      _ApplyPositionChangeHistoryRepository;

  /*
   * 휴이엠 직책 승급 요청 히스토리
   **/
  @GET("/api/v1/position-promotion/{positionPromotionId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ApplyPositionChangeHistoryModel>> getPositionPromotionHistory({
    @Path("positionPromotionId") required String positionPromotionId,
  });

  // 승급 요청 취소 (승인 대기중일때만 가능)
  @PATCH("/api/v1/position-promotion/{positionPromotionId}")
  Future<ApiResponse> patchPositionPromotion({
    @Path("positionPromotionId") required String positionPromotionId,
  });
}
