import 'package:dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/member/view/my_info/model/zimusa_id_list.dart';
import 'package:plandar/member/view/my_info/model/zimusa_login.dart';
import 'package:plandar/member/view/my_info/model/zimusa_pw_confirm.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:retrofit/retrofit.dart';

part 'zimusa_repository.g.dart';

@RestApi()
abstract class ZimusaRepository {
  factory ZimusaRepository(Dio dio, {String baseUrl}) = _ZimusaRepository;

  /*
   *  로그인
   **/
  @POST("/api/v1/zimusa/login")
  Future<ApiResponse> login({
    @Body() required ZimusaLoginRequest body,
  });

  /*
   * 지무사 계정 비밀번호 확인
   **/
  @POST("/api/v1/zimusa/{zimusaId}/password-confirm")
  Future<ApiResponse> confirmPassword({
    @Path("zimusaId") required String zimusaId,
    @Body() required ZimusaPWRequest body,
  });

  /*
   * 지무사 계정 비밀번호 변경
   **/
  @PATCH("/api/v1/zimusa/{zimusaId}/password")
  Future<ApiResponse> updatePassword({
    @Path("zimusaId") required String zimusaId,
    @Body() required ZimusaPWRequest body,
  });

  /*
   * 지무사 임시 비밀번호 발급
   **/
  @GET("/api/v1/zimusa/{zimusaId}/temporary-password")
  Future<ApiResponse> getTemporaryPassword({
    @Path("zimusaId") required String zimusaId,
  });

  /*
   * 지무사 아이디 목록 조회
   **/
  @GET("/api/v1/zimusa/id-list")
  Future<ApiResponse<List<ZimusaIdListModel>>> getIdList();
}
