import 'package:dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/member/model/mail_certification_model.dart';
import 'package:retrofit/retrofit.dart';

part 'mail_repository.g.dart';

@RestApi()
abstract class MailRepository {
  factory MailRepository(Dio dio, {String baseUrl}) = _MailRepository;

  /*
   * 이메일 인증 보내기 (비밀번호 찾기)
   **/
  @POST("/api/v1/mail/certification")
  Future<ApiResponse> sendMailCertification({
    @Field("toEmail") required String toEmail,
  });

  /*
   * 이메일 인증번호 확인
   **/
  @POST("/api/v1/mail/certification/confirm")
  Future<ApiResponse> confirmMailCertification(@Body() MailCertificationRequest request);

  /*
   * 회원가입 시 이메일 인증 보내기
   **/
  @POST("/api/v1/mail/certification/signup")
  Future<ApiResponse> sendMailCertSignup({
    @Field("toEmail") required String toEmail,
  });

  /*
   * 회원가입 시 이메일 인증번호 확인
   **/
  @POST("/api/v1/mail/certification/confirm/signup")
  Future<ApiResponse> confirmMailCertSignup(@Body() MailCertificationRequest request);
}
