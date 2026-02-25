import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/view/more/store_visit/model/store_visit_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'store_visit_repository.g.dart';

@RestApi()
abstract class StoreVisitRepository {
  factory StoreVisitRepository(Dio dio, {String baseUrl}) = _StoreVisitRepository;

  /*
   * 매장 방문 요청
   **/
  @POST("/api/v1/store-visit")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestStoreVisit({
    @Body() required StoreVisitModel body,
  });
}
