import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/model/bank_account_model.dart';
import 'package:plandar/member/model/login_user_store.dart';
import 'package:plandar/member/model/my_info_model.dart';
import 'package:plandar/member/model/push_setting_model.dart';
import 'package:plandar/member/model/qr_code_model.dart';
import 'package:plandar/member/model/store_link_check_model.dart';
import 'package:plandar/member/model/user.dart';
import 'package:plandar/member/model/user_signup_second.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/member/model/user_signup_v4.dart';
import 'package:plandar/member/model/zimusa_link_check_model.dart';
import 'package:retrofit/retrofit.dart';

part 'member_repository.g.dart';

final memberRepositoryProvider = Provider<MemberRepository>((ref) {
  final dio = ref.watch(dioProvider);
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return repository;
});

@RestApi()
abstract class MemberRepository {
  factory MemberRepository(Dio dio, {String baseUrl}) = _MemberRepository;

/*
   * 로그인
   * ISSUE : ApiResponse를 쓰면 header 정보를 가져올 수 없게 됨.
   **/
  // @POST("/api/v1/login")
  // Future<ApiResponse<LoginModel>> login({
  //   @Field("email") required String email,
  //   @Field("password") required String password,
  //   @Field("deviceNumber") required String deviceNumber,
  // });

  /*
   * 로그인 점주 매장 선택
   * ISSUE : ApiResponse를 쓰면 header 정보를 가져올 수 없게 됨.
   **/
  // @POST("/api/v1/login/choose-store")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse<String>> loginSelectStore({
  //   @Field("memberStoreId") required int memberStoreId,
  // });

/*
   * 아이디 찾기
   * (POST) /api/v1/search/id
   **/

/*
   * 비밀번호 찾기 메일 인증 완료
   * (POST) /api/v1/password-confirm
   **/

  /*
   * 전화번호 정보 수정
   **/
  @PUT("/api/v1/members/phone")
  Future<ApiResponse<String>> updateMyPhone({
    @Field("phoneNumber") required String phoneNumber,
  });

  /*
   * 비밀번호 변경
   * (PUT) /api/v1/members/password
   **/
  @PUT("/api/v1/members/password")
  Future<ApiResponse<String>> updateMyPassword({
    @Field("password") required String password,
  });

  /*
   * MBTI 정보 수정
   **/
  @PUT("/api/v1/members/mbti")
  Future<ApiResponse<String>> updateMyMbti({
    @Field("mbti")
    required String
        mbti, // MBTI : ISTJ, ISFJ, INFJ, INTJ, ISTP, ISFP, INFP, INTP, ESTP, ESFP, ENFP, ENTP, ESTJ, ESFJ, ENFJ, ENTJ
  });

  /*
   * 성별 정보 수정
   **/
  @PUT("/api/v1/members/gender")
  Future<ApiResponse<String>> updateMyGender({
    @Field("gender") required String gender, // 성별 : MALE, FEMALE, OTHER
  });

  /*
   * 점주 회원가입
   **/
  @POST("/api/v1/signup")
  Future<ApiResponse> signUp(@Body() User request);

  /*
   * 점주 회원가입
   **/
  @POST("/api/v3/signup")
  Future<ApiResponse> signUp3(@Body() UserSingupSecond request);

  /*
   * 점주 권한 버전 최신화 회원가입
   **/
  @POST("/api/v4/signup")
  Future<ApiResponse> signUp4(@Body() UserSingupV4 request);

  /*
   * 로그인 회원 정보 조회
   **/
  @GET("/api/v1/qr-code")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<QrCodeModel>> getMyJoinInfo();

  /*
   * 비밀번호 재설정
   **/
  @POST("/api/v1/search/password")
  Future<ApiResponse> findPassword({
    @Field("email") required String email,
    @Field("password") required String password,
  });

  /*
   * 아이디 찾기
   **/
  @POST("/api/v1/search/id")
  Future<ApiResponse<User>> findID({
    @Field("phoneNumber") required String phoneNumber,
  });

  /*
   * 비밀번호 확인
   **/
  @POST("/api/v1/password-confirm")
  Future<ApiResponse> confirmPassword({
    @Field("password") required String passowrd,
  });

  /*
   * 로그인 회원 정보 조회
   **/
  @GET("/api/v1/my")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MyInfoModel>> getMyInfo();

  // ---- 알림 셋팅 페이지 ---- //
  /*
   * 사용자 푸쉬 정보 조회
   **/
  @GET("/api/v1/members/push")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PushSettingModel>> getPushSetting();

  /*
   * SMS 알림 변경
   **/
  @PUT("/api/v1/members/sms")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> setSmsSetting({
    @Field("isSms") required bool isSms,
  });

  /*
   * PUSH 알림 변경
   **/
  @PUT("/api/v1/members/push")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> setPushSetting({
    @Field("isPush") required bool isPush,
  });

  /*
   * 이메일 알림 변경
   **/
  @PUT("/api/v1/members/ad")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> setAdSetting({
    @Field("isAd") required bool isAd,
  });

  /*
   * 점주 로그아웃
   **/
  @POST("/api/v1/logout")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> logout();

  /*
   * 로그인한 회원 정보, 매장 정보 조회
   **/
  @GET("/api/v1/members/stores/info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<LoginUserStore>> getLoginUserStoreInfo();

  /*
   * 점주 회원 탈퇴
   **/
  @POST("/api/v1/withdrawal")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> withdrawal({
    @Field("contents") required String contents,
  });

  /*
   * 스플래시
   **/
  @GET("/api/v1/withdrawal")
  Future<ApiResponse<String>> health();

  /*
   * 다지점 연결 여부
   **/
  @GET("/api/v1/my-stores/check")
  Future<ApiResponse<StoreLinkCheckModel>> isLinkedManyStore();

  /*
   * 오너 지점 연결 여부
   **/
  @GET("/api/v1/my-store/check")
  Future<ApiResponse<StoreLinkCheckModel>> isLinkedOwnerStore();

  /*
   * 오너 계좌 변경 및 등록
   **/
  @PATCH("/api/v1/members/account")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> bankAccountRegister(
    @Body() BankAccountModel request,
  );

  /*
   * 스타일리스트명 변경
   **/
  @PATCH("/api/v1/members/nickname")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> nickNameRegister(
    @Body() Map<String, dynamic> body,
  );

  /*
   * 지무서 버튼 표시여부
   **/

  @GET("/api/v1/zimusa/check")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ZimusaLinkCheckModel>> zimusaCheck();
}
