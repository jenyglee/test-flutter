import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/store_visit/model/store_visit_history_model.dart';
import 'package:retrofit/retrofit.dart';

part 'store_visit_history_repository.g.dart';

@RestApi()
abstract class StoreVisitHistoryRepository {
  factory StoreVisitHistoryRepository(Dio dio, {String baseUrl}) = _StoreVisitHistoryRepository;

  /*
   * 매장 방문 요청 히스토리
   **/
  @GET("/api/v1/store-visit/{storeVisitId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreVisitHistoryModel>> getStoreVisitHistory({
    @Path("storeVisitId") required String storeVisitId,
  });

  /*
   * 매장 방문 요청 취소
   **/
  @PATCH("/api/v1/store-visit/{storeVisitId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> patchStoreVisit({
    @Path() required String storeVisitId,
  });
}
