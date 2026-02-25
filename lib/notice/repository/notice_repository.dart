import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/notice/model/notice_detail_model.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'notice_repository.g.dart';

@RestApi()
abstract class NoticeRepository {
  factory NoticeRepository(Dio dio, {String baseUrl}) = _NoticeRepository;

  /*
   * 게시글 전체 조회
   **/
  @GET("/api/v1/notices")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeListModel>> paginatePost({
    @Query("categoryId") String? categoryId, // 카테고리 아이디
    @Query("type") required String type, // 게시글 타입 (게시글: POST, 매뉴얼: MANUAL)
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 게시글 상세 조회
   **/
  @GET("/api/v1/notices/{noticeId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeDetailModel>> getNoticeDetail({
    @Path("noticeId") required String noticeId, // 게시글 아이디
  });

  /*
   * 게시글 검색
   **/
  @GET("/api/v1/notices/search")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeListModel>> searchNotice({
    @Query("target") String? target, // 검색어
    @Query("page") required String page, // 페이지 넘버 (0부터)
  });

  /*
   * 게시글 검색
   **/
  @GET("/api/v2/notices/search")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NoticeListModel>> searchNotice2({
    @Query("target") String? target, // 검색어
    @Query("page") required String page, // 페이지 넘버 (0부터)
  });
}
