import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/splash/model/apply_history_count_model.dart';
import 'package:plandar/splash/model/brand_list_model.dart';
import 'package:plandar/splash/model/brand_type_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';
part 'more_repository.g.dart';

@RestApi()
abstract class MoreRepository {
  factory MoreRepository(Dio dio, {String baseUrl}) = _MoreRepository;

  /*
   * 브랜드 타입 채크 API for 신청하기(직책 승급(휴이엠) / 탑디자이너(로이드밤) 승급)
   **/
  @GET("/api/v1/my-brand")
  Future<ApiResponse<BrandTypeModel>> getMyBrand();

  /*
   * 신청내역 카운팅
   **/
  @GET("/api/v1/application-histories/count")
  Future<ApiResponse<ApplyHistoryCountModel>> getApplyHistoryCount();

  /*
   * 브랜드 정보 목록 조회
   **/
  // @GET("/api/v2/brands/info")
  // Future<ApiResponse<List<BrandListModel>>> getBrandList();

  @GET("/api/v3/brands/info")
  Future<ApiResponse<List<BrandListModel>>> getBrandList();
}
