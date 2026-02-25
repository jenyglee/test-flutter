import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/stores/model/my_store_name_model.dart';
import 'package:plandar/stores/model/stores_certifications_model.dart';
import 'package:plandar/stores/model/stores_model.dart';
import 'package:plandar/stores/model/stores_my_model.dart';
import 'package:plandar/stores/model/stores_search_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'stores_repository.g.dart';

final storeRepositoryProvider = Provider<StoresRepository>((ref) {
  final dio = ref.watch(dioProvider);
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return repository;
});

@RestApi()
abstract class StoresRepository {
  factory StoresRepository(Dio dio, {String baseUrl}) = _StoresRepository;
  /*
   * 로그인 회원 매장 조회
   **/
  @GET("/api/v1/stores")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<StoresModel>>> getStores();

  /*
   * 매장 검색 조회
   **/
  @GET("/api/v1/stores/search")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<StoresSearchModel>>> searchStores({
    @Query("name") required String name, // 검색어
  });

  /*
   * 매장 검색 조회2
   **/
  @GET("/api/v1/stores/search2")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<StoresSearchModel>>> searchStores2({
    @Query("name") required String name, // 검색어
  });

  /*
   * 로그인한 회원 매장 조회
   **/
  @GET("/api/v1/stores/my")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoresMyModel>> getMyStores();

  /*
   * 매장 추가 승인/거절 조회
   **/
  @GET("/api/v1/stores/certifications")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<StoresCertificationsModel>>> getCertificationsStores();

  /*
   * 매장 추가
   **/
  @POST("/api/v1/stores/add")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<String>> addStore({
    @Field("storeId") required int storeId,
  });

  /*
   * 매장 추가 승인 요청 취소
   **/
  @POST("/api/v1/stores/certifications/cancel")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<String>> cancelCertificationsStore({
    @Field("memberStoreId") required int memberStoreId,
  });

  /*
   * 매장 추가 승인 거절 매장 삭제
   **/
  @POST("/api/v1/stores/certifications/delete")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<String>> deleteCertificationsStore({
    @Field("memberStoreId") required int memberStoreId,
  });

  /*
   * 내 매장 이름 조회
   **/
  @GET("/api/v1/stores/my-store-name")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MyStoreNameModel>> getMyStoreName();
}
