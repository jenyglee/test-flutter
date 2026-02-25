import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/member/view/signup/provider/auth_email_number.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/member/view/signup/signup_terms_info_screen.dart';
import '../../../common/components/bar/step_progress_bar.dart';
import '../../../common/provider/timer_provider.dart';
import 'component/email_with_certfication.dart';
import 'package:plandar/common/components/button/button_container.dart';

// 1) 위젯을 import하거나 파일 내에 정의
// class StepProgressBar { ... } (위 예시 참조)

final signupProcessEmailProvider = StateProvider<String>((ref) => "");

class SignupFirstEmail extends ConsumerStatefulWidget {
  const SignupFirstEmail({Key? key}) : super(key: key);

  @override
  _SignupFirstEmailState createState() => _SignupFirstEmailState();
}

class _SignupFirstEmailState extends ConsumerState<SignupFirstEmail> {
  String _email = "";
  String _domain = "";
  final FocusNode _focusNodeEmail = FocusNode();

  void initEverything() {
    ref.read(nameErrorMessage.notifier).state = "";
    ref.read(signupProcessEmailProvider.notifier).state = ""; // Reset email
    ref.read(passwordProvider.notifier).state = ""; // Reset password
    ref.read(recheckPasswordProvider.notifier).state = ""; // Reset recheck password
    // ref.read(genderProvider.notifier).state = 1; // Reset gender
    ref.read(userNameProvider.notifier).state = ""; // Reset username
    // ref.read(birthdayProvider.notifier).state = ""; // Reset birthday
    ref.read(mbtiProvider.notifier).state = null; // Reset MBTI
    ref.read(phoneProvider.notifier).state = ""; // Reset phone
    ref.read(btnPhoneCertificationProvider.notifier).state =
        false; // Reset phone certification button state
    ref.read(signupEmailCertificationProvider.notifier).state = false;
    ref.read(isBtnAtuhClickedProvider.notifier).state = false; // Reset button click status
    ref.read(btnAuthProvider.notifier).state = false; // Reset auth button state
    ref.read(timerProvider.notifier).state = TimerCountState.IDLE; // Reset timer state
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(isErrorTextAuthStateProvider.notifier).state = false; // Reset text auth error state
    ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE; // Reset text auth error type
    ref.read(txtAuthNotSendedProvider.notifier).state = false; // Reset auth number arrival status
    ref.read(regexProvider.notifier).state = false; // Reset password regex validation state
    // ref.read(btnNextProvider.notifier).state = false; // Reset next button activation state
    ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
    // ref.read(btnNextProvider.notifier).state = false;
    ref.read(authNumberErrorMessage.notifier).state = "";
    ref.read(emailErrorMessage.notifier).state = "";
    ref.read(authEmailNumberProvider.notifier).setAuthNumber("");
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        initEverything();
        return Future.value(true);
      },
      child: Scaffold(
        appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "회원가입",
            onBack: () async {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                initEverything();
              });
              context.pop();
            }),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: ValueListenableBuilder<ThemeMode>(
            valueListenable: CustomThemeMode.themeMode,
            builder: (context, mode, child) {
              return Column(
                children: [
                  // 2) 진행상태 막대 추가 (1단계 / 총 3단계)
                  const StepProgressBar(
                    currentStep: 1,
                    totalSteps: 3,
                  ),
                  // 본문을 스크롤 가능하도록 SingleChildScrollView
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(75.0),
                            Text(
                              "서비스에 이용할 이메일ID를 입력해주세요.",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.head2,
                                grey100,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            const Gap(10.0),
                            Text(
                              "매출 정보를 불러올 수 있도록\n뷰카프로에 등록된 이메일을 입력해 주세요.",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body6,
                                grey100,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            const Gap(80.0),
                            EmaillnputWithCertification(
                              email: _email,
                              domain: _domain,
                              emailErrorMessage: ref.watch(emailErrorMessage),
                              onChangeEmail: (value) {
                                setState(() {
                                  _email = value;
                                });
                              },
                              onChangeDomain: (value) {
                                setState(() {
                                  _domain = value;
                                });
                              },
                              focusScopeNode: FocusScope.of(context),
                              focusNode: _focusNodeEmail,
                              context: context,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ButtonContainer(
              disabled: !ref.watch(isEmailCertifiedProvider),
              title: "다음",
              onPress: () {
                print("다음 버튼 클릭");
                String completedEmail = "$_email@$_domain";
                ref.read(signupProcessEmailProvider.notifier).state = completedEmail;
                ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
                print("입력 완료한 이메일 값: $completedEmail");
                // 다음 페이지 이동 로직 추가
                context.pushNamed(signupSecondInfo);
              },
              bottomPadding: 0.0,
            ),
          ),
        ),
      ),
    );
  }
}
