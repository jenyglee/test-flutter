import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_designer_history_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_top_designer_repository.g.dart';

@RestApi()
abstract class ApplyTopDesignerRepository {
  factory ApplyTopDesignerRepository(Dio dio, {String baseUrl}) = _ApplyTopDesignerRepository;

  // (LO) 탑디자이너 승급 요청 V2
  @POST("/api/v2/top-designer-promotion")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestPositionPromotion({
    @Body() required ApplyTopDesingerRequest body,
  });

  // 디자이너 목록 조회
  @GET("/api/v1/position-promotion/designers")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PromotionTargetDesignerModel>> getDesignerList();

  // 연동된 내 매장 정보 조회
  @GET("/api/v1/my-link-store-info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreNameModel>> getMyStoreName();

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
