import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input_with_button.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/phone_certification/repository/phone_certification_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';

final dio = Dio();

class MoreMyInfoContactScreen extends ConsumerStatefulWidget {
  const MoreMyInfoContactScreen({super.key});

  @override
  _MoreMyInfoContactScreenState createState() => _MoreMyInfoContactScreenState();
}

class _MoreMyInfoContactScreenState extends ConsumerState<MoreMyInfoContactScreen> {
  String phone = ""; // 폰 번호 값
  String authNumber = ""; // 인증번호 값
  String certErrorText = ""; // 에러 메시지
  bool btnPhoneCert = false; // 버튼 상태값 조절
  bool authConfirm = false; // 인증 완료 체크
  bool btnAuth = false;
  bool isFindIdBtnAtuhClicked = false;
  // bool isAuthSuccess = false; // 인증 성공 여부
  CertificationErrorType errorType = CertificationErrorType.IDLE;
  TxtAuthError authErrorText = TxtAuthError.IDLE; // 인증번호 경고메시지 상태 채크

  bool checkConditions() {
    // 모든 필드가 비어있지 않은지 확인합니다.
    final allFieldsFilled = phone.isNotEmpty && authNumber.isNotEmpty && authConfirm == true;
    return allFieldsFilled;
  }

  void showAuthFailCountDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return PopupBasic(
            title: "인증 실패",
            content: "인증 요청 제한 횟수를 초과하였습니다.\n본사로 문의 부탁드립니다.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              Navigator.pop(context);
            },
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<TimerCountState>(timerProvider, (previous, next) {
      if (next == TimerCountState.TIMEOVER) {
        setState(() {
          certErrorText = '유효시간이 만료되었습니다.';
        });
      }
    });

    void initEverything() {
      ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
      ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
      ref.read(phoneProvider.notifier).state = "";

      // 버튼 상태값 조절
      ref.read(btnPhoneCertificationProvider.notifier).state = false;
      setState(() {
        btnAuth = false;
        isFindIdBtnAtuhClicked = false;
        // isAuthSuccess = true;
        errorType = CertificationErrorType.IDLE;
      });
      getCertificationErrorType(CertificationErrorType.IDLE);
    }

    Future<bool> onWillPop() async {
      initEverything();
      return true; // true를 반환하여 pop이 이루어지게 합니다.
    }

    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        appBar: Header(
          type: HeaderType.cancel_center_title_save,
          title: "연락처 수정하기",
          onBack: () {
            initEverything();
            context.pop();
          },
          disabled: !checkConditions(),
          onConfirm: () async {
            dio.interceptors.add(CustomInterceptor(storage: storage));
            final repository = MemberRepository(
              dio,
              baseUrl: BaseUrlConstants.baseUrl,
            );
            try {
              await repository.updateMyPhone(phoneNumber: phone);
              showToast(
                context,
                "연락처가 성공적으로 수정되었습니다.",
                PopupToastType.normal,
              );
              initEverything(); // 여기서도 초기화
              context.pop();
            } catch (e) {
              setState(() {
                certErrorText = "이미 등록된 전화번호 입니다.";
              });
            }
          },
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Gap(7.0),
                        InputWithButton(
                          hintText: "휴대폰 번호를 입력해 주세요.",
                          value: phone,
                          keyboardType: TextInputType.number,
                          buttonText: "인증 요청",
                          onChange: (String value) {
                            var isPhoneNumberValid = TextUtils.phoneNumberCheck(value);
                            setState(() {
                              phone = value;
                              certErrorText = "";
                              btnPhoneCert = isPhoneNumberValid;
                            });
                          },
                          onPress: () async {
                            dio.interceptors.add(CustomInterceptor(storage: storage));
                            try {
                              final repository = PhoneCertificationRepository(
                                dio,
                                baseUrl: BaseUrlConstants.baseUrl,
                              );
                              final resp = await repository.sendModifyPhoneVerification(
                                phoneNumber: phone,
                              );

                              if (resp.code == "S200") {
                                ref.read(timerProvider.notifier).state = TimerCountState.START;
                                if (ref.read(timerProvider.notifier).state ==
                                    TimerCountState.START) {
                                  ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
                                }

                                setState(() {
                                  certErrorText = "";
                                  btnAuth = !btnAuth;
                                  isFindIdBtnAtuhClicked = true;
                                });

                                showToast(
                                  context,
                                  "입력하신 전화번호로 인증번호가 발송되었습니다.",
                                  PopupToastType.normal,
                                );
                              }
                            } on DioException catch (e) {
                              loggerNoStack.w(e.message);
                              loggerNoStack.w(e.response!.data);
                              ErrorResponse errorResponse =
                                  ErrorResponse.fromJson(e.response?.data);
                              switch (errorResponse.code) {
                                // case "M024":
                                //   ref.read(certificationErrorTextProvider.notifier).state =
                                //       '휴대폰 번호를 다시 한번 확인해 주세요.';
                                //   ref.read(isAuthSuccessProvider.notifier).state = false;
                                //   break;
                                default:
                                  break;
                              }
                            }
                          },
                          isError: false,
                          errorText: "",
                          disabled: !btnPhoneCert,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(11),
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                            FilteringTextInputFormatter.digitsOnly,
                          ],

                          // timerStart: true,
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InputWithButton(
                          type: InputWithButtonType.time,
                          keyboardType: TextInputType.number,
                          hintText: "인증번호를 입력해 주세요.",
                          value: authNumber,
                          buttonText: getBtnAuthType(ref.watch(btnAuthTypeProvider)),
                          isError:
                              certErrorText.isNotEmpty || errorType != CertificationErrorType.IDLE,
                          errorText: certErrorText.isNotEmpty
                              ? certErrorText
                              : getCertificationErrorType(errorType),
                          disabled: authNumber.length == 6 ? false : true,
                          completed: ref.watch(btnConfrimProvider),
                          readOnly: ref.watch(btnConfrimProvider),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(6),
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChange: (String value) {
                            setState(() {
                              authNumber = value;
                            });
                          },
                          onPress: () async {
                            try {
                              final repository = PhoneCertificationRepository(
                                dio,
                                baseUrl: BaseUrlConstants.baseUrl,
                              );
                              final resp = await repository.checkPhoneVerification(
                                phoneNumber: phone,
                                certificationNumber: int.parse(authNumber),
                              );
                              if (resp.code == "S200") {
                                ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
                                ref.read(btnAuthTypeProvider.notifier).state =
                                    BtnAuthType.BTN_CONFIRM_COMPLETE;
                                setState(() {
                                  authConfirm = true;
                                  isFindIdBtnAtuhClicked = false;
                                  // isAuthSuccess = true;
                                  errorType = CertificationErrorType.IDLE;
                                });
                              } else {
                                setState(() {
                                  certErrorText = getCertificationErrorType(errorType);
                                });
                              }
                            } on DioException catch (e) {
                              loggerNoStack.w("e.message : ${e.message}");
                              loggerNoStack.w("e.response!.data : ${e.response!.data}");
                              ErrorResponse errorResponse =
                                  ErrorResponse.fromJson(e.response?.data);
                              switch (errorResponse.code) {
                                case "M006":
                                  setState(() {
                                    errorType = CertificationErrorType.PHONE_NUMBER_NOT_MATCH;
                                  });
                                  break;
                                case "M007":
                                  setState(() {
                                    errorType = CertificationErrorType.TIMEOVER;
                                  });
                                  break;
                                case "M015":
                                  showAuthFailCountDialog(context);
                                  break;
                                default:
                                  break;
                              }
                            }
                          },
                        ),
                        Gap(7.0),
                      ],
                    ),
                    Visibility(
                      visible: isFindIdBtnAtuhClicked,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("인증번호가 도착하지 않았을 경우",
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300)),
                          Text("인증 요청 버튼을 다시 한번 눌러주세요.",
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300))
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String getBtnAuthType(BtnAuthType btnAuthType) {
    switch (btnAuthType) {
      case BtnAuthType.BTN_CONFIRM_COMPLETE:
        Future.delayed(Duration.zero, () {
          loggerNoStack.i("버튼 컨펌 완료");
          ref.read(btnConfrimProvider.notifier).state = true;
        });
        return "인증 완료";
      case BtnAuthType.IDLE:
        Future.delayed(Duration.zero, () {
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 확인";
      default:
        Future.delayed(Duration.zero, () {
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 확인";
    }
  }

  String getCertificationErrorType(CertificationErrorType certificationErrorType) {
    switch (certificationErrorType) {
      case CertificationErrorType.TIMEOVER:
        return "유효시간이 만료되었습니다.";
      case CertificationErrorType.PHONE_NUMBER_NOT_MATCH:
        return "번호가 일치하지 않습니다";
      case CertificationErrorType.IDLE:
        Future(() {
          // ref.read(isAuthSuccessProvider.notifier).state = true;
          // setState(() {
          //   isAuthSuccess = true;
          // });
        });
        return "";
      default:
        Future(() {
          // ref.read(isAuthSuccessProvider.notifier).state = true;
          // setState(() {
          //   isAuthSuccess = true;
          // });
        });
        return "";
    }
  }
}
