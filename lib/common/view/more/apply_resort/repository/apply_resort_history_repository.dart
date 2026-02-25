import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_resort/model/apply_resort_history_model.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_resort_history_repository.g.dart';

@RestApi()
abstract class ApplyResortHistoryRepository {
  factory ApplyResortHistoryRepository(Dio dio, {String baseUrl}) = _ApplyResortHistoryRepository;

  // 리조트 이용 요청 상세 조회
  @GET("/api/v1/resort-benefit/{resortBenefitId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ApplyResortHistoryModel>> getResortBenefit({
    @Path("resortBenefitId") required String resortBenefitId,
  });

  // 리조트 이용 신청 취소 (승인 대기중일때만 가능)
  @PATCH("/api/v1/resort-benefit/{resortBenefitId}")
  Future<ApiResponse> patchResortBenefit({
    @Path("resortBenefitId") required String resortBenefitId,
  });
}
