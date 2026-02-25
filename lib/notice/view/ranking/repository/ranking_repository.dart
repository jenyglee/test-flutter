import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/notice/view/ranking/model/ranking_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_popup_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_status_model.dart';
import 'package:retrofit/retrofit.dart';
part 'ranking_repository.g.dart';

@RestApi()
abstract class RankingRepository {
  factory RankingRepository(Dio dio, {String baseUrl}) = _RankingRepository;

  /*
   * 랭킹 데이터 상태 채크
   **/
  @GET("/api/v1/ranking/status")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<RankingStatusModel>> getRankingStatus({
    @Query("type") required String type, // 조회 대상 (전체: all, 카테고리별: category)
    @Query("yearMonth") required String yearMonth, // 페이지 넘버 (0부터)
  });

  /*
   * 랭킹 리스트 조회
   **/
  // ApiResponsePaging 책킹..
  @GET("/api/v1/ranking")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<RankingModel>> getRankingList({
    @Query("type") required String type, // 조회 대상 (전체: all, 카테고리별: category)
    @Query("yearMonth") required String yearMonth, // 페이지 넘버 (0부터)
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 본인 랭킹 조회
   **/
  @GET("/api/v1/ranking/my")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<RankingModel>> getMyRanking({
    @Query("type") required String type, // 조회 대상
    @Query("yearMonth") required String yearMonth, // 페이지 넘버 (0부터)
  });

  /*
   * 마감 랭킹 팝업 조회
   **/
  @GET("/api/v1/ranking/deadline-popup")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<RankingPopupModel>> getDeadlinePopup({
    @Query("type") required String type, // 조회 대상 (전체: all, 카테고리별: category)
  });
}
