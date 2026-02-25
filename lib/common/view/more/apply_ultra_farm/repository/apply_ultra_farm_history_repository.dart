import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history_detail.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_request.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_ultra_farm_history_repository.g.dart';

@RestApi()
abstract class ApplyUltraFarmHistoryRepository {
  factory ApplyUltraFarmHistoryRepository(Dio dio, {String baseUrl}) =
      _ApplyUltraFarmHistoryRepository;

  // 울트라팜 내역 상세 조회
  @GET("/api/v1/ultra-farm-adjustment/{ultraFarmAdjustmentId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ApplyUltraFarmHistoryDetail>> getUltraFarmAdjustment({
    @Path("ultraFarmAdjustmentId") required String ultraFarmAdjustmentId,
  });

  // 승급 요청 취소 (승인 대기중일때만 가능)
  @PATCH("/api/v1/ultra-farm-adjustment/{ultraFarmAdjustmentId}")
  Future<ApiResponse> patchUltraFarmAdjustment({
    @Path("ultraFarmAdjustmentId") required String ultraFarmAdjustmentId,
  });
}
