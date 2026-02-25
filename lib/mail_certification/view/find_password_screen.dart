import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';

final emailProvider = StateProvider<String>((ref) => "");

// 버튼 상태값 조절
final isEmailCertificationProvider = StateProvider<bool>((ref) => false);
final btnPhoneCertificationProvider = StateProvider<bool>((ref) => false);
final btnAuthProvider = StateProvider<bool>((ref) => false);

// 인증 성공여부 체크
final isEmailSendSuccessProvider = StateProvider<bool>((ref) => false);
final isAuthSuccessProvider = StateProvider<bool>((ref) => false);

// 인증 완료 여부 체크
final authConfirmProvider = StateProvider<bool>((ref) => false);

// 인증번호 일치여부
final isAuthNumberMatchProvider = StateProvider<bool>((ref) => false);

// 이메일 오류 상태
final isEmailErrorProvider = StateProvider<bool>((ref) => false);

// 에러 메시지 관리
final certificationErrorTextProvider = StateProvider<String>((ref) => "");

// 버튼 다음 활성화
final btnFindPasswordProvider = StateProvider<bool>((ref) {
  // 모든 필드를 읽어옵니다.
  final email = ref.watch(signupEmailProvider);
  final domain = ref.watch(domainProvider);
  final emailCertification = ref.watch(signupEmailCertificationProvider);

  // 모든 필드가 비어있지 않은지 확인합니다.
  final allFieldsFilled = email.isNotEmpty && domain.isNotEmpty && emailCertification;
  return allFieldsFilled;
});

final dio = Dio();

class FindPasswordScreen extends ConsumerStatefulWidget {
  const FindPasswordScreen({super.key});

  @override
  _FindPasswordScreen createState() => _FindPasswordScreen();
}

class _FindPasswordScreen extends ConsumerState<FindPasswordScreen> {
  bool isLoading = false;

  // 모든 필드를 초기화합니다.
  void initEverything() {
    ref.read(domainProvider.notifier).state = "";
    ref.read(signupEmailProvider.notifier).state = "";
    ref.read(btnPhoneCertificationProvider.notifier).state = false;
    ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(isAuthSuccessProvider.notifier).state = false;

    ref.read(emailProvider.notifier).state = "";
    ref.read(isEmailErrorProvider.notifier).state = false;
    ref.read(certificationErrorTextProvider.notifier).state = "";
    ref.read(isEmailCertificationProvider.notifier).state = false;
    ref.read(signupEmailCertificationProvider.notifier).state = false;

    // 버튼 상태값 조절
    ref.read(btnPhoneCertificationProvider.notifier).state = false;
    ref.read(btnAuthProvider.notifier).state = false;
    ref.read(isEmailCertifiedProvider.notifier).state = false;

    getCertificationErrorType(CertificationErrorType.IDLE);
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() => initEverything());
  }

  @override
  Widget build(BuildContext context) {
    final String email = ref.watch(signupEmailProvider);
    final String domain = ref.watch(domainProvider);
    final bool btnNext = ref.watch(btnFindPasswordProvider);

    ref.listen<TimerCountState>(timerProvider, (previous, next) {
      if (next == TimerCountState.TIMEOVER) {
        ref.read(certificationErrorTextProvider.notifier).state = '유효시간이 만료되었습니다.';
      }
    });

    void onLoading() async {
      setState(() {
        isLoading = true;
      });
      print("isLoading $isLoading");
      await Future.delayed(const Duration(milliseconds: 700));
      setState(() {
        isLoading = false;
      });
      print("isLoading $isLoading");
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "비밀번호 찾기",
        onBack: () async {
          initEverything();
          context.pop();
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0.0),
                        child: Column(
                          children: [
                            EmaillnputWithCertification(
                              email: ref.watch(signupEmailProvider),
                              domain: ref.watch(domainProvider),
                              emailErrorMessage: ref.watch(emailErrorMessage),
                              onChangeEmail: (String value) {
                                ref.read(signupEmailProvider.notifier).state = value;
                                ref.read(emailErrorMessage.notifier).state = "";
                              },
                              onChangeDomain: (String value) {
                                ref.read(domainProvider.notifier).state = value;
                              },
                              context: context,
                              isFindPW: true,
                            ),
                            Gap(24.0),
                          ],
                        ),
                      ),
                      Gap(7.0),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                  title: "다음",
                  onPress: () {
                    context.pushNamed(findPasswordNewRouteName, extra: email + '@' + domain);
                  },
                  disabled: !btnNext,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getBtnAuthType(BtnAuthType btnAuthType) {
    switch (btnAuthType) {
      case BtnAuthType.BTN_CONFIRM_COMPLETE:
        Future.delayed(Duration.zero, () {
          // 상태 변경 코드 작성
          loggerNoStack.i("버튼 컨펌 완료");
          ref.read(btnConfrimProvider.notifier).state = true;
        });
        return "인증 완료";
      case BtnAuthType.IDLE:
        Future.delayed(Duration.zero, () {
          // 상태 변경 코드 작성
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 확인"; // 기본값으로 빈 문자열 반환
      default:
        Future.delayed(Duration.zero, () {
          // 상태 변경 코드 작성
          ref.read(btnConfrimProvider.notifier).state = false;
        });
        return "인증 확인"; // 기본값으로 빈 문자열 반환
    }
  }

  String getCertificationErrorType(CertificationErrorType certificationErrorType) {
    switch (certificationErrorType) {
      case CertificationErrorType.TIMEOVER:
        return "유효시간이 만료되었습니다.";
      case CertificationErrorType.PHONE_NUMBER_NOT_MATCH:
        return "인증번호가 일치하지 않습니다";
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
