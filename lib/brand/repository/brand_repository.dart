import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/brand/model/brand_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'brand_repository.g.dart';

@RestApi()
abstract class BrandRepository {
  factory BrandRepository(Dio dio, {String baseUrl}) = _BrandRepository;

  /*
   * 브랜드 정보 조회
   **/
  @GET("/api/v1/brands/info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<BrandModel>> getBrandInfo({
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 브랜드 정보 상세 조회
   **/
  @GET("/api/v1/brands/info/{brandInfoId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<BrandInfoDetailResponse>> getBrandInfoDetail({
    @Path("brandInfoId") required String brandInfoId,
  });
}
