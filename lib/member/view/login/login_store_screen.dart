import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/select_store.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/popup/popup_address.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/stores/model/stores_certifications_model.dart';
import 'package:plandar/stores/repository/stores_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/provider/store_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_svg/flutter_svg.dart';

final redirectProvider = StateProvider<bool>((ref) => true);

class LoginStoreScreen extends ConsumerStatefulWidget {
  final String prevRoute;
  LoginStoreScreen({super.key, required this.prevRoute});

  @override
  _LoginStoreScreen createState() => _LoginStoreScreen();
}

class _LoginStoreScreen extends ConsumerState<LoginStoreScreen> {
  late Future<List<StoresCertificationsModel>> future;
  // 더미 데이터 생성
  final List<StoresCertificationsModel> dummyData = List.generate(
    10,
    (index) => StoresCertificationsModel(
      memberStoreId: index + 1,
      storeName: 'Store ${index + 1}',
      status: StoresCertificationsStatus.APPROVAL_COMPLETE,
    ),
  );
  int? radioValue;

  @override
  void initState() {
    super.initState();
    future = getStoresCertifications();
  }

  Future<List<StoresCertificationsModel>> getStoresCertifications() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getCertificationsStores();
      return response.data!;
    } on DioException catch (e) {
      print("매장 조회 에러: ${e.response!.data["message"]}");
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    // 지점 추가
    void addStore(int storeId) async {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        final response = await repository.addStore(storeId: storeId);
        if (response.code == "S200") {
          setState(() {
            future = getStoresCertifications();
          });
        }
      } on DioException catch (e) {
        print("지점 추가 에러 : ${e.response!.data["message"]}");
      }
    }

    // 카드 삭제
    void onCloseCard(int storeId, StoresCertificationsStatus status, String storeName) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString("key", "value");
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        // 승인대기 인 경우
        if (status == StoresCertificationsStatus.APPROVAL_WAITING) {
          await repository.cancelCertificationsStore(memberStoreId: storeId);
          Navigator.pop(context);
        }
        // 승인거절, 승인취소 인 경우
        if (status == StoresCertificationsStatus.APPROVAL_REFUSAL ||
            status == StoresCertificationsStatus.APPROVAL_CANCEL ||
            status == StoresCertificationsStatus.APPROVAL_RESIGN) {
          await repository.deleteCertificationsStore(memberStoreId: storeId);
        }

        setState(() {
          future = getStoresCertifications();
        });
      } on DioException catch (e) {
        print("삭제 에러 : ${e.response!.data["message"]}");
      }
    }

    // 확인 팝업 노출
    void openClosePopup(StoresCertificationsModel item) {
      if (item.status == StoresCertificationsStatus.APPROVAL_WAITING) {
        showDialog(
            barrierColor: Theme.of(context).colorScheme.surface.withOpacity(0),
            context: context,
            builder: (_) {
              return PopupBasic(
                content: "지점 승인 대기 중입니다. 취소하시겠습니까?",
                buttonTextFirst: "예",
                onPressFirst: () async =>
                    onCloseCard(item.memberStoreId, item.status, item.storeName),
                buttonTextSecond: "아니오",
                onPressSecond: () {
                  Navigator.pop(context);
                },
              );
            });
      } else {
        onCloseCard(item.memberStoreId, item.status, item.storeName);
      }
    }

    // 다음 화면으로
    void onStart() async {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      try {
        final storageAccessToken = storage.read(key: ACCESS_TOKEN_KEY);
        final storageRefreshToken = storage.read(key: REFRESH_TOKEN_KEY);

        // loggerNoStack.i("지점 액세스토큰");
        // loggerNoStack.i(storageAccessToken);
        // loggerNoStack.i("지점 액세스토큰");
        final response = await dio.post(
          ApiEndpoints.login_choose_store.value,
          options: Options(
            headers: {
              "authorization": "$storageAccessToken",
              'Cookie': 'refresh_token=$storageRefreshToken;',
            },
          ),
          data: {
            'memberStoreId': '$radioValue',
          },
        );
        // 지점선택 후 토큰을 다시 저장
        final String accessToken = response.headers['authorization']![0];
        String refreshToken =
            response.headers.map['set-cookie']![0].split('refresh_token=')[1].split("; ")[0];
        storage.write(key: REFRESH_TOKEN_KEY, value: refreshToken);
        storage.write(key: ACCESS_TOKEN_KEY, value: accessToken);

        // WebView 쿠키 삭제 (지무사 쇼핑몰 세션 동기화)
        try {
          final cookieManager = CookieManager.instance();
          final zimusaUrl = WebUri('https://huuimcm73.godomall.com');

          // 지무사 도메인의 모든 쿠키 삭제
          await cookieManager.deleteCookies(
            url: zimusaUrl,
            domain: '.huuimcm73.godomall.com',
          );
          loggerNoStack.i("매장 변경 - 지무사 쇼핑몰 WebView 쿠키 삭제 완료");
        } catch (e) {
          loggerNoStack.e("WebView 쿠키 삭제 실패: $e");
        }

        SharedPreferences prefs = await SharedPreferences.getInstance();

        prefs.setBool(LOGIN_COMPLETE_KEY, true); // 로그인이 최종완료 되어있는지
        if (widget.prevRoute == "login") {
          context.goNamed(rootTabRouteName);
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            navigatorKey.currentContext?.replaceNamed(rootTabRouteName);
          });
        }
        ref.read(storeProvider.notifier).getStoreInfo(); // 스태프 화면 헤더에 쓰일 부분 API 재호출
      } on DioException catch (e) {
        print("지점 선택 에러 : ${e.response!.data["message"]}");
      }
    }

    void changeRadioValue(int id, String storeName) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(CURRENT_STORE, storeName);
      loggerNoStack.i("지점 선택 : $id, $storeName");
      setState(() {
        radioValue = id;
        onStart();
      });
    }

    return FutureBuilder(
      future: future,
      builder: (_, AsyncSnapshot<List<StoresCertificationsModel>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: Header(
              type: HeaderType.back_with_center_title,
              title: widget.prevRoute == "login" ? "로그인" : "지점 변경",
              onBack: () async {
                Navigator.pop(context, false);
              },
              onSelectStore: addStore,
            ),
            body: Center(
              child: LoadingRotate(), // 데이터 로딩 중일 때 로딩 인디케이터 표시
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: Header(
              type: HeaderType.back_with_center_title,
              title: widget.prevRoute == "login" ? "로그인" : "지점 변경",
              onBack: () async {
                Navigator.pop(context, false);
              },
              onSelectStore: addStore,
            ),
            body: Center(
              child: Text(
                "에러 발생",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1),
              ),
            ),
          );
        }

        return ValueListenableBuilder<ThemeMode>(
          valueListenable: CustomThemeMode.themeMode,
          builder: (BuildContext context, ThemeMode mode, Widget? child) {
            return Scaffold(
              appBar: Header(
                type: snapshot.data!.isEmpty
                    ? HeaderType.back_with_center_title
                    : HeaderType.back_with_center_title,
                title: widget.prevRoute == "login" ? "로그인" : "지점 변경",
                onBack: () async {
                  Navigator.pop(context, false);
                },
                onSelectStore: addStore,
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 46.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Gap(110.0),
                            if (snapshot.data!.isEmpty)
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                            context: context,
                                            barrierColor: Theme.of(context)
                                                .colorScheme
                                                .surface
                                                .withOpacity(0),
                                            builder: (_) {
                                              return PopupAddress((id) {
                                                addStore(id);
                                              });
                                            });
                                      },
                                      child: Semantics(
                                        label: "매장 추가하기",
                                        child: SvgPicture.asset(
                                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_circle.svg"),
                                      ),
                                    ),
                                    Gap(15.0),
                                    Text(
                                      "운영 중인 지점을 등록해 주세요.\n지점 승인 후 서비스 이용이 가능합니다.",
                                      textAlign: TextAlign.center, // 텍스트 중앙 정렬
                                      style: PlandarTextStyles.getTextStyle(
                                        PlandarTextStyle.body5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (snapshot.data!.isNotEmpty)
                              Expanded(
                                child: ListView.separated(
                                  itemBuilder: (_, index) {
                                    final item = snapshot.data![index];
                                    bool isSelected = item.memberStoreId == radioValue;
                                    return Column(
                                      children: [
                                        // 추가 완료된 경우
                                        if (item.status ==
                                            StoresCertificationsStatus.APPROVAL_COMPLETE)
                                          SelectStore(
                                            item: item,
                                            isSelected: isSelected,
                                            changeRadioValue: changeRadioValue,
                                          ),
                                        // 추가 대기/거절/취소 된 경우
                                        if (item.status !=
                                            StoresCertificationsStatus.APPROVAL_COMPLETE)
                                          NotCompleteCard(
                                            item: item,
                                            openClosePopup: openClosePopup,
                                          ),
                                      ],
                                    );
                                  },
                                  separatorBuilder: (_, index) {
                                    return Gap(14.0);
                                  },
                                  itemCount: snapshot.data!.length,
                                ),
                              ),
                          ],
                        ),
                      ),
                      Gap(45.0),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                              context: context,
                              barrierColor: Theme.of(context).colorScheme.surface.withOpacity(0),
                              builder: (_) {
                                return PopupAddress((id) {
                                  print("id는 ${id}");
                                  addStore(id);
                                });
                              });
                        },
                        child: Semantics(
                          label: "매장 추가하기",
                          child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_circle.svg",
                          ),
                        ),
                      ),
                      Gap(180.0),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class NotCompleteCard extends StatelessWidget {
  const NotCompleteCard({
    super.key,
    required this.item,
    required this.openClosePopup,
  });

  final StoresCertificationsModel item;
  final Function(StoresCertificationsModel item) openClosePopup;

  @override
  Widget build(BuildContext context) {
    final approvalStatusText = {
      StoresCertificationsStatus.APPROVAL_WAITING: "대기",
      StoresCertificationsStatus.APPROVAL_REFUSAL: "거절",
      StoresCertificationsStatus.APPROVAL_CANCEL: "취소",
      StoresCertificationsStatus.APPROVAL_RESIGN: "탈퇴",
    };

    final approvalStatusColor = {
      StoresCertificationsStatus.APPROVAL_WAITING: grey300,
      StoresCertificationsStatus.APPROVAL_REFUSAL: pink300,
      StoresCertificationsStatus.APPROVAL_CANCEL: grey600,
      StoresCertificationsStatus.APPROVAL_RESIGN: grey600,
    };

    final brightness = Theme.of(context).brightness;
    final isLight = brightness == Brightness.light;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: grey800,
        borderRadius: BorderRadius.circular(50.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 24.0,
                height: 24.0,
                alignment: Alignment.center,
                child: Text(
                  approvalStatusText[item.status]!,
                  style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body7, approvalStatusColor[item.status]),
                ),
              ),
              Gap(14.0),
              Text(
                item.storeName,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.button3, grey300),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => openClosePopup(item),
            child: Semantics(
              label: "닫기",
              child:
                  SvgPicture.asset('assets/icons/${isLight ? "light" : "dark"}/close_s_active.svg'),
            ),
          )
        ],
      ),
    );
  }
}
