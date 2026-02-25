import 'package:dio/dio.dart';
import 'package:plandar/phone_certification/model/phone_certification_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'phone_certification_repository.g.dart';

@RestApi()
abstract class PhoneCertificationRepository {
  factory PhoneCertificationRepository(Dio dio, {String baseUrl}) = _PhoneCertificationRepository;

  /*
   * 휴대폰 회원가입 인증 보내기
   **/
  @POST("/api/v1/sms/sign/certification")
  Future<ApiResponse<PhoneCertificationModel>> signSendPhoneVerification({
    @Field("phoneNumber") required String phoneNumber,
  });

  /*
   * 전화번호 수정하기 인증 보내기
   **/
  @POST("/api/v1/sms/certification/phone")
  Future<ApiResponse<PhoneCertificationModel>> sendModifyPhoneVerification({
    @Field("phoneNumber") required String phoneNumber,
  });

  /*
   * 휴대폰 인증 보내기
   **/
  @POST("/api/v1/sms/certification")
  Future<ApiResponse<PhoneCertificationModel>> sendPhoneVerification({
    @Field("phoneNumber") required String phoneNumber,
  });

  /*
   * 휴대폰 인증 확인
   **/
  @POST("/api/v1/sms/certification/confirm")
  Future<ApiResponse> checkPhoneVerification({
    @Field("phoneNumber") required String phoneNumber,
    @Field("certificationNumber") required int certificationNumber,
  });
}
