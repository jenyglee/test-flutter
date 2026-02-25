import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:localization/localization.dart';
import 'package:plandar/common/components/input/input_with_inside_button.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/phone_certification/repository/phone_certification_repository.dart';

import '../../../../common/components/input/input.dart';
import '../signup_second_info.dart';
import 'email_with_certfication.dart';

enum TxtPhoneSignupError {
  IDLE,
  NOT_MATCH_CERTIFICATION_NUMBER, // 시간 만료 UC : 유효시간이 만료되었습니다.
  TIME_OVER,
  // 없는 이메일
}

class PhoneAuthNumberNotifier extends StateNotifier<String> {
  PhoneAuthNumberNotifier() : super('');

  void updatePhoneAuthNumber(String value) {
    state = value;
  }
}

class PhoneInputWithCertification extends ConsumerStatefulWidget {
  final String phone;
  final bool btnPhoneCertification;
  final String authNumber;
  final bool textAuthState;

  const PhoneInputWithCertification({
    super.key,
    required this.phone,
    required this.btnPhoneCertification,
    required this.authNumber,
    required this.textAuthState,
  });

  @override
  ConsumerState<PhoneInputWithCertification> createState() => _PhoneInputWithCertificationState();
}

class _PhoneInputWithCertificationState extends ConsumerState<PhoneInputWithCertification> {
  bool isLoadingPhoneCert = false;
  bool isLoadingPhoneCertConfirm = false;

  final Dio dio = Dio();

  // 인증 확인 따닥방지
  Future<void> onLoadingPhoneCertConfirm() async {
    setState(() {
      isLoadingPhoneCertConfirm = true;
    });
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      isLoadingPhoneCertConfirm = false;
    });
  }

  Future<void> onSendPhone() async {
    loggerNoStack.d("onSendPhone 문자메시지 보냄");

    final _phoneNumber = ref.read(phoneProvider.notifier).state;
    final repository = PhoneCertificationRepository(
      dio,
      baseUrl: BaseUrlConstants.baseUrl,
    );

    try {
      final resp = await repository.signSendPhoneVerification(phoneNumber: _phoneNumber);
      if (resp.code == "S200") {
        // 타이머 시작 및 재시작 처리
        loggerNoStack.d("인증번호 발송 성공");
        ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = true;
        ref.read(isSendPhoneProvider.notifier).state = true;
        loggerNoStack.d("타이머 시작");
        loggerNoStack.f("${ref.read(timerProvider.notifier).state}");
        ref.read(timerProvider.notifier).state = TimerCountState.START;
        if (ref.read(timerProvider.notifier).state == TimerCountState.START) {
          ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
        }
        loggerNoStack.f("${ref.read(timerProvider.notifier).state}");
        ref.read(authNumberErrorMessage.notifier).state = "";
        ref.read(isBtnAtuhClickedProvider.notifier).state = true;
        ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
        ref.read(btnConfrimProvider.notifier).state = false;
        showToast(
          context,
          'verification_code_sent'.i18n(),
          PopupToastType.normal,
        );
      }
    } on DioException catch (e) {
      final errorResponse = ErrorResponse.fromJson(e.response?.data);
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
        default:
          break;
      }
    }
  }

  Future<void> onConfirm() async {
    loggerNoStack.d("onConfirm 인증번호 확인");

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
          break;
        default:
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final phoneAuthNumber = ref.watch(phoneAuthNumberProvider);
    final isSendPhone = ref.watch(isSendPhoneProvider);

    ref.listen<String>(phoneAuthNumberProvider, (previous, next) {
      if (next.length == 6) {
        onConfirm();
        print('인증번호 6자리 입력됨');
      } else {
        ref.read(txtPhoneSignupErrorProvider.notifier).state = TxtPhoneSignupError.IDLE;
      }
    });

    return Column(
      children: [
        // 전화번호 입력란
        Input(
          readOnly: ref.watch(isPhoneCertifiedProvider),
          design: InputDesign.contain,
          hintText: "휴대폰 번호를 입력해 주세요.",
          value: widget.phone,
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
          value: widget.authNumber,
          reverseDesign: isSendPhone,
          buttonText: !isSendPhone ? "인증 요청" : "인증 재요청",
          inputFormatters: [
            LengthLimitingTextInputFormatter(6),
            FilteringTextInputFormatter.deny(RegExp(r'\s')),
          ],
          onChange: (value) =>
              ref.read(phoneAuthNumberProvider.notifier).updatePhoneAuthNumber(value),
          onPress: onSendPhone,
          // 에러 상태를 txtPhoneSignupErrorProvider를 기준으로 판단
          isError: ref.watch(txtPhoneSignupErrorProvider) != TxtPhoneSignupError.IDLE,
          errorText: getErrorPhoneText(ref.watch(txtPhoneSignupErrorProvider)),
          // 에러에 따라 입력란의 밑줄 스타일을 비활성화할 수도 있습니다.
          lineDisabled: ref.watch(txtPhoneSignupErrorProvider) != TxtPhoneSignupError.IDLE,
          // 인증번호 입력란은 인증번호 발송이 완료되어야 활성화되도록 설정
          disabled: !ref.watch(btnPhoneCertificationProvider),
          completed: ref.watch(btnConfrimProvider),

          isLoading: isLoadingPhoneCertConfirm,
          completeText: ref.watch(isPhoneCertifiedProvider) ? "인증이 완료되었습니다" : "",
        ),
      ],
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
