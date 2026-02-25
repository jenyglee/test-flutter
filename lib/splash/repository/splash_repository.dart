import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/splash/model/app_version_info_model.dart';
import 'package:plandar/splash/model/splash_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:retrofit/retrofit.dart';

part 'splash_repository.g.dart';

final SplashRepositoryProvider = Provider<SplashRepository>((ref) {
  final dio = ref.watch(dioProvider);
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = SplashRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return repository;
});

@RestApi()
abstract class SplashRepository {
  factory SplashRepository(Dio dio, {String baseUrl}) = _SplashRepository;

  /*
   * 디바이스 인포 전달
   **/
  @POST("/api/v1/splash/devices")
  Future<ApiResponse<SplashModelItem>> postDeviceInfo({
    @Field("fcmToken") required String? fcmToken,
    @Field("deviceNumber") required String deviceNumber,
    @Field("appVersion") required String appVersion,
    @Field("deviceType") required String deviceType,
  });

  /*
   * 최신 앱 버전정보
   **/
  @GET("/api/v1/splash/app-version")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<AppVersionInfoModel>> appVersion({
    @Query("deviceType") required String? deviceType,
  });
}
