import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'dtoa_category_repository.g.dart';

@RestApi()
abstract class DtoACategoryRepository {
  factory DtoACategoryRepository(Dio dio, {String baseUrl}) = _DtoACategoryRepository;

  /*
   * D to A 교육자료실 카테고리 조회
   **/
  @GET("/api/v1/education-archive-category")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<TopTabBarModel>>> getDtoACategory();
}