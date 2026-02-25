import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/check_box_custom.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WithdrawalSecondScreen extends ConsumerStatefulWidget {
  const WithdrawalSecondScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WithdrawalSecondScreen();
}

class _WithdrawalSecondScreen extends ConsumerState<WithdrawalSecondScreen> {
  bool _isCheckBoxChecked = false;
  String _textFormFieldValue = "";

  void _toggleCheckBox(bool isChecked) {
    setState(() {
      _isCheckBoxChecked = isChecked;
    });
  }

  void _updateTextFormFieldValue(String value) {
    setState(() {
      _textFormFieldValue = value;
    });
  }

  bool get _isButtonEnabled {
    return _isCheckBoxChecked && _textFormFieldValue.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "회원 탈퇴",
            onBack: () async {
              context.pop();
            },
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(30.0),
                        Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: Text(
                            "정말 플랜더를 떠나시겠어요?",
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                          ),
                        ),
                        Gap(20.0),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Semantics(
                                label: "정보",
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg",
                                    fit: BoxFit.none,
                                  ),
                                ),
                              ),
                            ),
                            Gap(5.0),
                            Expanded(
                              child: Text(
                                "연동 중인 지점 정보를 더 이상 불러올 수 없어요!",
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.0),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Semantics(
                                label: "정보",
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg",
                                    fit: BoxFit.none,
                                  ),
                                ),
                              ),
                            ),
                            Gap(5.0),
                            Expanded(
                              child: Text(
                                "현재 등록된 스태프 회원과의 연동도 해지되며, 스태프 회원의 정보도 확인하실 수 없어요!",
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.0),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Semantics(
                                label: "정보",
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg",
                                    fit: BoxFit.none,
                                  ),
                                ),
                              ),
                            ),
                            Gap(5.0),
                            Expanded(
                              child: Text(
                                "모든 혜택 내용도 함께 사라져요. 사라진 혜택은 복구되지 않습니다.",
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.0),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Semantics(
                                label: "정보",
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg",
                                    fit: BoxFit.none,
                                  ),
                                ),
                              ),
                            ),
                            Gap(5.0),
                            Expanded(
                              child: Text(
                                "탈퇴일로부터 30일이 경과하면 모든 정보가 영구적으로 삭제되며, 이후에는 해당 정보를 복구할 수 없습니다.",
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.0),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CheckBoxCustom(
                            type: CheckBoxCustomType.small,
                            label: "유의사항을 확인하였으며 동의합니다.",
                            isChecked: _isCheckBoxChecked,
                            onCheck: (bool isChecked) {
                              print("isChecked 값 활성 시점 : $isChecked");
                              _toggleCheckBox(isChecked);
                            },
                          ),
                        ),
                        Gap(32),
                        Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: Text(
                            "회원 탈퇴 이유를 알려주세요.",
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                          ),
                        ),
                        Gap(16.0),
                        Container(
                          height: 150, // 높이를 150으로 설정
                          child: TextFormField(
                            maxLines: null, // Allows the field to expand to multiple lines
                            minLines: 6, // 최소 라인 수를 6으로 설정하여 더 넓은 영역 차지
                            autocorrect: false,
                            onChanged: _updateTextFormFieldValue,
                            decoration: InputDecoration(
                              hintText:
                                  "서비스 회원 탈퇴 사유에 대해 알려주세요.\n(예시. 서비스 사용 불편 등)\n회원님의 소중한 피드백을 담아\n더 나은 서비스로 보답 드리도록 하겠습니다.",
                              hintStyle:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                              filled: true,
                              fillColor: Colors.transparent,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide(color: grey600),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: BorderSide(color: grey600),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide: BorderSide(color: grey600),
                              ),
                            ),
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                            scrollPadding: EdgeInsets.all(20.0), // 스크롤 패딩 설정
                            cursorColor: white,
                          ),
                        ),
                        Gap(50),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 56.0),
                          child: ButtonContainer(
                            title: "탈퇴 하기",
                            onPress: _isButtonEnabled
                                ? () {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return PopupBasic(
                                          title: "회원 탈퇴 완료",
                                          content: "관리자가 연결된 정보 검토 후\n 계정 삭제 처리됩니다.",
                                          buttonTextFirst: "확인",
                                          onPressFirst: () async {
                                            onWithDrawal();
                                          },
                                        );
                                      },
                                    );
                                  }
                                : () {}, // 빈 함수로 처리하여 nullable 문제 해결
                            disabled: !_isButtonEnabled,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void onWithDrawal() async {
    loggerNoStack.i("Tap onWithDrawal");
    loggerNoStack.i(_textFormFieldValue);
    // context.pop();
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.withdrawal(contents: _textFormFieldValue);
      if (response.code == "S200") {
        loggerNoStack.i("회원탈퇴 성공");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove(LOGIN_COMPLETE_KEY);
        prefs.remove(AUTO_LOGIN_KEY);
        storage.deleteAll();
        // ref.read(templateNumberProvider.notifier).state = 0;
        context.goNamed(loginRouteName);
      } else {
        loggerNoStack.i("회원탈퇴 성공22");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove(LOGIN_COMPLETE_KEY);
        prefs.remove(AUTO_LOGIN_KEY);
        storage.deleteAll();
        // ref.read(templateNumberProvider.notifier).state = 0;
        context.goNamed(loginRouteName);
        return;
      }
    } catch (e) {
      print("회원 탈퇴 에러 $e");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.remove(LOGIN_COMPLETE_KEY);
      prefs.remove(AUTO_LOGIN_KEY);
      storage.deleteAll();
      // ref.read(templateNumberProvider.notifier).state = 0;
      context.goNamed(loginRouteName);
      return;
    }
  }
}
