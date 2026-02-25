import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_designer_history_model.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_top_designer_history_repository.g.dart';

@RestApi()
abstract class ApplyTopDesignerHistoryRepository {
  factory ApplyTopDesignerHistoryRepository(Dio dio, {String baseUrl}) =
      _ApplyTopDesignerHistoryRepository;

  /*
   * 신청 내역 히스토리 조회 (LO) 신청하기 이후
   **/

  // 승급 요청 상세 조회
  @GET("/api/v1/top-designer-promotion/{topDesignerPromotionId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ApplyTopDesignerHistoryModel>> getPositionPromotion({
    @Path("topDesignerPromotionId") required String topDesignerPromotionId,
  });

  // 승급 요청 취소 (승인 대기중일때만 가능)
  @PATCH("/api/v1/top-designer-promotion/{topDesignerPromotionId}")
  Future<ApiResponse> patchPositionPromotion({
    @Path("topDesignerPromotionId") required String topDesignerPromotionId,
  });
}
