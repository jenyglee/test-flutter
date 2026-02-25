import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_with_button.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
import 'package:plandar/member/view/signup/provider/auth_number.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/phone_certification/repository/phone_certification_repository.dart';
import 'package:plandar/common/layout/default_layout.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';

final dio = Dio();
final phoneProvider = StateProvider<String>((ref) => "");
// final authNumberProvider = StateProvider<String>((ref) => "");
final isFindIdBtnAtuhClickedProvider = StateProvider<bool>((ref) => false);

// 버튼 상태값 조절
final btnPhoneCertificationProvider = StateProvider<bool>((ref) => false);
final btnAuthProvider = StateProvider<bool>((ref) => false);

// 인증 성공여부 체크
final isAuthSuccessProvider = StateProvider<bool>((ref) => false);

// 인증 완료 체크
final authConfirmProvider = StateProvider<bool>((ref) => false);

// 에러 메시지 관리
final certificationErrorTextProvider = StateProvider<String>((ref) => "");
final certificationErrorTypeProvider =
    StateProvider<CertificationErrorType>((ref) => CertificationErrorType.IDLE);

final isErrorPhoneProvider = StateProvider<bool>((ref) => false);

// 버튼 다음 활성화
final btnFindIdNextProvider = StateProvider<bool>((ref) {
  // 모든 필드를 읽어옵니다.
  final phone = ref.watch(phoneProvider);
  final authNumber = ref.watch(authNumberProvider);
  final authConfirm = ref.watch(authConfirmProvider);

  // 모든 필드가 비어있지 않은지 확인합니다.
  final allFieldsFilled = phone.isNotEmpty && authNumber.isNotEmpty && authConfirm == true;
  return allFieldsFilled;
});

class FindIdScreen extends ConsumerStatefulWidget {
  const FindIdScreen({super.key});

  @override
  _FindIdScreen createState() => _FindIdScreen();
}

class _FindIdScreen extends ConsumerState<FindIdScreen> {
  bool isLoading = false;

  void initEverything() {
    ref.read(isFindIdBtnAtuhClickedProvider.notifier).state = false;
    ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(isAuthSuccessProvider.notifier).state = true;
    ref.read(phoneProvider.notifier).state = "";
    ref.read(authNumberProvider.notifier).state = "";
    ref.read(authConfirmProvider.notifier).state = false;
    ref.read(certificationErrorTextProvider.notifier).state = "";
    ref.read(certificationErrorTypeProvider.notifier).state = CertificationErrorType.IDLE;
    ref.read(isErrorPhoneProvider.notifier).state = false;

    // 버튼 상태값 조절
    ref.read(btnPhoneCertificationProvider.notifier).state = false;
    ref.read(btnAuthProvider.notifier).state = false;
    ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
    ref.read(isSendProvider.notifier).state = false;
    ref.read(isEmailCertifiedProvider.notifier).state = false;
    ref.read(isEnableInputCertificationNumberProvider.notifier).state = false;
    ref.read(isEnableInputEmailProvider.notifier).state = true;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initEverything();
    });
  }

  @override
  Widget build(BuildContext context) {
    final String phone = ref.watch(phoneProvider);
    final String authNumber = ref.watch(authNumberProvider);
    final bool isErrorPhone = ref.watch(isErrorPhoneProvider);

    // 버튼 상태관리
    final bool btnPhoneCertification = ref.watch(btnPhoneCertificationProvider);
    final bool btnAuth = ref.watch(btnAuthProvider);
    final bool btnFindIdNext = ref.watch(btnFindIdNextProvider);

    // 인증 성공여부 상태관리
    final bool isAuthSuccess = ref.watch(isAuthSuccessProvider);

    // 에러 메시지 관리
    final String certificationErrorText = ref.watch(certificationErrorTextProvider);

    ref.listen<TimerCountState>(timerProvider, (previous, next) {
      if (next == TimerCountState.TIMEOVER) {
        ref.read(certificationErrorTextProvider.notifier).state = '유효시간이 만료되었습니다.';
        ref.read(certificationErrorTypeProvider.notifier).state = CertificationErrorType.TIMEOVER;
        ref.read(isAuthSuccessProvider.notifier).state = false;
      }
    });

    void onLoading() async {
      setState(() {
        isLoading = true;
      });
      await Future.delayed(const Duration(milliseconds: 700));
      setState(() {
        isLoading = false;
      });
    }

    return WillPopScope(
      onWillPop: () async {
        initEverything();
        context.pop();
        return Future.value(true);
      },
      child: DefaultLayout(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "아이디 찾기",
          onBack: () async {
            initEverything();
            context.pop();
          },
        ),
        child: SafeArea(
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
                            ref.read(phoneProvider.notifier).state = value;
                            ref.read(btnPhoneCertificationProvider.notifier).state =
                                isPhoneNumberValid;
                            ref.read(certificationErrorTextProvider.notifier).state = "";
                            ref.read(certificationErrorTypeProvider.notifier).state =
                                CertificationErrorType.IDLE;
                          },
                          onPress: () async {
                            if (isLoading) return;
                            onLoading();
                            try {
                              final repository = PhoneCertificationRepository(
                                dio,
                                baseUrl: BaseUrlConstants.baseUrl,
                              );
                              final resp = await repository.sendPhoneVerification(
                                phoneNumber: phone,
                              );

                              if (resp.code == "S200") {
                                ref.read(timerProvider.notifier).state = TimerCountState.START;
                                if (ref.read(timerProvider.notifier).state ==
                                    TimerCountState.START) {
                                  ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
                                }
                                ref.read(btnAuthProvider.notifier).state = !btnAuth;
                                ref.read(isFindIdBtnAtuhClickedProvider.notifier).state = true;
                                ref.read(certificationErrorTextProvider.notifier).state = "";
                                ref.read(isErrorPhoneProvider.notifier).state = false;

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
                                case "M024":
                                  ref.read(isErrorPhoneProvider.notifier).state = true;
                                  ref.read(certificationErrorTypeProvider.notifier).state =
                                      CertificationErrorType.IDLE;
                                  ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
                                  ref.read(isFindIdBtnAtuhClickedProvider.notifier).state = false;
                                  break;
                                case "M028":
                                  // "존재하지 않은 전화번호 입니다. 확인 후 다시 해주세요."
                                  ref.read(isErrorPhoneProvider.notifier).state = true;
                                  ref.read(certificationErrorTypeProvider.notifier).state =
                                      CertificationErrorType.IDLE;
                                  ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
                                  ref.read(isFindIdBtnAtuhClickedProvider.notifier).state = false;
                                  break;
                                default:
                                  break;
                              }
                            }
                          },
                          isError: isErrorPhone,
                          errorText: "휴대폰 번호를 다시 한번 확인해 주세요.",
                          disabled: !btnPhoneCertification,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(11),
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          isLoading: isLoading,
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
                          isError: certificationErrorText.isNotEmpty,
                          errorText: certificationErrorText,
                          disabled: authNumber.length == 6 ? false : true,
                          completed: ref.watch(btnConfrimProvider),
                          readOnly: ref.watch(btnConfrimProvider),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(6),
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChange: (String value) {
                            ref.read(authNumberProvider.notifier).state = value;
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
                                ref.read(certificationErrorTextProvider.notifier).state = "";
                                ref.read(isAuthSuccessProvider.notifier).state = true;
                                ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
                                ref.read(btnAuthTypeProvider.notifier).state =
                                    BtnAuthType.BTN_CONFIRM_COMPLETE;
                                ref.read(isFindIdBtnAtuhClickedProvider.notifier).state = false;
                                ref.read(authConfirmProvider.notifier).state = true;
                                ref.read(certificationErrorTypeProvider.notifier).state =
                                    CertificationErrorType.IDLE;
                              } else {
                                ref.read(isAuthSuccessProvider.notifier).state = false;
                                ref.read(certificationErrorTextProvider.notifier).state =
                                    getCertificationErrorType(
                                        ref.watch(certificationErrorTypeProvider));
                              }
                            } on DioException catch (e) {
                              loggerNoStack.w(e.message);
                              loggerNoStack.w(e.response!.data);
                              ErrorResponse errorResponse =
                                  ErrorResponse.fromJson(e.response?.data);
                              switch (errorResponse.code) {
                                case "M006":
                                  ref.read(certificationErrorTypeProvider.notifier).state =
                                      CertificationErrorType.PHONE_NUMBER_NOT_MATCH;
                                  ref.read(certificationErrorTextProvider.notifier).state =
                                      '인증 번호가 일치하지 않습니다.';
                                  break;
                                case "M007":
                                  ref.read(certificationErrorTypeProvider.notifier).state =
                                      CertificationErrorType.TIMEOVER;
                                  break;
                                default:
                                  ref.read(certificationErrorTextProvider.notifier).state = '';
                                  break;
                              }
                            }
                          },
                        ),
                        Gap(7.0),
                      ],
                    ),
                    Visibility(
                      visible: ref.watch(isFindIdBtnAtuhClickedProvider),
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
                Padding(
                  padding: const EdgeInsets.only(bottom: 30.0),
                  child: ButtonContainer(
                    title: "다음",
                    disabled: !btnFindIdNext,
                    onPress: () async {
                      loggerNoStack.i(phone);
                      try {
                        final repository = MemberRepository(
                          dio,
                          baseUrl: BaseUrlConstants.baseUrl,
                        );
                        final resp = await repository.findID(phoneNumber: phone);

                        if (resp.code == "S200") {
                          initEverything();
                          final email = resp.data?.email;
                          context.pushReplacementNamed(findIdCompleteRouteName, extra: email);
                        } else {
                          logger.d("인증번호 확인 응답값 : ${resp.code} // ${resp.message} // ${resp.data}");
                        }
                      } on DioException catch (e) {
                        loggerNoStack.w(e.message);
                        loggerNoStack.w(e.response!.data);
                        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
                        switch (errorResponse.code) {
                          // 인증번호가 일치하지 않는 경우
                          case "C003":
                            loggerNoStack.i("인증번호 일치 안함");
                            break;
                        }
                      }
                    },
                  ),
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
          ref.read(isAuthSuccessProvider.notifier).state = true;
        });
        return "";
      default:
        Future(() {
          ref.read(isAuthSuccessProvider.notifier).state = true;
        });
        return "";
    }
  }
}
