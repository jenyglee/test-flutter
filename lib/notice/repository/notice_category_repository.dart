import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/notice/model/notice_category_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'notice_category_repository.g.dart';

@RestApi()
abstract class NoticeCategoryRepository {
  factory NoticeCategoryRepository(Dio dio, {String baseUrl}) = _NoticeCategoryRepository;

  /*
   * 카테고리 전체 조회
   **/
  @GET("/api/v1/notice-category")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<TopTabBarModel>>> getNoticeCategory({
    @Query("type") required String type, // 카테고리 타입 (게시글: POST, 매뉴얼: MANUAL)
  });
}
