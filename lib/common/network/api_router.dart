import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/config/baseurl.dart';

// 매장
// 메일 인증
// 스플래쉬
// 약관 조회
// 점주 회원
// 휴대폰 인증
// cafe-sso-controller
// store-sales-controller

enum ApiEndpoints {
  // 게시글/메뉴얼 조회
  notices,
  notices_id,
  notices_search,

  // 게시글/메뉴얼 카테고리
  notice_category,

  // 디자이너 매출 정보
  sales,
  sales_resignation,

  // 매장
  stores_certifications_delete,
  stores_certifications_cancel,
  stores_add,
  stores,
  stores_search,
  stores_my,
  stores_certifications,

  // 매장 매출/등급
  store_sales,
  store_grade,

  // 메일 인증
  mail_certification,
  mail_certification_confirm,

  // 스플래쉬
  splash_devices,

  // 약관 조회
  terms_join,

  // 점주 회원
  members_phone,
  members_password,
  members_mbti,
  members_gender,
  signup,
  search_password,
  search_id,
  password_confirm,
  login,
  login_choose_store,
  token_check,
  my,

  // 휴대폰 인증
  sms_certification,
  sms_certification_confirm,

  // cafe-sso-controller
  shop_members,
  shop_auth,
  shop_login,

  // health-controller
  health,

  // QR코드 디자이너 정보
  designer,
}

/*
* 사용법
* print(ApiEndpoints.notices.value); // Output: "/api/v1/notices"
* **/
extension ApiEndpointsExtension on ApiEndpoints {
  String get value {
    final Map<ApiEndpoints, String> apiUrls = {
      ApiEndpoints.notices: "${BaseUrlConstants.baseUrl}/api/v1/notices",
      ApiEndpoints.notices_id: "${BaseUrlConstants.baseUrl}/api/v1/notices/{noticeId}",
      ApiEndpoints.notices_search: "${BaseUrlConstants.baseUrl}/api/v1/notices/search",
      ApiEndpoints.notice_category: "${BaseUrlConstants.baseUrl}/api/v1/notice-category",
      ApiEndpoints.sales: "${BaseUrlConstants.baseUrl}/api/v1/sales",
      ApiEndpoints.sales_resignation: "${BaseUrlConstants.baseUrl}/api/v1/sales-resignation",
      ApiEndpoints.stores_certifications_delete:
          "${BaseUrlConstants.baseUrl}/api/v1/stores/certifications/delete",
      ApiEndpoints.stores_certifications_cancel:
          "${BaseUrlConstants.baseUrl}/api/v1/stores/certifications/cancel",
      ApiEndpoints.stores_add: "${BaseUrlConstants.baseUrl}/api/v1/stores",
      ApiEndpoints.stores: "${BaseUrlConstants.baseUrl}/api/v1/stores",
      ApiEndpoints.stores_search: "${BaseUrlConstants.baseUrl}/api/v1/stores/search",
      ApiEndpoints.stores_my: "${BaseUrlConstants.baseUrl}/api/v1/stores/my",
      ApiEndpoints.stores_certifications:
          "${BaseUrlConstants.baseUrl}/api/v1/stores/certifications",
      ApiEndpoints.store_sales: "${BaseUrlConstants.baseUrl}/api/v1/store-sales",
      ApiEndpoints.store_grade: "${BaseUrlConstants.baseUrl}/api/v1/store-grade",
      ApiEndpoints.mail_certification: "${BaseUrlConstants.baseUrl}/api/v1/mail/certification",
      ApiEndpoints.mail_certification_confirm:
          "${BaseUrlConstants.baseUrl}/api/v1/mail/certification/confirm",
      ApiEndpoints.splash_devices: "${BaseUrlConstants.baseUrl}/api/v1/splash/devices",
      ApiEndpoints.terms_join: "${BaseUrlConstants.baseUrl}/api/v1/terms/join",
      ApiEndpoints.members_phone: "${BaseUrlConstants.baseUrl}/api/v1/members/phone",
      ApiEndpoints.members_password: "${BaseUrlConstants.baseUrl}/api/v1/members/password",
      ApiEndpoints.members_mbti: "${BaseUrlConstants.baseUrl}/api/v1/members/mbti",
      ApiEndpoints.members_gender: "${BaseUrlConstants.baseUrl}/api/v1/members/gender",
      ApiEndpoints.signup: "${BaseUrlConstants.baseUrl}/api/v1/signup",
      ApiEndpoints.search_password: "${BaseUrlConstants.baseUrl}/api/v1/search/password",
      ApiEndpoints.search_id: "${BaseUrlConstants.baseUrl}/api/v1/search/id",
      ApiEndpoints.password_confirm: "${BaseUrlConstants.baseUrl}/api/v1/password-confirm",
      ApiEndpoints.login: "${BaseUrlConstants.baseUrl}/api/v1/login",
      ApiEndpoints.login_choose_store: "${BaseUrlConstants.baseUrl}/api/v1/login/choose-store",
      ApiEndpoints.token_check: "${BaseUrlConstants.baseUrl}/api/v1/token-check",
      ApiEndpoints.my: "${BaseUrlConstants.baseUrl}/api/v1/my",
      ApiEndpoints.sms_certification: "${BaseUrlConstants.baseUrl}/api/v1/sms/certification",
      ApiEndpoints.sms_certification_confirm:
          "${BaseUrlConstants.baseUrl}/api/v1/sms/certification/confirm",
      ApiEndpoints.shop_members: "${BaseUrlConstants.baseUrl}/api/v1/shop/members",
      ApiEndpoints.shop_auth: "${BaseUrlConstants.baseUrl}/api/v1/shop/auth",
      ApiEndpoints.shop_login: "${BaseUrlConstants.baseUrl}/api/v1/shop/login",
      ApiEndpoints.health: "${BaseUrlConstants.baseUrl}/api/health",
      ApiEndpoints.designer: "${BaseUrlConstants.baseUrl}/api/v1/designer/{memberId}",
    };

    return apiUrls[this].toString();
  }
}

// const String baseUrl = 'http://huuim.ddns.net:8080';
//
// final Map<ApiEndpoints, String> apiUrls = {
//   ApiEndpoints.splash_devices: "$baseUrl/api/v1/splash/devices",
//   ApiEndpoints.notices: "$baseUrl/api/v1/notices",
//   ApiEndpoints.notices_id: "$baseUrl/api/v1/notices/{noticeId}",
//   ApiEndpoints.notices_search: "$baseUrl/api/v1/notices/search",
//   ApiEndpoints.login: "$baseUrl/api/v1/login",
//   ApiEndpoints.shop_members: "$baseUrl/api/v1/shop/members",
//   // 나머지 엔드포인트들도 이런 식으로 매핑...
// };
//
// String getAPI(ApiEndpoints endpoint) {
//   return apiUrls[endpoint]!;
// }
