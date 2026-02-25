import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/common/view/more/archive/model/archive_categories_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_detail_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_filelist_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:retrofit/retrofit.dart';

part 'archive_repository.g.dart';

@RestApi()
abstract class ArchiveRepository {
  factory ArchiveRepository(Dio dio, {String baseUrl}) = _ArchiveRepository;

  /*
   * 자료실 카테고리 조회
   **/
  @GET("/api/v1/archive-categories")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<ArchiveCategoriesModel>>> getArchiveCategories();

  /*
   * 자료실 목록 조회
   **/
  @GET("/api/v1/archives")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<ArchiveModel>> getArchiveList({
    @Query("categoryId") required int categoryId, // 조회 대상 (전체: all, 카테고리별: category)
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 자료실 검색 조회
   **/
  @GET("/api/v1/archives/search")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<ArchiveModel>> getSearchArchiveFile({
    @Query("target") required String target, // 조회 대상 (전체: all, 카테고리별: category)
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 자료실 상세 조회
   **/
  @GET("/api/v1/archive/{archiveId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ArchiveDetailModel>> getArchiveDetail({
    @Path("archiveId") required int archiveId, // 조회 대상 (전체: all, 카테고리별: category)
  });

  /*
   * 자료실 파일 다운로드
   **/
  @GET("/api/v1/archive/{archiveId}/file-download")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> getArchiveFileDownload({
    @Path("archiveId") required int archiveId,
  });

  /*
   * 자료실 파일 목록 조회
   **/
  @GET("/api/v1/archive-file/{archiveId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<ArchiveFileListModel>>> getArchiveFileList({
    @Path("archiveId") required int archiveId,
  });
}
