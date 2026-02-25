import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/common/view/more/request_tutor_visit/model/request_tutor_detail_model.dart';
import 'package:plandar/common/view/more/request_tutor_visit/model/request_tutor_model.dart';
import 'package:retrofit/retrofit.dart';

part 'request_tutor_repository.g.dart';

@RestApi()
abstract class RequestTutorRepository {
  factory RequestTutorRepository(Dio dio, {String baseUrl}) = _RequestTutorRepository;

  /*
   * 방문강사 요청 카테고리  조회
   **/
  @GET("/api/v1/visit-instructor-ask-category")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<TopTabBarModel>>> getRequestTutorCategories();

  /*
   * 방문강사 요청 목록 조회
   **/
  @GET("/api/v1/visit-instructors")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<RequestTutorModel>> getRequestTutorList({
    @Query("categoryId") int? categoryId,
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 방문강사 요청 상세 조회
   **/
  @GET("/api/v1/visit-instructor/{visitInstructorAskId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<RequestTutorDetailModel>> getDetailRequestTutor({
    @Path("visitInstructorAskId") required int visitInstructorAskId,
  });
}
