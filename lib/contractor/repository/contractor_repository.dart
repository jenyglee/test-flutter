import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/contractor/model/contractor_category_model.dart';
import 'package:plandar/contractor/model/contractor_model.dart';
import 'package:plandar/contractor/model/welfare_detail_model.dart';
import 'package:retrofit/retrofit.dart';
part 'contractor_repository.g.dart';

@RestApi()
abstract class ContractorRepository {
  factory ContractorRepository(Dio dio, {String baseUrl}) = _ContractorRepository;

  // /*
  //  * 협력사 목록 조회
  //  **/
  // @GET("/api/v1/contractor-category/{contractorCategoryId}/contractors")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse<ContractorModel>> getContractorList({
  //   @Path("contractorCategoryId") required int contractorCategoryId,
  //   @Query("page") required int page, // 페이지 넘버 (0부터)
  // });
  //
  // /*
  //  * 협력사 정보 상세 조회
  //  **/
  // @GET("/api/v1/contractor/{contractorId}")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse> getContractorDetail({
  //   @Path("contractorId") required int contractorId,
  // });
  //
  // /*
  //  * 협력업체 카테고리 조회
  //  **/
  // @GET("/api/v1/contractor-categories")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse<List<ContractorCategoryModel>>> getContractorCategories();

  ////////////////////////////

  /*
   * 살롱 필수품목 & 다양한 업체 & 교육업체 통합
   **/
  @GET("/api/v1/salon-category/{categoryId}/salons")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ContractorModel>> getContractorList({
    @Path("categoryId") required int categoryId,
    @Query("page") required int page, // 페이지 넘버 (0부터)
    @Query("type")
    required String
        type, // type - 조회 타입(ESSENTIAL:살롱 필수 품목, DIVERSE_BUSINESSL:다양한 업체, TRAINING_BUSINESS:교육 업체)
  });

  /*
   * 살롱 필수품목 & 다양한 업체 & 교육업체 정보 상세 조회
   **/
  @GET("/api/v1/salon/{salonId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> getContractorDetail({
    @Path("salonId") required int salonId,
  });

  /*
   * 살롱 필수품목 & 다양한 업체 & 교육업체 정보 상세 조회
   **/
  @GET("/api/v1/salon/{salonId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<WelfareDetailModel>> getWelfareDetail({
    @Path("salonId") required int salonId,
  });

  /*
   *  살롱 필수품목 & 다양한 업체 & 교육업체 카테고리 조회
   **/
  @GET("/api/v1/salon-category")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<ContractorCategoryModel>>> getContractorCategories({
    @Query("type")
    required String
        type, // type - 조회 타입(ESSENTIAL:살롱 필수 품목, DIVERSE_BUSINESSL:다양한 업체, TRAINING_BUSINESS:교육 업체)
  });
}
