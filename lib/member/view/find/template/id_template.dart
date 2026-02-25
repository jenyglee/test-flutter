import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/localization.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input_with_inside_button.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
import 'package:plandar/member/view/signup/component/phone_input_with_certification.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/phone_certification/repository/phone_certification_repository.dart';

import '../../../../common/components/input/input.dart';
import '../../../../common/const/router.dart';
import '../../../repository/member_repository.dart';
import '../../signup/provider/reset_state.dart';

// btnFindIdNextProvider: 전화번호, 인증번호, 인증 성공 여부에 따라 다음 버튼 활성화 여부 결정
final btnFindIdNextProvider = StateProvider<bool>((ref) {
  final phone = ref.watch(phoneProvider);
  final authNumber = ref.watch(phoneAuthNumberProvider);
  final isPhoneCertified = ref.watch(isPhoneCertifiedProvider);
  return phone.isNotEmpty && authNumber.length == 6 && isPhoneCertified;
});

class PhoneAuthNumberNotifier extends StateNotifier<String> {
  PhoneAuthNumberNotifier() : super('');

  void updatePhoneAuthNumber(String value) {
    state = value;
  }
}

class PhoneInputWithCertification extends ConsumerStatefulWidget {
  const PhoneInputWithCertification({
    super.key,
  });

  @override
  ConsumerState<PhoneInputWithCertification> createState() => _PhoneInputWithCertificationState();
}

class _PhoneInputWithCertificationState extends ConsumerState<PhoneInputWithCertification> {
  bool isLoadingPhoneCert = false;
  bool isLoadingPhoneCertConfirm = false;

  final Dio dio = Dio();

  // 인증 요청 딜레이 처리
  Future<void> onLoadingPhoneCert() async {
    setState(() {
      isLoadingPhoneCert = true;
    });
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      isLoadingPhoneCert = false;
    });
  }

  // 인증 확인 딜레이 처리
  Future<void> onLoadingPhoneCertConfirm() async {
    setState(() {
      isLoadingPhoneCertConfirm = true;
    });
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      isLoadingPhoneCertConfirm = false;
    });
  }

  // 버튼 텍스트를 상태에 따라 반환
  String getBtnAuthType(BtnAuthType btnAuthType) {
    switch (btnAuthType) {
      case BtnAuthType.BTN_CONFIRM_COMPLETE:
        Future.delayed(Duration.zero, () {
          ref.read(btnConfrimProvider.notifier).state = true;
        });
        return "인증 완료";
      case BtnAuthType.IDLE:
        Future.delayed(Duration.zero, () {
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 요청";
      default:
        Future.delayed(Duration.zero, () {
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 요청";
    }
  }

  Future<void> onSendPhone() async {
    loggerNoStack.d("onSendPhone: 문자메시지 전송");
    if (isLoadingPhoneCert) return;
    await onLoadingPhoneCert();

    final _phoneNumber = ref.read(phoneProvider.notifier).state;
    final repository = PhoneCertificationRepository(
      dio,
      baseUrl: BaseUrlConstants.baseUrl,
    );
    loggerNoStack.d("전화번호: $_phoneNumber");

    try {
      final resp = await repository.sendPhoneVerification(
        phoneNumber: _phoneNumber,
      );
      if (resp.code == "S200") {
        // 타이머 시작 및 재시작 처리
        loggerNoStack.d("인증번호 발송 성공");
        ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = true;
        ref.read(isSendPhoneProvider.notifier).state = true;
        loggerNoStack.d("타이머 시작");
        ref.read(timerProvider.notifier).state = TimerCountState.START;
        if (ref.read(timerProvider.notifier).state == TimerCountState.START) {
          ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
        }
        ref.read(authNumberErrorMessage.notifier).state = "";
        ref.read(isBtnAtuhClickedProvider.notifier).state = true;
        ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
        ref.read(btnConfrimProvider.notifier).state = false;
        getBtnAuthType(BtnAuthType.IDLE);
        showToast(
          context,
          'verification_code_sent'.i18n(),
          PopupToastType.normal,
        );
      }
    } on DioException catch (e) {
      final errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.e("인증번호 발송 오류 발생: ${errorResponse.code}");
      loggerNoStack.e("인증번호 발송 오류 발생: ${errorResponse.message}");
      switch (errorResponse.code) {
        case "M015":
          loggerNoStack.w("M015 오류 발생");
          showAuthFailCountDialog(context);
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(btnAuthProvider.notifier).state = false;
          ref.read(btnPhoneCertificationProvider.notifier).state = false;
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
          ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
          break;
        case "M024":
          loggerNoStack.w("M024 오류 발생");
          ref.read(authNumberErrorMessage.notifier).state = errorResponse.message;
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(btnAuthProvider.notifier).state = false;
          ref.read(btnPhoneCertificationProvider.notifier).state = false;
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
          ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
          break;
        case "M028":
          loggerNoStack.w("M028 오류 발생");
          ref.read(authNumberErrorMessage.notifier).state = errorResponse.message;
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(btnAuthProvider.notifier).state = false;
          ref.read(btnPhoneCertificationProvider.notifier).state = false;
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
          ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
          break;
        default:
          break;
      }
    }
  }

  Future<void> onConfirm() async {
    loggerNoStack.d("onConfirm: 인증번호 확인");
    if (isLoadingPhoneCertConfirm) return;

    ref.read(isBtnAtuhClickedProvider.notifier).update((state) => false);

    final _phoneNumber = ref.read(phoneProvider.notifier).state;
    final _certificationNumber = ref.read(phoneAuthNumberProvider.notifier).state;

    try {
      final repository = PhoneCertificationRepository(
        dio,
        baseUrl: BaseUrlConstants.baseUrl,
      );
      final resp = await repository.checkPhoneVerification(
        phoneNumber: _phoneNumber.toString(),
        certificationNumber: int.parse(_certificationNumber),
      );
      switch (resp.code) {
        case "S200":
          ref.read(txtPhoneSignupErrorProvider.notifier).state = TxtPhoneSignupError.IDLE;
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.BTN_CONFIRM_COMPLETE;
          ref.read(isErrorTextAuthStateProvider.notifier).state = false;
          ref.read(isPhoneCertifiedProvider.notifier).state = true;
          ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = false;
          break;
        default:
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
      }
    } on DioException catch (e) {
      final errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.e("인증번호 확인 오류 발생: ${errorResponse.code}");
      loggerNoStack.e("인증번호 확인 오류 발생: ${errorResponse.message}");

      switch (errorResponse.code) {
        case "M006":
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.INCORRECT_NUMBER_TXT;
          ref.read(txtPhoneSignupErrorProvider.notifier).state =
              TxtPhoneSignupError.NOT_MATCH_CERTIFICATION_NUMBER;
          ref.read(isErrorTextAuthStateProvider.notifier).state = true;
          break;
        case "M007":
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.TIME_OVER_TXT;
          break;
        case "M015":
          showAuthFailCountDialog(context);
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(btnAuthProvider.notifier).state = false;
          ref.read(btnPhoneCertificationProvider.notifier).state = false;
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
          ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
          ref.read(isErrorTextAuthStateProvider.notifier).state = false;
          getBtnAuthType(BtnAuthType.IDLE);
          break;
        default:
          break;
      }
    }
  }

  void resetPhoneCertificationState(WidgetRef ref) {
    ref.read(phoneProvider.notifier).state = "";
    ref.read(phoneAuthNumberProvider.notifier).state = "";
    ref.read(isPhoneCertifiedProvider.notifier).state = false;
    ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = false;
    ref.read(isSendPhoneProvider.notifier).state = false;
    ref.read(authNumberErrorMessage.notifier).state = "";
    ref.read(btnPhoneCertificationProvider.notifier).state = false;
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(btnConfrimProvider.notifier).state = false;
    // 필요한 다른 provider도 여기서 초기화
  }

  @override
  Widget build(BuildContext context) {
    final phoneAuthNumber = ref.watch(phoneAuthNumberProvider);
    final isSendPhone = ref.watch(isSendPhoneProvider);
    final btnFindIdNext = ref.watch(btnFindIdNextProvider);

    ref.listen<String>(phoneAuthNumberProvider, (previous, next) {
      if (next.length == 6) {
        onConfirm();
        print('인증번호 6자리 입력됨');
      } else {
        ref.read(txtPhoneSignupErrorProvider.notifier).state = TxtPhoneSignupError.IDLE;
      }
    });

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 전화번호 입력란
          Column(
            children: [
              Input(
                readOnly: ref.watch(isPhoneCertifiedProvider),
                design: InputDesign.contain,
                hintText: "휴대폰 번호를 입력해 주세요.",
                value: ref.watch(phoneProvider),
                keyboardType: TextInputType.number,
                onChange: (String value) {
                  bool isValid = TextUtils.phoneNumberCheck(value);
                  ref.read(phoneProvider.notifier).state = value;
                  ref.read(authNumberErrorMessage.notifier).state = "";
                  print("입력된 전화번호: $value, 유효성: $isValid");
                  ref.read(btnPhoneCertificationProvider.notifier).state = isValid;
                },
                errorText: ref.watch(authNumberErrorMessage),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(11),
                  FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                isError: ref.watch(authNumberErrorMessage) != "",
              ),
              const Gap(7.0),
              // 인증번호 입력 및 인증 확인 버튼
              InputWithInsideButton(
                design: InputDesign.contain,
                type: InputWithInsideButtonType.time,
                readOnly: !ref.watch(isEnableInputCertificationPhoneNumberProvider),
                hintText: "인증번호를 입력해 주세요.",
                isCertified: ref.watch(isPhoneCertifiedProvider),
                keyboardType: TextInputType.number,
                value: phoneAuthNumber,
                reverseDesign: isSendPhone,
                buttonText: !isSendPhone ? "인증 요청" : "인증 재요청",
                inputFormatters: [
                  LengthLimitingTextInputFormatter(6),
                  FilteringTextInputFormatter.deny(RegExp(r'\s')),
                ],
                onChange: (value) =>
                    ref.read(phoneAuthNumberProvider.notifier).updatePhoneAuthNumber(value),
                onPress: onSendPhone,
                isError: ref.watch(txtPhoneSignupErrorProvider) != TxtPhoneSignupError.IDLE,
                errorText: getErrorPhoneText(ref.watch(txtPhoneSignupErrorProvider)),
                lineDisabled: ref.watch(txtPhoneSignupErrorProvider) != TxtPhoneSignupError.IDLE,
                disabled: !ref.watch(btnPhoneCertificationProvider),
                completed: ref.watch(btnConfrimProvider),
                isLoading: isLoadingPhoneCertConfirm,
                completeText: ref.watch(isPhoneCertifiedProvider) ? "인증이 완료되었습니다" : "",
              ),
            ],
          ),

          // 다음 버튼 (전화번호, 인증번호, 인증 성공 여부가 충족되어야 활성화)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(0.0),
              child: ButtonContainer(
                disabled: !ref.watch(btnFindIdNextProvider),
                title: "다음",
                onPress: () async {
                  final _phone = ref.read(phoneProvider.notifier).state;
                  try {
                    final repository = MemberRepository(
                      dio,
                      baseUrl: BaseUrlConstants.baseUrl,
                    );
                    final resp = await repository.findID(phoneNumber: _phone);
                    if (resp.code == "S200") {
                      final email = resp.data?.email;
                      Future.microtask(() {
                        ResetState.resetPhoneCertificationState(ref);
                        context.pushReplacementNamed(findIdCompleteRouteName, extra: email);
                      });
                    }
                  } on DioException catch (e) {
                    loggerNoStack.w(e.message);
                    loggerNoStack.w(e.response!.data);
                    final errorResponse = ErrorResponse.fromJson(e.response?.data);
                    if (errorResponse.code == "C003") {
                      loggerNoStack.i("인증번호 일치 안함");
                    }
                  }
                },
                bottomPadding: 15.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getErrorPhoneText(TxtPhoneSignupError error) {
    switch (error) {
      case TxtPhoneSignupError.NOT_MATCH_CERTIFICATION_NUMBER:
        return "인증 번호가 일치하지 않습니다.";
      case TxtPhoneSignupError.TIME_OVER:
        return "유효시간이 만료되었습니다.";
      case TxtPhoneSignupError.IDLE:
        return "";
      default:
        return "";
    }
  }
}
