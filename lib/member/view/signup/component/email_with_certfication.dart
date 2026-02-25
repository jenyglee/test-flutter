import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_with_inside_button.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/mail_certification/repository/mail_repository.dart';
import 'package:plandar/member/component/email_input.dart';
import 'package:plandar/member/model/mail_certification_model.dart';
import 'package:plandar/member/view/signup/provider/auth_email_number.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/member/view/signup/signup_terms_info_screen.dart';
import '../provider/auth_number.dart';

final txtEmailSignupErrorProvider =
    StateProvider<TxtEmailSignupError>((ref) => TxtEmailSignupError.IDLE);

final isSendProvider = StateProvider<bool>((ref) => false);
final isEmailCertifiedProvider = StateProvider<bool>((ref) => false);
final isEnableInputCertificationNumberProvider = StateProvider<bool>((ref) => false);
final isEnableInputEmailProvider = StateProvider<bool>((ref) => true);

class AuthNumberNotifier extends StateNotifier<String> {
  AuthNumberNotifier() : super('');

  void updateAuthNumber(String value) {
    state = value;
  }
}

class EmaillnputWithCertification extends ConsumerStatefulWidget {
  final String email;
  final String domain;
  final String emailErrorMessage;
  final void Function(String value) onChangeEmail;
  final void Function(String value) onChangeDomain;
  final FocusScopeNode? focusScopeNode;
  final FocusNode? focusNode;
  final BuildContext context;
  final bool? isFindPW;

  const EmaillnputWithCertification({
    super.key,
    required this.email,
    required this.domain,
    required this.emailErrorMessage,
    required this.onChangeEmail,
    required this.onChangeDomain,
    this.focusScopeNode,
    this.focusNode,
    required this.context,
    this.isFindPW = false,
  });

  @override
  ConsumerState<EmaillnputWithCertification> createState() => _EmaillnputWithCertificationState();
}

class _EmaillnputWithCertificationState extends ConsumerState<EmaillnputWithCertification> {
  bool isLoading = false;

  final dio = Dio();

  // 이거 상기에다 추가해야할지 채크를해봐야함
  void initEverything() {
    // ref.read(authNumberProvider.notifier).state = "";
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
      loggerNoStack.f(ref.read(isSendProvider.notifier).state);
      initEverything();
    });
  }

  // 인증 확인 따닥방지
  void onLoading() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      isLoading = false;
    });
  }

  Future<void> onMailConfirm() async {
    loggerNoStack.f("인증번호 확인 클릭");

    String emailWithDomain = "${widget.email}@${widget.domain}";
    String authNumberStr = ref.read(authEmailNumberProvider);

    loggerNoStack.f("emailWithDomain $emailWithDomain");
    loggerNoStack.f("authNumber $authNumberStr");

    final dio = Dio();
    final repository = MailRepository(
      dio,
      baseUrl: BaseUrlConstants.baseUrl,
    );

    final request = MailCertificationRequest(
      email: emailWithDomain,
      certificationNumber: authNumberStr,
    );

    try {
      if (widget.isFindPW == true) {
        final resp = await repository.confirmMailCertification(request);
        // 응답 확인을 위한 로그 추가

        // 성공 시 상태 업데이트
        if (resp.code == "S200") {
          loggerNoStack.f("이메일 인증 성공");
          ref.read(signupEmailCertificationProvider.notifier).state = true;
          ref.read(isEmailCertifiedProvider.notifier).state = true;
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(isEnableInputCertificationNumberProvider.notifier).state = false;
          ref.read(isEnableInputEmailProvider.notifier).state = false;
        } else {
          loggerNoStack.f("실패");
        }
      } else {
        final resp = await repository.confirmMailCertSignup(request);
        // 응답 확인을 위한 로그 추가
        loggerNoStack.f("Response Code: ${resp.code}");
        loggerNoStack.f("Response Message: ${resp.message}");
        loggerNoStack.f("Response Data: ${resp.data}");
        loggerNoStack.f("Response Errors: ${resp.errors}");

        // 성공 시 상태 업데이트
        if (resp.code == "S200") {
          loggerNoStack.f("이메일 인증 성공");
          ref.read(signupEmailCertificationProvider.notifier).state = true;
          ref.read(isEmailCertifiedProvider.notifier).state = true;
          ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
          ref.read(isEnableInputCertificationNumberProvider.notifier).state = false;
          ref.read(isEnableInputEmailProvider.notifier).state = false;
          widget.focusScopeNode?.requestFocus(widget.focusNode);
        } else {
          loggerNoStack.f("실패");
        }
      }
    } catch (e) {
      // 에러가 DioException이 맞는지 확인합니다.
      if (e is DioException) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
        loggerNoStack.f("Error Code: ${errorResponse.code}");
        loggerNoStack.f("Error Message: ${errorResponse.message}");

        // 에러 코드에 따른 처리
        switch (errorResponse.code) {
          case "C001": // 인증번호 불일치
            loggerNoStack.f("인증번호가 일치하지 않습니다.");
            updateEmailSignupError(TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER);
            break;
          case "M006":
            loggerNoStack.f("인증번호가 일치하지 않습니다.");
            updateEmailSignupError(TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER);
            break;
          case "M012": // 이메일 중복
            loggerNoStack.f("이메일이 중복되었습니다.");
            ref.read(isSendProvider.notifier).state = false;
            updateEmailSignupError(TxtEmailSignupError.ALREADY_REGISTERED_EMAIL);
            break;
          case "M011": //
            loggerNoStack.f("기타 인증 오류.");
            break;
          case "M007":
            loggerNoStack.f("유효시간 만료");
            updateEmailSignupError(TxtEmailSignupError.TIME_OVER);
            break;
          default:
            updateEmailSignupError(TxtEmailSignupError.IDLE);
        }
      } else {
        // 다른 예외 처리
        loggerNoStack.f("Unhandled Exception: $e");
      }
    }
    loggerNoStack.f("onMailConfirm 메서드 종료");
  }

  void updateEmailSignupError(TxtEmailSignupError error) {
    loggerNoStack.f("Update Email Signup Error: $error");
    ref.read(txtEmailSignupErrorProvider.notifier).state = error;
  }

  @override
  Widget build(BuildContext context) {
    final authNumber = ref.watch(authEmailNumberProvider);
    final isSend = ref.watch(isSendProvider);

    // ref.listen<TimerCountState>(timerProvider, (previous, next) {
    //   if (next == TimerCountState.TIMEOVER) {
    //     // 만약 인증번호 불일치 에러가 아닌 경우에만 타이머 만료 에러를 설정합니다.
    //     if (ref.read(txtEmailSignupErrorProvider) !=
    //         TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER) {
    //       ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.TIME_OVER;
    //     }
    //   } else if (next == TimerCountState.RESTART || next == TimerCountState.START) {
    //     // 타이머가 재시작될 때는 타이머 관련 에러만 초기화합니다.
    //     // 인증번호 불일치 에러가 이미 발생한 상태라면 건드리지 않도록 로직을 세분화할 수 있습니다.
    //     if (ref.read(txtEmailSignupErrorProvider) == TxtEmailSignupError.TIME_OVER) {
    //       ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
    //     }
    //   }
    // });

    ref.listen<String>(authEmailNumberProvider, (previous, next) {
      if (next.length == 6) {
        onMailConfirm();
      } else {
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
      }
    });

    // 이메일이 변경될 때마다 에러 메시지 상태를 초기화
    ref.listen<String>(signupEmailProvider, (previous, next) {
      if (ref.read(txtEmailSignupErrorProvider) == TxtEmailSignupError.ALREADY_REGISTERED_EMAIL) {
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
      }

      if (ref.read(txtEmailSignupErrorProvider) == TxtEmailSignupError.NOT_EXIST_EMAIL) {
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
      }
    });

    // 도메인이 변경될 때마다 에러 메시지 상태를 초기화
    ref.listen<String>(domainProvider, (previous, next) {
      if (ref.read(txtEmailSignupErrorProvider) == TxtEmailSignupError.ALREADY_REGISTERED_EMAIL) {
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
      }

      if (ref.read(txtEmailSignupErrorProvider) == TxtEmailSignupError.NOT_EXIST_EMAIL) {
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
      }
    });

    Future<void> onSendMail() async {
      if (isLoading) return;
      onLoading();
      loggerNoStack.f("메일전송 클릭");

      // TODO : 이메일 인증번호 전송 API
      String emailWithDomain = "${widget.email}@${widget.domain}";
      ref.read(timerProvider.notifier).state = TimerCountState.START;
      ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
      ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;

      loggerNoStack.f("emailWithDomain $emailWithDomain");
      final dio = Dio();
      final repository = MailRepository(
        dio,
        baseUrl: BaseUrlConstants.baseUrl,
      );
      try {
        if (widget.isFindPW == true) {
          final resp = await repository.sendMailCertification(toEmail: emailWithDomain);
          if (resp.code == "S200") {
            ref.read(timerProvider.notifier).state = TimerCountState.START;
            if (ref.read(timerProvider.notifier).state == TimerCountState.START) {
              ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
            }
            showToast(widget.context, "입력하신 이메일로 인증번호가 발송되었습니다.", PopupToastType.normal);
            ref.read(isEnableInputCertificationNumberProvider.notifier).state = true;
            ref.read(isSendProvider.notifier).state = true;
          }
        } else {
          final resp = await repository.sendMailCertSignup(toEmail: emailWithDomain);
          if (resp.code == "S200") {
            ref.read(timerProvider.notifier).state = TimerCountState.START;
            if (ref.read(timerProvider.notifier).state == TimerCountState.START) {
              ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
            }
            showToast(widget.context, "입력하신 이메일로 인증번호가 발송되었습니다.", PopupToastType.normal);
            ref.read(isEnableInputCertificationNumberProvider.notifier).state = true;
            ref.read(isSendProvider.notifier).state = true;
          }
        }
      } on DioException catch (e) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
        print(errorResponse);
        loggerNoStack.f(errorResponse.message);
        loggerNoStack.f(errorResponse.code);
        // 에러 코드에 따른 처리
        switch (errorResponse.code) {
          case "C001": // 인증번호 불일치
            loggerNoStack.f("인증번호가 일치하지 않습니다.");
            updateEmailSignupError(TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER);
            break;
          case "M012": // 이메일 중복
            ref.read(isSendProvider.notifier).state = false;
            loggerNoStack.f("이메일이 중복되었습니다.");
            ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
            ref.read(txtEmailSignupErrorProvider.notifier).state =
                TxtEmailSignupError.ALREADY_REGISTERED_EMAIL;
            break;
          case "M011": //
            loggerNoStack.f("기타 인증 오류.");
            break;
          case "M033":
            ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
            ref.read(txtEmailSignupErrorProvider.notifier).state =
                TxtEmailSignupError.NOT_EXIST_EMAIL;

          default:
            updateEmailSignupError(TxtEmailSignupError.IDLE);
        }
      }
    }

    Future<void> onSendFindPasswordMail() async {
      if (isLoading) return;
      onLoading();
      loggerNoStack.f("메일전송 클릭");
      ref.read(timerProvider.notifier).state = TimerCountState.START;
      if (ref.read(timerProvider.notifier).state == TimerCountState.START) {
        ref.read(timerProvider.notifier).state = TimerCountState.RESTART;
      }

      // TODO : 이메일 인증번호 전송 API
      String emailWithDomain = "${widget.email}@${widget.domain}";
      ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;

      loggerNoStack.f("emailWithDomain $emailWithDomain");
      final dio = Dio();
      final repository = MailRepository(
        dio,
        baseUrl: BaseUrlConstants.baseUrl,
      );
      try {
        final resp = await repository.sendMailCertification(toEmail: emailWithDomain);

        if (resp.code == "S200") {
          showToast(widget.context, "입력하신 이메일로 인증번호가 발송되었습니다.", PopupToastType.normal);
          ref.read(isSendProvider.notifier).state = true;
        }
      } on DioException catch (e) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);

        // 에러 코드에 따른 처리
        switch (errorResponse.code) {
          case "C001": // 인증번호 불일치
            loggerNoStack.f("인증번호가 일치하지 않습니다.");
            updateEmailSignupError(TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER);
            break;
          case "M012": // 이메일 중복
            ref.read(isSendProvider.notifier).state = false;
            loggerNoStack.f("이메일이 중복되었습니다.");
            ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
            // updateEmailSignupError(TxtEmailSignupError.ALREADY_REGISTERED_EMAIL);
            ref.read(txtEmailSignupErrorProvider.notifier).state =
                TxtEmailSignupError.ALREADY_REGISTERED_EMAIL;
            break;
          case "M011": //
            loggerNoStack.f("기타 인증 오류.");
            break;
          default:
            updateEmailSignupError(TxtEmailSignupError.IDLE);
        }
      }
    }

    return Column(
      children: [
        EmailInput(
          readOnly: ref.watch(isEmailCertifiedProvider),
          email: widget.email,
          domain: widget.domain,
          onChangeEmail: (value) {
            widget.onChangeEmail(value);
            if (ref.read(txtEmailSignupErrorProvider) ==
                TxtEmailSignupError.ALREADY_REGISTERED_EMAIL) {
              updateEmailSignupError(TxtEmailSignupError.IDLE);
            }
          },
          onChangeDomain: widget.onChangeDomain,
          isError: ref.watch(txtEmailSignupErrorProvider) ==
                  TxtEmailSignupError.ALREADY_REGISTERED_EMAIL ||
              ref.watch(txtEmailSignupErrorProvider) == TxtEmailSignupError.NOT_EXIST_EMAIL,
          isNoneGap: true,
          isEnableInputEmail:
              !ref.watch(isEmailCertifiedProvider) && ref.watch(isEnableInputEmailProvider),
        ),
        const Gap(8.0),
        InputWithInsideButton(
          design: InputDesign.contain,
          type: InputWithInsideButtonType.time,
          readOnly: !ref.watch(isEnableInputCertificationNumberProvider),
          isCertified: ref.watch(isEmailCertifiedProvider),
          hintText: "인증번호를 입력해주세요.",
          value: authNumber,
          buttonText: !isSend ? "인증 요청" : "인증 재요청",
          onChange: (value) => ref.read(authEmailNumberProvider.notifier).updateAuthNumber(value),
          onPress: !isSend ? onSendMail : onSendMail,
          isError: ref.watch(txtEmailSignupErrorProvider) != TxtEmailSignupError.IDLE,
          lineDisabled: ref.watch(txtEmailSignupErrorProvider) ==
                      TxtEmailSignupError.ALREADY_REGISTERED_EMAIL ||
                  ref.watch(txtEmailSignupErrorProvider) == TxtEmailSignupError.NOT_EXIST_EMAIL
              ? true
              : false,
          errorText: getErrorText(ref.watch(txtEmailSignupErrorProvider)),
          completeText: ref.watch(isEmailCertifiedProvider) ? "인증이 완료되었습니다" : "",
          isLoading: isLoading,
          completed: false,
          reverseDesign: isSend,
          disabled: widget.email.isEmpty ||
              widget.domain.isEmpty ||
              !isEmailValid("${widget.email}@${widget.domain}"),
          inputFormatters: [
            LengthLimitingTextInputFormatter(6),
            FilteringTextInputFormatter.digitsOnly,
          ],
          keyboardType: TextInputType.number,
          isEnableInputCertificationNumber: ref.watch(isEnableInputCertificationNumberProvider),
        ),
      ],
    );
  }

  String getErrorText(TxtEmailSignupError error) {
    switch (error) {
      case TxtEmailSignupError.NOT_MATCH_CERTIFICATION_NUMBER:
        return "인증 번호가 일치하지 않습니다.";
      case TxtEmailSignupError.ALREADY_REGISTERED_EMAIL:
        return "이미 등록된 이메일 계정입니다.";
      case TxtEmailSignupError.TIME_OVER:
        return "유효시간이 만료되었습니다.";
      case TxtEmailSignupError.NOT_EXIST_EMAIL:
        return "이메일 아이디를 다시 한번 확인해 주세요.";
      case TxtEmailSignupError.IDLE:
        return "";
      default:
        return "";
    }
  }
}

enum TxtEmailSignupError {
  IDLE,
  NOT_MATCH_CERTIFICATION_NUMBER, // 시간 만료 UC : 유효시간이 만료되었습니다.
  ALREADY_REGISTERED_EMAIL, // 번호 불일치 UC : 인증번호가 일치하지 않습니다
  NOT_EXIST_EMAIL, // 이메일이 존재하지 않습니다.
  TIME_OVER,
  // 없는 이메일
}

// enum TxtPhoneSignupError {
//   IDLE,
//   NOT_MATCH_CERTIFICATION_NUMBER, // 시간 만료 UC : 유효시간이 만료되었습니다.
//   ALREADY_REGISTERED_EMAIL, // 번호 불일치 UC : 인증번호가 일치하지 않습니다
//   TIME_OVER,
//   // 없는 이메일
// }

bool isEmailValid(String email) {
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  return emailRegex.hasMatch(email);
}
