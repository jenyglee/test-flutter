import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/brand/view/brand_detail_screen.dart';
import 'package:plandar/brand/view/brand_detail_screen2.dart';
import 'package:plandar/brand/view/brand_list_screen.dart';
import 'package:plandar/common/view/more/apply_history/view/apply_history_screen.dart';
import 'package:plandar/common/view/more/apply_position_change/view/apply_position_change.dart';
import 'package:plandar/common/view/more/apply_position_change/view/apply_position_change_history.dart';
import 'package:plandar/common/view/more/apply_position_change/view/apply_position_change_history2.dart';
import 'package:plandar/common/view/more/apply_resort/view/apply_resort_history.dart';
import 'package:plandar/common/view/more/apply_resort/view/apply_resort_screen.dart';
import 'package:plandar/common/view/more/apply_top_designer/view/apply_top_designer.dart';
import 'package:plandar/common/view/more/apply_top_designer/view/apply_top_designer_history.dart';
import 'package:plandar/common/view/more/apply_top_designer/view/apply_top_designer_history2.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/view/apply_ultra_farm.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/view/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/learning_resources_center/view/learning_resources_center_detail_screen.dart';
import 'package:plandar/common/view/more/learning_resources_center/view/learning_resources_center_screen.dart';
import 'package:plandar/common/view/more/marketing_order/view/marketing_order_write.dart';
import 'package:plandar/common/view/more/request_tutor_visit/view/request_tutor_visit_detail.dart';
import 'package:plandar/common/view/more/setting/view/setting_screen.dart';
import 'package:plandar/common/view/more/smart_cunsulting/view/smart_cunsulting_screen.dart';
import 'package:plandar/common/view/more/store_visit/view/store_visit_history.dart';
import 'package:plandar/common/view/more/store_visit/view/store_visit_screen.dart';
import 'package:plandar/common/view/more/comeback_allowance/view/comeback_allowance_screen.dart';
import 'package:plandar/common/view/more/comeback_allowance/view/comeback_allowance_history.dart';
import 'package:plandar/common/view/qr/qr_select_screen.dart';
import 'package:plandar/contractor/view/contractor_detail_screen.dart';
import 'package:plandar/contractor/view/contractor_list_screen.dart';
import 'package:plandar/contractor/view/welfare_detail_screen.dart';
import 'package:plandar/contractor/view/welfare_list_screen.dart';
import 'package:plandar/member/view/find/find_id_and_password_screen.dart';
import 'package:plandar/member/view/my_info/more_bank_account_screen.dart';
import 'package:plandar/member/view/my_info/more_my_info_stylist_screen.dart';
import 'package:plandar/member/view/my_info/zimusa_pw_setting/more_my_info_zimusa_id_screen.dart';
import 'package:plandar/member/view/my_info/zimusa_pw_setting/zimusa_pw_change_screen.dart';
import 'package:plandar/member/view/my_info/zimusa_pw_setting/zimusa_pw_setting_screen.dart';
import 'package:plandar/member/view/signup/component/singup_popup_address.dart';
import 'package:plandar/member/view/find_id/find_id_complete_screen.dart';
import 'package:plandar/member/view/find_password/find_password_new_complete_screen.dart';
import 'package:plandar/member/view/find_password/find_password_new_screen.dart';
import 'package:plandar/member/view/login/login_screen.dart';
import 'package:plandar/member/view/login/login_store_screen.dart';
import 'package:plandar/member/view/my_info/more_my_info_contact_screen.dart';
import 'package:plandar/member/view/my_info/more_my_info_gender_screen.dart';
import 'package:plandar/member/view/my_info/more_my_info_screen.dart';
import 'package:plandar/member/view/security/more_security_password_new_screen.dart';
import 'package:plandar/member/view/signup/signup_first_email.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/notice/view/home/home_detail_screen.dart';
import 'package:plandar/plandar/template/view/plandar_target_loading_screen.dart';
import 'package:plandar/plandar/template/view/plandar_target_result_screen.dart';
import 'package:plandar/plandar/template/view/plandar_target_screen_v2.dart';
import 'package:plandar/plandar/view/plandar_target_screen.dart';
import 'package:plandar/sales/view/staff_detail_me_screen.dart';
import 'package:plandar/sales/view/staff_detail_other_screen.dart';
import 'package:plandar/zimusa/zimusa_manager_screen.dart';
import 'package:plandar/zimusa/zimusa_screen.dart';
import 'package:plandar/common/view/more/theme/theme_screen.dart';
import 'package:plandar/common/view/more/lab/view/lab_screen.dart';
import 'package:plandar/common/view/more/lab/view/camera_screen.dart';
import 'package:plandar/common/view/root_tab.dart';
import 'package:plandar/common/view/more/contacts/view/more_contacts_screen.dart';
import 'package:plandar/member/view/my_info/more_my_info_mbti_screen.dart';
import 'package:plandar/stores/view/more_my_store_screen.dart';
import 'package:plandar/member/view/notification/more_notifications_screen.dart';
import 'package:plandar/member/view/security/more_security_screen.dart';
import 'package:plandar/member/view/security/more_security_password_screen.dart';
import 'package:plandar/member/view/security/more_security_password_new_complete_screen.dart';
import 'package:plandar/terms/view/more_terms_screen.dart';
import 'package:plandar/notification/view/notification_screen.dart';
import 'package:plandar/notice/view/search/search_screen.dart';
import 'package:plandar/common/view/signup/signup_terms_info_complete_screen.dart';
import 'package:plandar/member/view/signup/signup_terms_info_screen.dart';
import 'package:plandar/terms/view/signup_terms_screen.dart';
import 'package:plandar/splash/view/splash/splash_screen.dart';
import 'package:plandar/common/view/qr/join_select_screen.dart';
import 'package:plandar/sales/view/staff_detail_screen.dart';
import 'package:plandar/sales/view/staff_detail_account_screen.dart';
import 'package:plandar/common/view/withdrawal_account/withdrawal_first_screen.dart';
import 'package:plandar/member/view/withdrawal_account/withdrawal_second_screen.dart';
import 'package:plandar/qr_code/view/qr_select_info_screen.dart';
import 'package:plandar/qr_code/view/qr_select_scan_screen.dart';
import 'package:plandar/qr_code/view/qr_select_text_screen.dart';
import 'package:plandar/store/view/side_bar_screen.dart';
import '../../member/view/signup/signup_complete.dart';
import '../view/more/archive/view/file_detail_screen.dart';
import '../view/more/archive/view/file_screen.dart';
import '../view/more/archive/view/file_search_screen.dart';
import '../view/more/marketing_order/view/marketing_order.dart';
import '../view/more/marketing_order/view/marketing_order_banner_detail.dart';
import '../view/more/marketing_order/view/marketing_order_detail.dart';
import '../view/more/marketing_order/view/marketing_order_edit.dart';
import '../view/more/request_tutor_visit/view/request_tutor_visit.dart';
import '../view/more/legal_advice/view/legal_advice_screen.dart';
import 'capture_toast.dart';

final String rootTabRouteName = "root-tab";
final String splashRouteName = "splash";
final String homeDetailRouteName = "home-detail";
final String loginRouteName = "login";
final String loginStoreRouteName = "login-store";
final String findIdAndPasswordRouteName = "find-id-password";
final String findIdRouteName = "find-id";
final String findIdCompleteRouteName = "find-id-complete";
final String findPasswordRouteName = "find-password";
final String findPasswordNewRouteName = "find-password-new";
final String findPasswordNewCompleteRouteName = "find-password-new-complete";
final String signupRouteName = "signup-terms";
final String signupInfoRouteName = "signup-terms-info";
final String signupInfoCompleteRouteName = "signup-terms-info-complete";
final String notificationRouteName = "notification";
final String searchRouteName = "search";
final String quickScrollRouteName = "quick-scroll";
final String staffDetailRouteName = "staff";
final String staffDetailMeRouteName = "staff-detail-me";
final String staffDetailOtherRouteName = "staff-detail-other";
final String staffAccountRouteName = "staff-account";
final String qrSelectRouteName = "qr-select";
final String joinSelectRouteName = "join-select";
final String qrSelectScanRouteName = "qr-select-scan";
final String qrSelectTextRouteName = "qr-select-text";
final String qrSelectInfoRouteName = "qr-select-info";
final String manualDetailRouteName = "manual-detail";


final String moreSettingRouteName = "more-setting";
final String moreMyInfoRouteName = "more-my-info";
final String moreLearningResourcesCenterRouteName = "more-learning-resources-center";
final String moreLearningResourcesCenterDetailRouteName = "more-learning-resources-center-detail";
final String moreMyInfoMbtiRouteName = "more-my-info-mbti";
final String moreMyInfoGenderRouteName = "more-my-info-gender";
final String moreMyInfoStylistRouteName = "more-my-info-stylist";
final String moreMyInfoContactRouteName = "more-my-info-contact";
final String moreMyInfoZimusaIDRouteName = "more-my-info-zimusa-id";
final String zimusaPWSettingRouteName = "zimusa-password-setting";
final String zimusaPWChangeRouteName = "zimusa-password-change";

final String moreMyStoreRouteName = "more-my-store";
final String moreSecurityRouteName = "more-security";
final String moreVisitRequestRouteName = "more-visit-request";
final String moreMyInfoBankAccountRouteName = "more-my-info-bank-account";
final String moreSecurityPasswordRouteName = "more-security-password";
final String moreSecurityPasswordNewRouteName = "more-security-password-new";
final String moreSecurityPasswordNewCompleteRouteName = "more-security-password-new-complete";
final String moreTermsRouteName = "more-terms";
final String moreNotificationsRouteName = "more-notifications";
final String moreContactsRouteName = "more-contacts";
final String themeRouteName = "theme";
final String moreLabRouteName = "more-lab";
final String labCameraRouteName = "lab-camera";
final String zimusaRouteName = "zimusa";
final String zimusaManagerRouteName = "zimusa-manager";
final String plandarTargetRouteName = "plandar-target";
final String plandarTargetRouteNameV2 = "plandar-target-v2";
final String plandarTargetLoadingRouteName = "loading";
final String plandarTargetResultRouteName = "result";
final String withdrawalFirstName = "withdrawal-first";
final String withdrawalSecondName = "withdrawal-second";
final String withdrawalLastName = "withdrawal-last";
final String brandListRouteName = "brand-list";
final String brandDetailRouteName = "brand-detail";
final String contractorListRouteName = "contractor-list";
final String contractorDetailRouteName = "contractor-detail";
final String storeSelectRouteName = "store-select";
final String contractRouteName = 'contract';
final String contractDetailRouteName = 'contract-detail';
final String storeVisitRouteName = 'store-visit';
final String storeVisitHistory = 'store-visit-history';
final String applyHistoryRouteName = 'apply-history';
final String applyTopDesignerHistoryRouteName = 'apply-top-desigenr-history';
final String applyTopDesignerHistory2RouteName = 'apply-top-designer-history2';
final String smartCunsultingRouteName = "smart-consulting";
final String applyUltraFarmRouteName = 'apply-ultra-farm';
final String applyUltraFarmHistory = 'apply-ultra-farm-history';
final String applyTopDesigner = 'apply-top-designer';
final String applyPositionChange = 'apply-position-change';
final String applyPositionChangeHistory = 'apply-position-change-history';
final String applyPositionChangeHistory2 = 'apply-position-change-history2';
final String applyResort = 'apply-resort';
final String applyResortHistory = 'apply-resort-history';
final String fileRouteName = 'file';
final String fileSearchRouteName = 'file-search';
final String fileDetailRouteName = 'file-detail';
final String marketingOrder = 'marketing-order';
final String marketingOrderWrite = 'marketing-order-write';
final String marketingOrderDetail = 'marketing-order-detail';
final String marketingOrderBannerDetail = 'marketing-banner-order';
final String marketingOrderEdit = 'marketing-order-edit';
final String signupFirstEmail = 'signup-first-email';
final String signupSecondInfo = 'signup-second-info';
final String signupComplete = 'signup-complete';
final String requestTutorVisit = 'request-tutor-visit';
final String requestTutorVisitDetail = "request-tutor-visit-detail";
final String legalAdviceRouteName = "legal-advice";
final String welfareListRouteName = "welfare-list";
final String welfareDetailRouteName = "welfare-detail";
final String comebackAllowanceRouteName = "comeback-allowance";
final String comebackAllowanceHistory = "comeback-allowance-history";


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GoRouter routerConfig = GoRouter(
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  navigatorKey: navigatorKey,
  observers: [CaptureToastNavigatorObserver(navigatorKey: navigatorKey)],
  routes: [
    GoRoute(
      name: rootTabRouteName,
      path: '/root-tab',
      builder: (context, state) {
        // state.extra에서 초기 탭 인덱스 추출 (없으면 0)
        int initialIndex = state.extra is int ? state.extra as int : 0;
        return RootTab(initialIndex: initialIndex);
      },
    ),

    GoRoute(
      name: splashRouteName,
      path: "/splash",
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      name: homeDetailRouteName,
      path: "/detail/:id/:categoryName",
      builder: (context, state) {
        final String id = state.pathParameters["id"] ?? "";
        final String categoryName = state.pathParameters["categoryName"] ?? "";
        final extra = state.extra as Map<String, dynamic>?;
        return HomeDetailScreen(
          postId: id,
          categoryName: categoryName,
          noticeId: extra?['noticeId'],
          parentReplyId: extra?['parentReplyId'],
          childReplyId: extra?['childReplyId'],
          type: extra?['type'],
        );
      },
    ),
    GoRoute(
      name: plandarTargetRouteNameV2,
      path: "/plandar-target",
      builder: (context, state) {
        final String year = state.uri.queryParameters["year"] ?? "";
        final String month = state.uri.queryParameters["month"] ?? "";
        return PalandarTargetScreenV2(
          year: year,
          month: month,
        );
      },
      routes: [
        GoRoute(
            name: plandarTargetLoadingRouteName,
            path: "loading",
            builder: (context, state) {
              final String level = state.uri.queryParameters["level"] ?? "";
              final String year = state.uri.queryParameters["year"] ?? "";
              final String month = state.uri.queryParameters["month"] ?? "";
              return PlandarTargetLoadingScreen(
                level: level,
                year: year,
                month: month,
              );
            },
            routes: [
              GoRoute(
                name: plandarTargetResultRouteName,
                path: "result",
                builder: (context, state) {
                  final String level = state.uri.queryParameters["level"] ?? "";
                  final String year = state.uri.queryParameters["year"] ?? "";
                  final String month = state.uri.queryParameters["month"] ?? "";
                  return PlandarTargetResultScreen(
                    level: level,
                    year: year,
                    month: month,
                  );
                },
              ),
            ]),
      ],
    ),

    GoRoute(
        name: loginRouteName,
        path: "/login",
        builder: (context, state) => LoginScreen(),
        routes: [
          GoRoute(
            name: loginStoreRouteName,
            path: "store/:prevRoute",
            builder: (context, state) {
              final String prevRoute = state.pathParameters["prevRoute"]!;
              return LoginStoreScreen(prevRoute: prevRoute);
            },
          )
        ]),
    GoRoute(
        name: zimusaRouteName,
        path: "/zimusa",
        builder: (context, state) {
          return ZimusaScreen();
        }),
    GoRoute(
        name: zimusaManagerRouteName,
        path: "/zimusa-manager",
        builder: (context, state) {
          final String zimusaAccessToken = state.uri.queryParameters["zimusaAccessToken"] ?? "";
          return ZimusaManagerScreen(
            zimusaAccessToken: zimusaAccessToken,
          );
        }),
    GoRoute(
        name: findIdAndPasswordRouteName,
        path: "/find-id-password",
        builder: (context, state) {
          final String initialTab = state.uri.queryParameters["initialTab"] ?? "아이디 찾기";
          return FindIdAndPasswordScreen(initialTab: initialTab);
        },
        routes: [
          GoRoute(
            name: findIdCompleteRouteName,
            path: "complete",
            builder: (context, state) => FindIdCompleteScreen(),
          ),
          GoRoute(
            name: findPasswordNewRouteName,
            path: "new",
            builder: (context, state) => FindPasswordNewScreen(),
            routes: [
              GoRoute(
                name: findPasswordNewCompleteRouteName,
                path: "complete",
                builder: (context, state) => FindPasswordNewCompleteScreen(),
              )
            ],
          ),
        ]),
    // GoRoute(
    //     name: findIdRouteName,
    //     path: "/find-id",
    //     builder: (context, state) => FindIdScreen(),
    //     routes: [
    //       GoRoute(
    //         name: findIdCompleteRouteName,
    //         path: "complete",
    //         builder: (context, state) => FindIdCompleteScreen(),
    //       )
    //     ]),
    // GoRoute(
    //     name: findPasswordRouteName,
    //     path: "/find-password",
    //     builder: (context, state) => FindPasswordScreen(),
    //     routes: [
    //       GoRoute(
    //         name: findPasswordNewRouteName,
    //         path: "new",
    //         builder: (context, state) => FindPasswordNewScreen(),
    //         routes: [
    //           GoRoute(
    //             name: findPasswordNewCompleteRouteName,
    //             path: "complete",
    //             builder: (context, state) => FindPasswordNewCompleteScreen(),
    //           )
    //         ],
    //       ),
    //     ]),
    GoRoute(
      name: signupRouteName,
      path: "/signup/terms",
      builder: (context, state) => SignupTermsScreen(),
      routes: [
        // GoRoute(
        //   name: signupInfoRouteName,
        //   path: "info",
        //   builder: (context, state) {
        //     List<int> termsId = state.extra as List<int>;
        //     return SignupTermsInfoScreen(termsId);
        //   },
        //   routes: [
        //     GoRoute(
        //       name: signupInfoCompleteRouteName,
        //       path: "complete",
        //       builder: (context, state) => SignupTermsInfoCompleteScreen(),
        //     )
        //   ],
        // ),
        // GoRoute(
        //   name: storeSelectRouteName,
        //   path: "store-select",
        //   builder: (context, state) => SignupPopupAddress(),
        // ),
      ],
    ),
    GoRoute(
      name: signupFirstEmail,
      path: "/signup/first",
      builder: (context, state) => SignupFirstEmail(),
      routes: [
        GoRoute(
          name: signupSecondInfo,
          path: "info",
          builder: (context, state) {
            return SignupSecondInfo();
          },
          routes: [
            GoRoute(
              name: signupComplete,
              path: "complete",
              builder: (context, state) => SignupCompleteScreen(),
            )
          ],
        ),
        GoRoute(
          name: storeSelectRouteName,
          path: "store-select",
          builder: (context, state) => SignupPopupAddress(),
        ),
      ],
    ),
    GoRoute(
      name: notificationRouteName,
      path: "/notification",
      builder: (context, state) => NotificationScreen(),
    ),
    GoRoute(
      name: searchRouteName,
      path: "/search",
      builder: (context, state) {
        final String searchType = state.uri.queryParameters["searchType"] ?? "";
        return SearchScreen(searchType: searchType);
      },
    ),
    GoRoute(
      name: quickScrollRouteName,
      path: "/quick-scroll",
      builder: (context, state) => SideBarScreen(),
    ),
    GoRoute(
      name: staffDetailRouteName,
      path: "/staff/detail",
      builder: (context, state) {
        final String staffId = state.uri.queryParameters["id"]!;
        final String toggleValue = state.uri.queryParameters["toggleValue"]!;
        final String role = state.uri.queryParameters["role"]!;
        final String userName = state.uri.queryParameters["userName"]!;
        final String? hasRequestResign = state.uri.queryParameters["hasRequestResign"];
        final String index = state.uri.queryParameters["index"]!;
        final String? memberStoreId = state.uri.queryParameters["memberStoreId"];
        final String? memberStatus = state.uri.queryParameters["memberStatus"];
        return StaffDetailScreen(
          staffId: staffId,
          toggleValue: toggleValue,
          role: role,
          userName: userName,
          hasRequestResign: hasRequestResign ?? "false",
          index: index,
          memberStoreId: memberStoreId,
          memberStatus: memberStatus ?? "",
        );
      },
      routes: [
        GoRoute(
          name: staffAccountRouteName,
          path: "account/:staffId",
          builder: (context, state) {
            final String staffId = state.pathParameters["staffId"]!;
            return StaffDetailAccountScreen(staffId: staffId);
          },
        ),
        GoRoute(
          name: plandarTargetRouteName,
          path: "plandar-target/:year/:month",
          builder: (context, state) {
            final String year = state.pathParameters["year"] ?? "";
            final String month = state.pathParameters["month"] ?? "";
            final String targetSales = state.uri.queryParameters["targetSales"] ?? "0";
            final String targetProductSales =
                state.uri.queryParameters["targetProductSales"] ?? "0";
            final String targetHeadker = state.uri.queryParameters["targetHeadker"] ?? "0";

            return PalandarTargetScreen(
              year: year,
              month: month,
              targetSales: targetSales,
              targetProductSales: targetProductSales,
              targetHeadker: targetHeadker,
            );
          },
        ),
      ],
    ),
    GoRoute(
      name: staffDetailMeRouteName,
      path: "/staff/detail/me",
      builder: (context, state) {
        final String staffId = state.uri.queryParameters["id"]!;
        final String role = state.uri.queryParameters["role"]!;
        final String userName = state.uri.queryParameters["userName"]!;
        final String hasRequestResign = state.uri.queryParameters["hasRequestResign"] ?? "false";
        final String index = state.uri.queryParameters["index"]!;
        final String? memberStoreId = state.uri.queryParameters["memberStoreId"];
        return StaffDetailMeScreen(
          staffId: staffId,
          role: role,
          userName: userName,
          hasRequestResign: hasRequestResign,
          index: index,
          memberStoreId: memberStoreId,
        );
      },
    ),
    GoRoute(
      name: staffDetailOtherRouteName,
      path: "/staff/detail/other",
      builder: (context, state) {
        final String staffId = state.uri.queryParameters["id"]!;
        final String role = state.uri.queryParameters["role"]!;
        final String userName = state.uri.queryParameters["userName"]!;
        final String hasRequestResign = state.uri.queryParameters["hasRequestResign"] ?? "false";
        final String index = state.uri.queryParameters["index"]!;
        final String? memberStoreId = state.uri.queryParameters["memberStoreId"];
        final String? memberStatus = state.uri.queryParameters["memberStatus"];
        return StaffDetailOtherScreen(
          staffId: staffId,
          role: role,
          userName: userName,
          hasRequestResign: hasRequestResign,
          index: index,
          memberStoreId: memberStoreId,
          memberStatus: memberStatus ?? "",
        );
      },
    ),
    GoRoute(
        name: joinSelectRouteName,
        path: "/staff/join-select",
        builder: (context, state) => JoinSelectScreen(),
        routes: [
          GoRoute(
            name: qrSelectRouteName,
            path: "staff/qr-select/:role",
            builder: (context, state) {
              final String role = state.pathParameters["role"] ?? "";
              return QrSelectScreen(role: role);
            },
            routes: [
              GoRoute(
                name: qrSelectScanRouteName,
                path: "staff/qr-select-scan",
                builder: (context, state) {
                  final String role = state.pathParameters["role"] ?? "";
                  return QrSelectScanScreen(role: role);
                },
                routes: [
                  GoRoute(
                    name: qrSelectInfoRouteName,
                    path: "info/:encryptDesignerId",
                    builder: (context, state) {
                      final String role = state.pathParameters["role"] ?? ""; // staff,

                      final String encryptDesignerId =
                          state.pathParameters["encryptDesignerId"] ?? "";
                      return QrSelectInfoScreen(
                        encryptDesignerId: encryptDesignerId,
                        role: role,
                      );
                    },
                  ),
                ],
              ),
              GoRoute(
                name: qrSelectTextRouteName,
                path: "staff/qr-select-text",
                builder: (context, state) {
                  final String role = state.pathParameters["role"] ?? "";
                  return QrSelectTextScreen(role: role);
                },
                routes: [],
              )
            ],
          ),
        ]),
    GoRoute(
      name: moreMyInfoRouteName,
      path: "/more/my-info",
      builder: (context, state) => MoreMyInfoScreen(),
      routes: [
        GoRoute(
          name: moreLearningResourcesCenterRouteName,
          path: "moreLearningResourcesCenter",
          builder: (context, state) {
            final String type = state.uri.queryParameters["type"] ?? "DTOA";
            final String title = state.uri.queryParameters["title"] ?? "D to A 교육자료실";
            return LearningResourcesCenterScreen(
              type: type,
              title: title,
            );
          },
          routes: [
            GoRoute(
              name: moreLearningResourcesCenterDetailRouteName,
              path: "detail",
              builder: (context, state) {
                final String id = state.uri.queryParameters["id"] ?? "";
                final String categoryName = state.uri.queryParameters["categoryName"] ?? "";
                return LearningResourcesCenterDetailScreen(
                  id: id,
                  categoryName: categoryName,
                );
              },
            ),
          ]
        ),
        GoRoute(
          name: moreSettingRouteName,
          path: "setting",
          builder: (context, state) {
            return SettingScreen();
          },
        ),
        GoRoute(
          name: brandDetailRouteName,
          path: "detail/:brandInfoId",
          builder: (context, state) {
            final String brandInfoId = state.pathParameters["brandInfoId"]!;
            final String brandTitle = state.uri.queryParameters["brandTitle"]!;

            return BrandDetailScreen2(
              brandInfoId: brandInfoId,
              brandTitle: brandTitle,
            );
          },
        ),
        GoRoute(
          name: moreMyInfoMbtiRouteName,
          path: "mbti/:mbti",
          builder: (context, state) {
            final String mbti = state.pathParameters["mbti"]!;
            return MoreMyInfoMbtiScreen(mbti: mbti);
          },
        ),
        GoRoute(
          name: moreMyInfoGenderRouteName,
          path: "gender",
          builder: (context, state) => MoreMyInfoGenderScreen(),
        ),
        GoRoute(
          name: moreMyInfoStylistRouteName,
          path: "stylist/:stylistName",
          builder: (context, state) {
            final String stylistName = state.pathParameters["stylistName"]!;
            return MoreMyInfoStylistScreen(
              stylistName: stylistName,
            );
          },
        ),
        GoRoute(
          name: moreMyInfoContactRouteName,
          path: "contact",
          builder: (context, state) => MoreMyInfoContactScreen(),
        ),
        GoRoute(
          name: withdrawalFirstName,
          path: "withdrawal-first/:email",
          builder: (context, state) {
            final String email = state.pathParameters["email"]!;
            return WithdrawalFirstScreen(email: email);
          },
          routes: [
            GoRoute(
              name: withdrawalSecondName,
              path: "withdrawal-second",
              builder: (context, state) => WithdrawalSecondScreen(),
            )
          ],
        ),
      ],
    ),
    GoRoute(
      name: moreMyStoreRouteName,
      path: "/more/my-store",
      builder: (context, state) => MoreMyStoreScreen(),
    ),
    GoRoute(
      name: brandListRouteName,
      path: "/more/brand-list",
      builder: (context, state) => BrandListScreen(),
      routes: [
        // GoRoute(
        //   name: brandDetailRouteName,
        //   path: "detail/:brandId",
        //   builder: (context, state) {
        //     final String brandId = state.pathParameters["brandId"]!;
        //     final String representationImage =
        //         state.uri.queryParameters["representationImage"] ?? "";
        //     final String logoImage = state.uri.queryParameters["logoImage"] ?? "";
        //     final String representationColor =
        //         state.uri.queryParameters["representationColor"] ?? "";
        //     final String contents = state.uri.queryParameters["contents"] ?? "";
        //
        //     return BrandDetailScreen(
        //       brandId: brandId,
        //       representationImage: representationImage,
        //       logoImage: logoImage,
        //       representationColor: representationColor,
        //       contents: contents,
        //     );
        //   },
        // ),
      ],
    ),
    GoRoute(
      name: legalAdviceRouteName,
      path: "/more/legal-advice",
      builder: (context, state) {
        return LegalAdviceScreen();
      },
    ),
    GoRoute(
      name: requestTutorVisit,
      path: "/more/request-tutor-visit",
      builder: (context, state) {
        return RequestTutorVisit();
      },
      routes: [
        GoRoute(
          name: requestTutorVisitDetail,
          path: "detail/:id/:categoryName",
          builder: (context, state) {
            final String id = state.pathParameters["id"] ?? "";
            final String categoryName = state.pathParameters["categoryName"] ?? "";
            final extra = state.extra as Map<String, dynamic>?;
            return RequestTutorVisitDetail(
              postId: id,
              categoryName: categoryName,
              noticeId: extra?['noticeId'],
              type: extra?['type'],
            );
          },
        ),
      ],
    ),
    GoRoute(
      name: welfareListRouteName,
      path: "/more/welfare-list/:infoType",
      builder: (context, state) {
        final String infoType = state.pathParameters["infoType"]!;
        final String brandType = state.uri.queryParameters["brandType"]!;
        return WelfareListScreen(
          infoType: infoType,
          brandType: brandType,
        );
      },
      routes: [
        GoRoute(
          name: welfareDetailRouteName,
          path: "detail",
          builder: (context, state) {
            final infoType = state.pathParameters['infoType']!;
            final id = state.uri.queryParameters['id']!;
            final categoryName = state.uri.queryParameters['categoryName']!;
            return WelfareDetailView(
              postId: id,
              categoryName: categoryName,
              infoType: infoType,
            );
          },
        ),
      ],
    ),
    GoRoute(
      name: smartCunsultingRouteName,
      path: "/more/smart-consulting",
      builder: (context, state) => SmartConsultingScreen(),
    ),
    GoRoute(
      name: contractorListRouteName,
      path: "/more/contractor-list/:infoType",
      builder: (context, state) {
        final String infoType = state.pathParameters["infoType"]!;
        return ContractorListScreen(infoType: infoType);
      },
      routes: [
        GoRoute(
          name: contractorDetailRouteName,
          path: "detail/:contractorId",
          builder: (context, state) {
            final String brandId = state.pathParameters["contractorId"]!;
            final String representationImage =
                state.uri.queryParameters["representationImage"] ?? "";
            final String logoImage = state.uri.queryParameters["logoImage"] ?? "";
            final String representationColor =
                state.uri.queryParameters["representationColor"] ?? "";
            final String contents = state.uri.queryParameters["contents"] ?? "";
            final String infoType = state.uri.queryParameters["infoType"] ?? "";

            return ContractorDetailScreen(
              brandId: brandId,
              representationImage: representationImage,
              logoImage: logoImage,
              representationColor: representationColor,
              contents: contents,
              infoType: infoType,
            );
          },
        )
      ],
    ),
    GoRoute(
        name: moreSecurityRouteName,
        path: "/more/security",
        builder: (context, state) => MoreSecurityScreen(),
        routes: [
          GoRoute(
              name: moreSecurityPasswordRouteName,
              path: "password",
              builder: (context, state) => MoreSecurityPasswordScreen(),
              routes: [
                GoRoute(
                    name: moreSecurityPasswordNewRouteName,
                    path: "new",
                    builder: (context, state) => MoreSecurityPasswordNewScreen(),
                    routes: [
                      GoRoute(
                        name: moreSecurityPasswordNewCompleteRouteName,
                        path: "complete",
                        builder: (context, state) => MoreSecurityPasswordNewCompleteScreen(),
                      )
                    ])
              ])
        ]),
    GoRoute(
      name: moreMyInfoBankAccountRouteName,
      path: "/more/bank-account",
      builder: (context, state) {
        return MoreBankAccountScreen(
          bankName: state.uri.queryParameters["bankName"] ?? "",
          accountNumber: state.uri.queryParameters["accountNumber"] ?? "",
          accountHolder: state.uri.queryParameters["accountHolder"] ?? "",
        );
      },
    ),
    GoRoute(
        name: moreMyInfoZimusaIDRouteName,
        path: "/more/zimusa-id-info",
        builder: (context, state) {
          return MoreMyInfoZimusaIDScreen();
        },
        routes: [
          GoRoute(
              name: zimusaPWSettingRouteName,
              path: "zimusa-password-setting",
              builder: (context, state) {
                final String zimusaId = state.uri.queryParameters["zimusaId"]!;
                return ZimusaPWSettingScreen(zimusaId: zimusaId);
              },
              routes: [
                GoRoute(
                    name: zimusaPWChangeRouteName,
                    path: "zimusa-password-change",
                    builder: (context, state) {
                      final String zimusaId = state.uri.queryParameters["zimusaId"]!;
                      return ZimusaPWChangeScreen(zimusaId: zimusaId);
                    })
              ])
        ]),
    GoRoute(
      name: moreTermsRouteName,
      path: "/more/terms",
      builder: (context, state) => MoreTermsScreen(),
    ),
    GoRoute(
      name: moreNotificationsRouteName,
      path: "/more/notifications",
      builder: (context, state) => MoreNotificationsScreen(),
    ),
    GoRoute(
      name: moreContactsRouteName,
      path: "/more/contacts",
      builder: (context, state) => MoreContactsScreen(),
    ),
    GoRoute(
      name: themeRouteName,
      path: "/more/theme",
      builder: (context, state) => ThemeScreen(),
    ),
    GoRoute(
      name: moreLabRouteName,
      path: "/more/lab",
      builder: (context, state) => LabScreen(),
      routes: [
        GoRoute(
          name: labCameraRouteName,
          path: "camera",
          builder: (context, state) => CameraScreen(),
        ),
      ],
    ),
    GoRoute(
        name: fileRouteName,
        path: "/more/file",
        builder: (context, state) => FileScreen(),
        routes: [
          GoRoute(
            name: fileSearchRouteName,
            path: "file-search",
            builder: (context, state) => FileSearchScreen(),
          ),
          GoRoute(
            name: fileDetailRouteName,
            path: "detail/:id/:categoryName",
            builder: (context, state) {
              final String id = state.pathParameters["id"] ?? "";
              final String categoryName = state.pathParameters["categoryName"] ?? "";
              return FileDetailScreen(
                id: id,
                categoryName: categoryName,
              );
            },
          ),
        ]),
    GoRoute(
      name: storeVisitRouteName,
      path: "/more/store-visit",
      builder: (context, state) => StoreVisitScreen(),
      routes: [],
    ),
    GoRoute(
      name: comebackAllowanceRouteName,
      path: "/more/comeback-allowance",
      builder: (context, state) => ComebackAllowanceScreen(),
      routes: [],
    ),
    GoRoute(
      name: applyTopDesigner,
      path: "/more/apply-top-designer",
      builder: (context, state) {
        return ApplyTopDesignerScreen();
      },
      routes: [],
    ),
    GoRoute(
      name: applyPositionChange,
      path: "/more/appy-position-change",
      builder: (context, state) => ApplyPositionChangeScreen(),
      routes: [],
    ),
    GoRoute(
      name: applyUltraFarmRouteName,
      path: "/more/appyly-ultra-farm",
      builder: (context, state) => ApplyUltraFarmScreen(),
      routes: [],
    ),
    GoRoute(
      name: applyResort,
      path: "/more/appyly-resort",
      builder: (context, state) => ApplyResortScreen(),
      routes: [],
    ),
    GoRoute(
      name: marketingOrder,
      path: "/more/marketing-order",
      builder: (context, state) => MarketingOrderScreen(),
      routes: [
        GoRoute(
          name: marketingOrderBannerDetail,
          path: "banner-detail/:detailsUrl",
          builder: (context, state) {
            final String detailsUrl = state.pathParameters["detailsUrl"] ?? "";
            return MarketingOrderBannerDetail(detailsUrl: detailsUrl);
          },
        ),
        GoRoute(
          name: marketingOrderDetail,
          path: "detail/:id",
          builder: (context, state) {
            final String id = state.pathParameters["id"] ?? "";
            return MarketingOrderDetail(id: id);
          },
        ),
        GoRoute(
          name: marketingOrderEdit,
          path: "edit/:id",
          builder: (context, state) {
            final String editId = state.pathParameters["id"] ?? "";
            return MarketingOrderEdit(editId: editId);
          },
        ),
        GoRoute(
          name: marketingOrderWrite,
          path: "write",
          builder: (context, state) {
            return MarketingOrderWrite();
          },
        ),
      ],
    ),
    GoRoute(
      name: applyHistoryRouteName,
      path: "/more/apply-history",
      builder: (context, state) => ApplyHistoryScreen(),
      routes: [
        GoRoute(
          name: applyTopDesignerHistoryRouteName,
          path: "apply-top-designer-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyTopDesignerHistory(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: applyPositionChangeHistory,
          path: "apply-position-change-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyPositionChangeHistory(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: applyPositionChangeHistory2,
          path: "apply-position-change-history2",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyPositionChangeHistory2(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: applyTopDesignerHistory2RouteName,
          path: "apply-top-designer-history2",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyTopDesignerHistory2(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: storeVisitHistory,
          path: "store-visit-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return StoreVisitHistory(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: applyUltraFarmHistory,
          path: "apply-ultra-farm-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyUltraFarmHistoryScreen(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: applyResortHistory,
          path: "apply-resort-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ApplyResortHistory(
              id: id,
              status: status,
            );
          },
        ),
        GoRoute(
          name: comebackAllowanceHistory,
          path: "comeback-allowance-history",
          builder: (context, state) {
            final String id = state.uri.queryParameters["id"]!;
            final String status = state.uri.queryParameters["status"]!;
            return ComebackAllowanceHistory(
              id: id,
              status: status,
            );
          },
        ),
      ],
    ),
  ],
);
