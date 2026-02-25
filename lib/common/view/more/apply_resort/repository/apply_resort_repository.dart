import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_resort/model/apply_resort_model.dart';
import 'package:retrofit/retrofit.dart';

part 'apply_resort_repository.g.dart';

@RestApi()
abstract class ApplyResortRepository {
  factory ApplyResortRepository(Dio dio, {String baseUrl}) = _ApplyResortRepository;

  /*
   * 리조트 이용 혜택 신청
   **/
  @POST("/api/v1/resort-benefit")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestResortBenefit({
    @Body() required ApplyResortModel body,
  });
}
