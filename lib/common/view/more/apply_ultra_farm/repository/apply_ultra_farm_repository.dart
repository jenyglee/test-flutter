import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_request.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_ultra_farm_repository.g.dart';

@RestApi()
abstract class ApplyUltraFarmRepository {
  factory ApplyUltraFarmRepository(Dio dio, {String baseUrl}) = _ApplyUltraFarmRepository;

  /*
   * 울트라팜 정산 신청시 나의 기본정보 (지점명 / 신청대상 / 연락처),
   * API 자체는 중복되기 때문에 추후에 리팩토링시 어떻게 분리 정리할지 고려 필요 공통 Repository를 모듈별로 쪼개서 만드는게 유지보수에 용이하다 판단됨
   **/
  @GET("/api/v1/my-link-store-info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreNameModel>> getUserInfo();

  /*
   * 울트라팜 정산내역 여부 책킹
   **/
  @GET("/api/v1/ultra-farm-adjustment")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ApplyUltraFarmHistory>> getHistoryMyUltraFarm();

  /*
   * 울트라팜 정산 신청
   **/
  @POST("/api/v1/ultra-farm-adjustment")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestUltraFarmAdjustment({
    @Body() required ApplyUltraFarmRequest body,
  });

  /*
   * 울트라팜 id 존재 여부 확인
   **/
  @GET("/api/v1/checked-ultra-farm-id")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> getCheckUltraFarmId({
    @Query("ultraFarmId") required String ultraFarmId,
  });
}
