import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_round.dart';
import 'package:plandar/common/components/button/button_switch.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/components/info/description_label.dart';
import 'package:plandar/common/components/info/divide_title.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/default_layout.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_provider.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/model/my_info_model.dart';
import 'package:plandar/member/model/qr_code_model.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/my_info/component/popup_logout.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_svg/flutter_svg.dart';

final toggleProvider = StateProvider<String>((ref) => "My");
final switchProvider = StateProvider<bool>((ref) => false);
final nameProvider = StateProvider<String>((ref) => "");
final emailProvider = StateProvider<String>((ref) => "");
bool _initialized = false;

class MoreMyInfoScreen extends ConsumerStatefulWidget {
  const MoreMyInfoScreen({super.key});

  @override
  ConsumerState<MoreMyInfoScreen> createState() => _MoreMyInfoScreen();
}

class _MoreMyInfoScreen extends ConsumerState<MoreMyInfoScreen> {
  late Future<MyInfoModel?> future;
  ApplyUltraFarmHistory? userUltraFarmHistoryInfo; // 울트라팜 신청내역 모델

  @override
  void initState() {
    super.initState();
    future = getMyInfo();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([fetchMyInfoAndUpdateProviders(), _getHistoryUltraFarm()]);
    });
  }

  Future<ApplyUltraFarmHistory?> _getHistoryUltraFarm() async {
    loggerNoStack.i("getHistoryUltraFarm 시작");
    final userUltraFarmHistoryInfo =
        await ref.read(applyUltraFarmProvider.notifier).getHistoryMyUltraFarm();

    setState(() {
      this.userUltraFarmHistoryInfo = userUltraFarmHistoryInfo;
      loggerNoStack.i("userUltraFarmHistoryInfo : $userUltraFarmHistoryInfo");

      if (userUltraFarmHistoryInfo != null && userUltraFarmHistoryInfo.isCompleted) {
        // Populate state variables with fetched data
      }
    });

    return null;
  }

  Future<void> fetchMyInfoAndUpdateProviders() async {
    final myInfo = await fetchMyInfo();
    if (myInfo != null) {
      ref.read(nameProvider.notifier).state = myInfo.name;
      ref.read(emailProvider.notifier).state = myInfo.email;
    }
  }

  Future<MyInfoModel?> fetchMyInfo() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resp = await repository.getMyInfo();
      return resp.data;
    } on DioException catch (e) {
      loggerNoStack.e("fetchMyInfo error : ${e.response!.data["message"]}");
      throw Exception();
    }
  }

  Future<void> downloadAndShareImage(String url) async {
    // // HTTP 요청을 보내서 이미지 다운로드
    var response = await Dio().get(url, options: Options(responseType: ResponseType.bytes));
    final result = await ImageGallerySaverPlus.saveImage(
      Uint8List.fromList(response.data),
      quality: 100,
      name: "myQRcode_${DateTime.now().millisecondsSinceEpoch}",
    );
    if (result != null) {
      showToast(
        context,
        "이미지가 저장되었습니다.",
        PopupToastType.normal,
      );
    }
  }

  Future<void> shareImage(String url) async {
    loggerNoStack.f("이미지 공유 시작 +url : $url");
    // HTTP 요청을 보내서 이미지 다운로드
    try {
      // HTTP 요청을 보내서 이미지 다운로드
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var uint8list = response.bodyBytes;
        var buffer = uint8list.buffer;
        ByteData byteData = ByteData.view(buffer);
        var tempDir = await getTemporaryDirectory();
        File file = await File('${tempDir.path}/img.jpg')
            .writeAsBytes(buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

        XFile files = XFile(file.path);

        // 이미지 공유
        await Share.shareXFiles([files], text: "QR코드 공유", subject: "QR코드 공유");
      } else {
        throw Exception("이미지 다운로드 실패");
      }
    } catch (e) {
      loggerNoStack.w(e);
      showToast(
        context,
        "이미지 공유에 실패했습니다",
        PopupToastType.normal,
      );
    }
  }

  Future<MyInfoModel?> getMyInfo() async {
    try {
      final response = await ref.read(memberRepositoryProvider).getMyInfo();
      return response.data!;
    } on DioException catch (e) {
      print("내 정보 조회 에러 ${e.response!.data["message"]}");
      throw Exception(e.response!.data["message"]);
    }
  }

  Future<QrCodeModel?> fetchMyJoinInfo() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resp = await repository.getMyJoinInfo();
      return resp.data;
    } on DioException catch (e) {
      loggerNoStack.e("fetchMyInfo error : ${e.response!.data["message"]}");
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isAutoLogin(context, ref);
      });
      _initialized = true;
    }
    final toggleValue = ref.watch(toggleProvider);
    final nameValue = ref.watch(nameProvider);
    final emailValue = ref.watch(emailProvider);
    final isOnOff = ref.watch(switchProvider);

    List<ButtonToggleModel> buttonToggles = [
      ButtonToggleModel(0, "My"),
      ButtonToggleModel(1, "Join"),
    ];

    void onCopy(String value) {
      // 복사 기능 완료 후
      Clipboard.setData(ClipboardData(text: value));
      if (Platform.isIOS) {
        showToast(context, "복사되었습니다.", PopupToastType.normal, 70);
      }
    }

    void openLogoutPopup() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return PopupLogout();
        },
      );
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return DefaultLayout(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "내 정보",
            onBack: () async {
              context.pop();
            },
          ),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ButtonToggle(
                    type: ButtonToggleType.line,
                    onPress: (String value) {
                      ref.read(toggleProvider.notifier).state = value;
                    },
                    value: toggleValue,
                    tabList: buttonToggles,
                  ),
                ),
                Gap(16.0),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        if (toggleValue == "My")
                          FutureBuilder(
                            future: future,
                            builder: (BuildContext context, AsyncSnapshot<MyInfoModel?> snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Container();
                                // return Expanded(
                                //   child: LoadingRotate(),
                                // );
                              }
                              if (snapshot.hasError) {
                                return Expanded(
                                    child: Center(
                                        child: TextNotFound(value: '에러가 발생했습니다. 관리자에 문의 부탁드립니다.')));
                              }

                              return Column(
                                children: [
                                  Gap(5.0),
                                  DivideTitle(content: "My"),
                                  Gap(20.0),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: Column(
                                      children: [
                                        DescriptionLabel(
                                            content: snapshot.data!.name, labelText: "Name"),
                                        Gap(20.0),
                                        DescriptionLabel(
                                          content: snapshot.data!.mbti.toString() == "NONE"
                                              ? "선택안함"
                                              : snapshot.data!.mbti.toString(),
                                          labelText: "MBTI",
                                          onPress: () async {
                                            String? result = await context.pushNamed(
                                                moreMyInfoMbtiRouteName,
                                                pathParameters: {"mbti": snapshot.data!.mbti});
                                            if (result == "success") {
                                              setState(() {
                                                future = getMyInfo();
                                              });
                                            }
                                          },
                                          showArrow: true,
                                        ),
                                        Gap(20.0),
                                        DescriptionLabel(
                                          content: snapshot.data!.phoneNumber,
                                          labelText: "Phone",
                                          onPress: () {
                                            context.pushNamed(moreMyInfoContactRouteName);
                                          },
                                          showArrow: true,
                                        ),
                                        Gap(20.0),
                                        DescriptionLabel(
                                          content: snapshot.data!.nickName,
                                          labelText: "Stylist",
                                          showArrow: true,
                                          onPress: () async {
                                            final result = await context.pushNamed(
                                                moreMyInfoStylistRouteName,
                                                pathParameters: {
                                                  "stylistName": "${snapshot.data!.nickName}",
                                                });

                                            if (result == "success") {
                                              setState(() {
                                                future = getMyInfo();
                                              });
                                            }
                                          },
                                        ),
                                        Gap(20.0),
                                        snapshot.data?.accountNumber == null
                                            ? DescriptionLabel(
                                                content: "계좌번호를 등록해주세요.",
                                                labelText: "Account",
                                                showArrow: true,
                                                color: grey600,
                                                onPress: () async {
                                                  loggerNoStack.f(
                                                      "bankName :: ${snapshot.data!.accountNumber}");
                                                  final result = await context.pushNamed(
                                                      moreMyInfoBankAccountRouteName,
                                                      queryParameters: {
                                                        "bankName": snapshot.data!.bankName,
                                                        "accountNumber":
                                                            snapshot.data!.accountNumber,
                                                        "accountHolder":
                                                            snapshot.data!.accountHolder,
                                                      });
                                                  loggerNoStack.f("result :: $result");

                                                  if (result == "success") {
                                                    setState(() {
                                                      future = getMyInfo();
                                                    });
                                                  }
                                                },
                                              )
                                            : DescriptionLabel(
                                                content: "${snapshot.data!.bankName}" +
                                                    " ${snapshot.data!.accountHolder}\n${snapshot.data!.accountNumber}",
                                                labelText: "Account",
                                                showArrow: true,
                                                onPress: () async {
                                                  loggerNoStack.f(
                                                      "bankName :: ${snapshot.data!.accountNumber}");
                                                  final result = await context.pushNamed(
                                                    moreMyInfoBankAccountRouteName,
                                                    queryParameters: {
                                                      "bankName": snapshot.data!.bankName,
                                                      "accountNumber": snapshot.data!.accountNumber,
                                                      "accountHolder": snapshot.data!.accountHolder,
                                                    },
                                                  );

                                                  loggerNoStack.f("result :: $result");
                                                  if (result == "success") {
                                                    setState(() {
                                                      future = getMyInfo();
                                                    });
                                                  }
                                                },
                                              ),
                                        Gap(20.0),
                                        DescriptionLabel(
                                          content: "비밀번호 변경",
                                          labelText: "password",
                                          showArrow: true,
                                          color: grey600,
                                          onPress: () {
                                            context.pushNamed(moreSecurityPasswordRouteName);
                                          },
                                        ),
                                        Gap(20.0),
                                        DescriptionLabel(
                                          content: snapshot.data!.email,
                                          labelText: "Email ID",
                                          showArrow: true,
                                          onPress: () {
                                            context.pushNamed(withdrawalFirstName, pathParameters: {
                                              "email": snapshot.data?.email ?? "",
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Gap(20.0),
                                  const DivideTitle(
                                    content: "Zimusa",
                                    isIconShow: false,
                                  ),
                                  const Gap(20.0),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: snapshot.data?.zimusaId == null
                                        ? DescriptionLabel(
                                            labelText: "Zimusa ID",
                                            content: "연동된 지무사 계정 정보가 없어요.",
                                            showArrow: false,
                                            color: grey600,
                                            onPress: () async {
                                              // …기존 onPress 로직…
                                            },
                                          )
                                        : DescriptionLabel(
                                            labelText: "Zimusa ID",
                                            content: "${snapshot.data!.zimusaId}",
                                            showArrow: true,
                                            onPress: () async {
                                              // …기존 onPress 로직…
                                              context.pushNamed(
                                                moreMyInfoZimusaIDRouteName,
                                              );
                                            },
                                          ),
                                  ),

                                  const Gap(20.0),
                                  const DivideTitle(
                                    content: "Ultra reward",
                                    isIconShow: true,
                                  ),
                                  const Gap(20.0),
                                  // Ultra reward 섹션 - 조건부 렌더링 추가
                                  if (userUltraFarmHistoryInfo != null &&
                                      userUltraFarmHistoryInfo!.isCompleted)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          DescriptionLabel(
                                            content: userUltraFarmHistoryInfo!.ultraFarmId ?? "없음",
                                            labelText: "Ultra ID",
                                          ),
                                          Gap(20.0),
                                          DescriptionLabel(
                                            content: userUltraFarmHistoryInfo!
                                                        .residentRegistrationFirstNumber +
                                                    "-*******" ??
                                                "",
                                            labelText: "Security",
                                          ),
                                          Gap(20.0),
                                          DescriptionLabel(
                                            content: "${userUltraFarmHistoryInfo!.bankName} " +
                                                "${userUltraFarmHistoryInfo!.accountHolder}" +
                                                "\n${userUltraFarmHistoryInfo!.accountNumber}",
                                            labelText: "Account",
                                          ),
                                          Gap(33.0),
                                        ],
                                      ),
                                    )
                                  else
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                      child: Column(
                                        children: [
                                          DescriptionLabel(
                                            color: grey600,
                                            content: "등록된 울트라팜 계정 정보가 없어요.",
                                            labelText: "Ultra ID",
                                          ),
                                          const Gap(20.0),
                                          DescriptionLabel(
                                            color: grey600,
                                            content: "등록된 개인 정보가 없어요.",
                                            labelText: "Security",
                                          ),
                                          Gap(20.0),
                                          DescriptionLabel(
                                            color: grey600,
                                            content: "등록된 계좌 정보가 없어요.",
                                            labelText: "Account",
                                          ),
                                          const Gap(33.0),
                                        ],
                                      ),
                                    ),

                                  DivideTitle(
                                    content: "Login",
                                  ),
                                  const Gap(13.0),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "자동로그인 설정",
                                          style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body3),
                                        ),
                                        ButtonSwitch(
                                          isOnoff: isOnOff,
                                          onPress: (bool isBool) async {
                                            // 상태 업데이트
                                            ref.read(switchProvider.notifier).state = isBool;

                                            // SharedPreferences에 저장
                                            SharedPreferences prefs =
                                                await SharedPreferences.getInstance();
                                            prefs.setBool(AUTO_LOGIN_KEY, isBool);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Gap(50.0),
                                  ButtonText(
                                    title: "로그아웃",
                                    onPress: openLogoutPopup,
                                  ),
                                  const Gap(50.0),
                                ],
                              );
                            },
                          ),
                        if (toggleValue == "Join")
                          FutureBuilder<QrCodeModel?>(
                            future: fetchMyJoinInfo(),
                            builder: (BuildContext context, AsyncSnapshot<QrCodeModel?> snapshot) {
                              print("snapshot.connectionState : ${snapshot.connectionState}");

                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Container();
                              }

                              if (!snapshot.hasData) {
                                return SizedBox(
                                    height: 500,
                                    child: Center(
                                        child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다.")));
                              }
                              return Column(
                                children: [
                                  Gap(50.0),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 52.0),
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20.0),
                                        border: Border.all(
                                            color: mode == ThemeMode.dark
                                                ? Colors.transparent
                                                : grey800),
                                      ),
                                      child: Column(
                                        children: [
                                          Gap(68.0),
                                          Center(
                                            child: Text(
                                              nameValue,
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.head2, Colors.black),
                                            ),
                                          ),
                                          Center(
                                            child: Text(
                                              emailValue,
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.head2, Colors.black),
                                            ),
                                          ),
                                          Gap(20.0),
                                          Container(
                                            width: MediaQuery.of(context).size.width,
                                            height: 200.0,
                                            color: Colors.white,
                                            alignment: Alignment.center,
                                            child: Image.network(snapshot.data!.path!),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                snapshot.data!.encryptOwnerId.toString(),
                                                style: PlandarTextStyles.getTextStyle(
                                                    PlandarTextStyle.body9, Color(0xff2f2f2f)),
                                              ),
                                              ButtonRound(
                                                title: "복사",
                                                onPress: () async {
                                                  onCopy(
                                                    snapshot.data!.encryptOwnerId.toString(),
                                                  );
                                                  // await shareImage(snapshot.data!.path!);
                                                },
                                              ),
                                            ],
                                          ),
                                          const Gap(30.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Gap(27.0),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: () async {
                                          loggerNoStack.i("공유 버튼 클릭");
                                          await shareImage(snapshot.data!.path!);
                                        },
                                        child: Semantics(
                                          label: "QR코드 공유",
                                          child: Container(
                                            width: 44,
                                            height: 44,
                                            child: SvgPicture.asset(
                                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/share_default.svg',
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Gap(6.0),
                                      GestureDetector(
                                        onTap: () async {
                                          loggerNoStack.i("다운로드 버튼 클릭");
                                          await downloadAndShareImage(snapshot.data!.path!);
                                        },
                                        child: Semantics(
                                          label: "다운로드",
                                          child: SvgPicture.asset(
                                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/download_default.svg',
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const Gap(38.5),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height: 1.0,
                                      color: grey400,
                                    ),
                                  ),
                                  const Gap(27.5),
                                  Text(
                                    "지점 등록을 위해 QR 코드를"
                                    "\n매장 대표자에게 공유해주세요.",
                                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4),
                                  ),
                                  const SizedBox(height: 50.0), // 이 부분을 추가하여 하단에 여백을 추가
                                ],
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> isAutoLogin(BuildContext context, WidgetRef ref) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? isAutoEnabled = prefs.getBool(AUTO_LOGIN_KEY);
    print("오토로그인 상태를 알려줘바");
    print(isAutoEnabled);
    if (isAutoEnabled != null) {
      ref.read(switchProvider.notifier).state = isAutoEnabled;
    }
  }
}
