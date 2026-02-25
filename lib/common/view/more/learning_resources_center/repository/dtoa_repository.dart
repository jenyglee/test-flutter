import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/notice/model/notice_detail_model.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'dtoa_repository.g.dart';

@RestApi()
abstract class DtoARepository {
  factory DtoARepository(Dio dio, {String baseUrl}) = _DtoARepository;

  /*
   * D to A 교육자료 리스트 조회
   **/
  @GET("/api/v1/education-archive")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeListModel>> paginateDtoA({
    @Query("categoryId") String? categoryId, // 카테고리 아이디
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * D to A 교육자료 상세 조회
   **/
  @GET("/api/v1/education-archive/{id}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeDetailModel>> getDtoADetail({
    @Path("id") required String id, // 교육자료 아이디
  });
}