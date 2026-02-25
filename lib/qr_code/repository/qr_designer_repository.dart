import 'package:dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:retrofit/retrofit.dart';

part 'qr_designer_repository.g.dart';

@RestApi()
abstract class QrDesignerRepository {
  factory QrDesignerRepository(Dio dio, {String baseUrl}) = _QrDesignerRepository;

  /*
   * QR코드 디자이너 정보
   **/
  @GET("/api/v1/designer")
  Future<ApiResponse<QrDesigner>> fetchDesignerInfo({
    @Query("encryptDesignerId") required String encryptDesignerId,
    @Query("memberRole") required String memberRole,
  });

  /*
   * 매장에 디자이너 등록
   **/
  @POST("/api/v2/designer")
  Future<ApiResponse> registerDesignerToStore({
    @Query("encryptDesignerId") required String encryptDesignerId,
  });
}
