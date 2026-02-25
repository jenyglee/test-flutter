import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/member/component/email_input.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/regex_info.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/utils/data_utils.dart';
import 'package:plandar/member/model/user_signup_v4.dart';
import 'package:plandar/member/view/signup/component/singup_popup_address.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/gender.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/model/user_signup_second.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
import 'package:plandar/member/view/signup/component/store_input.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/member/view/signup/provider/auth_email_number.dart';
import 'package:plandar/member/view/signup/provider/auth_number.dart';
import 'package:plandar/member/view/signup/signup_first_email.dart';
import 'package:plandar/terms/view/signup_terms_screen.dart';
import '../../../common/components/bar/step_progress_bar.dart';
import 'component/phone_input_with_certification.dart';
import 'component/signup_terms_section.dart';

final isSendPhoneProvider = StateProvider<bool>((ref) => false);
final isPhoneCertifiedProvider = StateProvider<bool>((ref) => false);
final phoneAuthNumberProvider = StateNotifierProvider<PhoneAuthNumberNotifier, String>((ref) {
  return PhoneAuthNumberNotifier();
});
final isEnableInputCertificationPhoneNumberProvider = StateProvider<bool>((ref) => false);

final txtPhoneSignupErrorProvider =
    StateProvider<TxtPhoneSignupError>((ref) => TxtPhoneSignupError.IDLE);

final signupEmailCertificationProvider = StateProvider<bool>((ref) => false);
final emailCertificationProvider = StateProvider<bool>((ref) => false);
// final signupEmailProvider = StateProvider<String>((ref) => "");
final domainProvider = StateProvider<String>((ref) => "");
final authNumberEmailProvider = StateProvider<String>((ref) => "");
final emailErrorMessage = StateProvider<String>((ref) => "");
final storeErrorMessage = StateProvider<String>((ref) => "");
final nameErrorMessage = StateProvider<String>((ref) => "");
final passwordProvider = StateProvider<String>((ref) => "");
final recheckPasswordProvider = StateProvider<String>((ref) => "");
final signupEmailProvider = StateProvider<String>((ref) => "");

// final genderProvider = StateProvider<int>((ref) => 1);
final userNameProvider = StateProvider<String>((ref) => "");
// final birthdayProvider = StateProvider<String>((ref) => "");
final mbtiProvider = StateProvider<String?>((ref) => "");
final phoneProvider = StateProvider<String>((ref) => "");
// final authNumberProvider = StateProvider<String>((ref) => "");

// 에러 상태 채크 (이메일 에러와 인증번호 불일치 에러만 있음)
final isEmailError = StateProvider<bool>((ref) => false);
final authNumberErrorMessage = StateProvider<String>((ref) => "");
String textUserNameContent = "";

final authPhoneNumberErrorMessage = StateProvider<String>((ref) => "");

// TEXT AUTH
final isErrorTextAuthStateProvider = StateProvider<bool>((ref) => false);

enum EMAIL_ERROR_TXT {
  IDLE,
  ALEADY_EXISITED_ID,
  NO_REGISTER_VIEWCAPRO,
}

enum BUTTON_AUTH_STATE {
  AUTH_SENDED,
}

enum TxtAuthError {
  TIME_OVER_TXT, // 시간 만료 UC : 유효시간이 만료되었습니다.
  INCORRECT_NUMBER_TXT, // 번호 불일치 UC : 인증번호가 일치하지 않습니다
  IDLE,
}

enum BtnAuthType {
  IDLE,
  BTN_REQUEST_ING,
  BTN_CONFIRM_COMPLETE,
}

enum CertificationErrorType {
  IDLE,
  TIMEOVER,
  PHONE_NUMBER_NOT_MATCH,
}

// 버튼 상태값 조절
final btnPhoneCertificationProvider = StateProvider<bool>((ref) => false);
final isBtnAtuhClickedProvider = StateProvider<bool>((ref) => false);
final btnAuthProvider = StateProvider<bool>((ref) => false);
final btnConfrimProvider = StateProvider<bool>((ref) => false);
final btnAuthTypeProvider = StateProvider<BtnAuthType>((ref) => BtnAuthType.IDLE);
final certificationErrorTypeProvider =
    StateProvider<CertificationErrorType>((ref) => CertificationErrorType.IDLE);

// final isEmailErrorProvider = StateProvider<bool>((ref) => false);

// 시간 상태 채크
// final timerProvider = StateProvider<TimerCountState>((ref) => TimerCountState.IDLE);

// 인증번호 경고메시지 상태 채크
final txtAuthErrorProvider = StateProvider<TxtAuthError>((ref) => TxtAuthError.IDLE);

// 인증번호 도착 안한경우 메시지 상태 채크
final txtAuthNotSendedProvider = StateProvider<bool>((ref) => false);

// 비밀번호 인증 채크
final regexProvider = StateProvider<bool>((ref) => false);

// 버튼 다음 활성화
final storeIdProvider = StateProvider<int?>((ref) => null);
final storeNameProvider = StateProvider<String?>((ref) => null);

// 버튼 다음 활성화
// 버튼 다음 활성화
final btnCompleteSignupProvider = StateProvider<bool>((ref) {
  final email = ref.watch(signupProcessEmailProvider); // 또는 signupEmailProvider
  final password = ref.watch(passwordProvider);
  final recheckPassword = ref.watch(recheckPasswordProvider);
  final textUserNameContent = ref.watch(userNameProvider); // 전역변수 대신 userNameProvider 사용
  final mbti = ref.watch(mbtiProvider);
  final phone = ref.watch(phoneProvider);
  final phoneCertification = ref.watch(isPhoneCertifiedProvider);

  final allFieldsFilled = email.isNotEmpty &&
      password.isNotEmpty &&
      textUserNameContent.isNotEmpty &&
      recheckPassword.isNotEmpty &&
      phoneCertification &&
      password == recheckPassword &&
      mbti != null &&
      phone.isNotEmpty;

  return allFieldsFilled;
});

final dio = Dio();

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
            });
      });
}

void showAlreadyRegisteredEamil(BuildContext context) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return PopupBasic(
            title: "가입 실패",
            content: "뷰카프로에 등록되지 않은 이메일 주소입니다.\n이메일 주소를 확인해주세요",
            buttonTextFirst: "확인",
            onPressFirst: () {
              Navigator.pop(context);
            });
      });
}

class SignupSecondInfo extends ConsumerStatefulWidget {
  // final List<int> termsId;

  const SignupSecondInfo({Key? key}) : super(key: key);

  @override
  _SignupSecondInfoState createState() => _SignupSecondInfoState();
}

class _SignupSecondInfoState extends ConsumerState<SignupSecondInfo> {
  TextEditingController userNameTextController = TextEditingController();
  late FocusNode _focusNodeEmail;
  bool isLoading = false;
  FocusNode passwordFirstInput = FocusNode();

  void finishSignup() {
    ref.read(authEmailNumberProvider.notifier).setAuthNumber("");
    ref.read(isEmailCertifiedProvider.notifier).state = false;
  }

  void initEverything() {
    ref.read(timerProvider.notifier).state = TimerCountState.IDLE;
    ref.read(emailCertificationProvider.notifier).state = false; // Reset email certification
    ref.read(authNumberEmailProvider.notifier).state = ""; // Reset authNumber
    ref.read(domainProvider.notifier).state = ""; // Reset domain
    // ref.read(signupProcessEmailProvider.notifier).state = ""; // Reset email
    ref.read(isPhoneCertifiedProvider.notifier).state = false; // Reset phone certification
    ref.read(phoneAuthNumberProvider.notifier).state = ""; // Reset phone auth number
    ref.read(txtPhoneSignupErrorProvider.notifier).state =
        TxtPhoneSignupError.IDLE; // Reset phone error
    ref.read(authNumberProvider.notifier).state = ""; // Reset auth number

    ref.read(passwordProvider.notifier).state = ""; // Reset password
    ref.read(recheckPasswordProvider.notifier).state = ""; // Reset recheck password
    ref.read(userNameProvider.notifier).state = ""; // Reset username
    ref.read(mbtiProvider.notifier).state = null; // Reset MBTI
    ref.read(phoneProvider.notifier).state = ""; // Reset phone
    ref.read(btnPhoneCertificationProvider.notifier).state =
        false; // Reset phone certification button state
    ref.read(btnConfrimProvider.notifier).state = false; // Reset confirm button state
    ref.read(isSendPhoneProvider.notifier).state = false;
    ref.read(signupEmailCertificationProvider.notifier).state = false;
    ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = false;
    ref.read(isBtnAtuhClickedProvider.notifier).state = false; // Reset button click status
    ref.read(btnAuthProvider.notifier).state = false; // Reset auth button state
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(isErrorTextAuthStateProvider.notifier).state = false; // Reset text auth error state
    ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE; // Reset text auth error type
    ref.read(txtAuthNotSendedProvider.notifier).state = false; // Reset auth number arrival status
    ref.read(regexProvider.notifier).state = false; // Reset password regex validation state
    // ref.read(btnNextProvider.notifier).state = false; // Reset next button activation state
    ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
    ref.read(authNumberErrorMessage.notifier).state = "";
    ref.read(authPhoneNumberErrorMessage.notifier).state = "";
    ref.read(emailErrorMessage.notifier).state = "";
    ref.read(nameErrorMessage.notifier).state = "";
    ref.read(storeErrorMessage.notifier).state = "";
    ref.read(storeNameProvider.notifier).state = null;
    ref.read(storeIdProvider.notifier).state = null;
    ref.read(checkboxStateManagerProvider.notifier).clear(); // 개별 항목 체크 상태 초기화
    ref.read(allCheckedProvider.notifier).state = false; // 전체 동의 상태 초기화
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // initEverything();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      initEverything();
    });
    _focusNodeEmail = FocusNode();

    userNameTextController.addListener(() {
      setState(() {
        textUserNameContent = userNameTextController.text;
      });
    });

    // _focusNodeEmail = FocusNode();
    // _focusNodeEmail.addListener(() {
    //   if (!_focusNodeEmail.hasFocus) {
    //     validateEmail(ref.watch(emailProvider));
    //   }
    // });
  }

  void validateEmail(String value) {
    if (!TextUtils.isEmail(value)) {
      ref.read(emailErrorMessage.notifier).state = "이메일 아이디를 다시 한번 확인해 주세요.";
    } else {
      ref.read(emailErrorMessage.notifier).state = "";
    }
  }

  Future<void> navigateToSignupPopupAddress(BuildContext context) async {
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => SignupPopupAddress(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return child; // No animation
        },
      ),
    );

    if (result != null) {
      ref.read(storeIdProvider.notifier).state = result['storeId'];
      ref.read(storeNameProvider.notifier).state = result['name'];
      loggerNoStack.i(result['storeId']);
      loggerNoStack.i(result['name']);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    userNameTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final checkboxState = ref.watch(checkboxStateManagerProvider);
    print("약관 동의한 번호: $checkboxState");
    final email = ref.watch(signupProcessEmailProvider);
    final domain = ref.watch(domainProvider);
    final password = ref.watch(passwordProvider);
    final recheckPassword = ref.watch(recheckPasswordProvider);
    final storeId = ref.watch(storeIdProvider);
    final storeName = ref.watch(storeNameProvider);
    // final gender = ref.watch(genderProvider);
    final userName = ref.watch(userNameProvider);
    // final birthday = ref.watch(birthdayProvider);
    final mbti = ref.watch(mbtiProvider);
    final phone = ref.watch(phoneProvider);
    final authNumber = ref.watch(authNumberProvider);
    final bool regex = ref.watch(regexProvider);
    final bool btnConfrim = ref.watch(btnConfrimProvider);
    // late TimeCount _timeCount;

    final allRequiredChecked = ref.watch(allRequiredCheckedProvider);
    final phoneCertification = ref.watch(isPhoneCertifiedProvider);
    loggerNoStack.d("### signupProcessEmailProvider: $email");
    loggerNoStack.d("### passwordProvider: $password");
    loggerNoStack.d("### recheckPasswordProvider: $recheckPassword");
    loggerNoStack.d("### mbtiProvider: $mbti");
    loggerNoStack.d("### phoneProvider: $phone");
    loggerNoStack.d("### isPhoneCertifiedProvider: $phoneCertification");
    loggerNoStack.d("### allRequiredCheckedProvider: $allRequiredChecked");

    loggerNoStack.d("### btnNextProvider: ${ref.read(btnCompleteSignupProvider.notifier).state}");

    // 버튼 상태관리
    final bool btnPhoneCertification = ref.watch(btnPhoneCertificationProvider);
    final bool btnAuth = ref.watch(btnAuthProvider);
    final bool isBtnAtuhClicked = ref.watch(isBtnAtuhClickedProvider);

    // 시간 상태관리
    final timerState = ref.watch(timerProvider);

    // 에러 상태관리
    final bool textAuthState = ref.watch(isErrorTextAuthStateProvider);

    List<RadioModel> radios = [
      RadioModel(1, Gender.male),
      RadioModel(2, Gender.female),
      RadioModel(3, Gender.other),
    ];

    List<InputSelectModel> mbtiItems =
        StaticData.mbtiList.map((type) => InputSelectModel(type)).toList();

    // 인증 요청 따닥방지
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
            context.pop(); // Navigate back
          },
        ),
        backgroundColor: black,
        body: Column(
          children: [
            const StepProgressBar(
              currentStep: 2,
              totalSteps: 3,
            ),
            // Expanded로 감싸서 남은 공간을 사용
            Expanded(
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        const Gap(16.0),
                        _PasswordInput(password, ref),
                        const Gap(6.0),
                        _PasswordRecheckInput(recheckPassword, ref),
                        const Gap(10.0),
                        RegexInfo(
                          pw: password,
                          confirmPw: recheckPassword,
                          onGetResult: (bool result) {
                            ref.read(regexProvider.notifier).state = result;
                          },
                        ),
                        const Gap(22.0),
                        _NameInput(userName, ref, textUserNameContent, userNameTextController),
                        const Gap(6.0),
                        _MbtiSelect(mbti, mbtiItems, ref),
                        const Gap(16.0),
                        PhoneInputWithCertification(
                          phone: phone,
                          authNumber: authNumber,
                          btnPhoneCertification: ref.watch(btnPhoneCertificationProvider),
                          textAuthState: ref.watch(isErrorTextAuthStateProvider),
                        ),
                        // 여기 SignupTermsSection 추가
                        const SignupTermsSection(),
                        const Gap(28.0),
                        ButtonContainer(
                          title: "다음",
                          disabled: !(ref.watch(btnCompleteSignupProvider) &&
                              ref.watch(allRequiredCheckedProvider)),
                          onPress: () async {
                            // 모든 필요한 값들을 읽어옵니다.
                            final mailAddress = ref.read(signupProcessEmailProvider);
                            final password = ref.read(passwordProvider);
                            final userName = ref.read(userNameProvider);
                            final mbti = ref.read(mbtiProvider);
                            final phone = ref.read(phoneProvider);

                            // 아래 값들은 프로젝트에 맞게 정의되어 있어야 합니다.
                            final String mobileId = await getMobileId();

                            // 회원가입 요청 로그 출력
                            loggerNoStack.i("다음 버튼 클릭");
                            loggerNoStack.i("이메일: $mailAddress");
                            loggerNoStack.i("비밀번호: $password");
                            loggerNoStack.i("이름: $userName");
                            loggerNoStack.i("MBTI: $mbti");
                            loggerNoStack.i("휴대폰 번호: $phone");

                            // MBTI가 '선택안함'이면 'NONE'으로 처리
                            final processedMbti =
                                mbti.toString() == "선택안함" ? "NONE" : mbti.toString();
                            loggerNoStack.i("처리된 MBTI: $processedMbti");

                            final memberRepository = await MemberRepository(
                              dio,
                              baseUrl: BaseUrlConstants.baseUrl,
                            );

                            final UserSingupV4 request = UserSingupV4(
                              email: mailAddress,
                              password: password,
                              name: userName,
                              nickname: userName, // 닉네임은 이름과 동일하게 처리
                              phoneNumber: phone,
                              mbti: processedMbti,
                              termsIds: checkboxState,
                              deviceNumber: mobileId,
                            );

                            try {
                              final resp = await memberRepository.signUp4(request);
                              if (resp.code == "S200") {
                                // 상태 초기화 작업을 지연 없이 실행
                                Future.delayed(Duration.zero, () {
                                  initEverything();
                                  finishSignup();
                                });
                                // 가입 완료 화면으로 이동
                                initEverything();
                                finishSignup();
                                context.pushReplacementNamed(signupComplete);
                              }
                            } on DioException catch (e) {
                              loggerNoStack.w(e);
                              ErrorResponse errorResponse =
                                  ErrorResponse.fromJson(e.response?.data);
                              loggerNoStack.f(errorResponse.code);
                              loggerNoStack.f(errorResponse.message);
                              switch (errorResponse.code) {
                                case "M010": // 핸드폰 본인 인증 해주세요
                                  break;
                                case "M011": // 유효한 비밀번호를 입력해주세요.
                                  break;
                                case "M012": // 이미 사용중인 이메일이 있습니다.
                                  ref.read(emailErrorMessage.notifier).state = "이미 등록된 아이디 입니다.";
                                  break;
                                case "M019":
                                  break;
                                case "M023": // 이미 사용중인 전화번호가 있습니다.
                                  ref.read(authNumberErrorMessage.notifier).state =
                                      "이미 사용중인 전화번호가 있습니다.";
                                  break;
                                case "C001": // Invalid Input Value
                                  ref.read(txtAuthErrorProvider.notifier).state =
                                      TxtAuthError.TIME_OVER_TXT;
                                  break;
                                case "M031":
                                  ref.read(storeErrorMessage.notifier).state = "지점등록은 필수사항 입니다.";
                                  break;
                                case "M030":
                                  ref.read(nameErrorMessage.notifier).state =
                                      "입력하신 내용을 다시한번 확인해 주세요.";
                                  break;
                                default:
                                  ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
                              }
                            }
                          },
                          isLoading: isLoading,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getErrorText(TxtAuthError error) {
    switch (error) {
      case TxtAuthError.TIME_OVER_TXT:
        return "유효시간이 만료되었습니다.";
      case TxtAuthError.INCORRECT_NUMBER_TXT:
        return "인증 번호가 일치하지 않습니다.";
      case TxtAuthError.IDLE:
      default:
        return ""; // 기본값으로 빈 문자열 반환
    }
  }

  // 여기서 함수를 던져서 버튼 타이틀도 변경하고, 해당 텍스트를 고정하여 수정하지 못하게끔 한다. + 컬러값도 변경한다
  String getBtnAuthType(BtnAuthType btnAuthType) {
    switch (btnAuthType) {
      case BtnAuthType.BTN_CONFIRM_COMPLETE:
        Future.delayed(Duration.zero, () {
          // 상태 변경 코드 작성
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

  bool getTest(bool btnConfrim) {
    return btnConfrim;
  }

  InputSelect _MbtiSelect(String? mbti, List<InputSelectModel> mbtiItems, WidgetRef ref) {
    return InputSelect(
      type: InputSelectType.contain,
      hintText: "MBTI를 선택해 주세요.",
      value: mbti ?? "",
      selectList: mbtiItems,
      onPress: (String value) {
        ref.read(mbtiProvider.notifier).state = value;
      },
      errorText: "필수 선택사항 입니다.",
      isError: false,
    );
  }

  Input _NameInput(String userName, WidgetRef ref, String textUserNameContent,
      TextEditingController textEditingController) {
    return Input(
      design: InputDesign.contain,
      controller: textEditingController,
      isHangle: true,
      hintText: "이름(본명)을 입력해 주세요.",
      value: userName,
      onChange: (String value) async {
        final updatedValue = value.replaceAll(' ', '');
        textUserNameContent = updatedValue;
        if (ref.watch(nameErrorMessage) != "") {
          loggerNoStack.f("여기로 오는가");
          ref.read(nameErrorMessage.notifier).state = ""; // 에러 메시지 초기화
        }
        ref.read(userNameProvider.notifier).state = textUserNameContent;
      },
      inputFormatters: [
        KoreanEnglishInputFormatter(),
      ],
      isError: ref.watch(nameErrorMessage) != "",
      keyboardType: TextInputType.name,
      errorText: ref.watch(nameErrorMessage),
    );
  }

  Input _PasswordRecheckInput(String recheckPassword, WidgetRef ref) {
    return Input(
      hintText: "비밀번호를 다시 입력해 주세요.",
      design: InputDesign.contain,
      type: InputType.password,
      value: recheckPassword,
      inputFormatters: [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
      onChange: (String value) {
        print(value);
        ref.read(recheckPasswordProvider.notifier).state = value;
      },
      isError: false,
    );
  }

  Input _PasswordInput(String password, WidgetRef ref) {
    return Input(
      hintText: "비밀번호를 입력해 주세요.",
      design: InputDesign.contain,
      type: InputType.password,
      value: password,
      focusNode: passwordFirstInput,
      inputFormatters: [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
      onChange: (String value) {
        ref.read(passwordProvider.notifier).state = value;
      },
      isError: false,
    );
  }
}

class KoreanEnglishInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // 한글과 영문만 허용하는 정규 표현식 (천지인 키보드 대응)
    final RegExp regex = RegExp(r'^[a-zA-Zㄱ-ㅎㅏ-ㅣ가-힣ㆍᆢᆞ]*$');

    // 새 입력값이 정규 표현식에 맞는지 확인
    if (regex.hasMatch(newValue.text)) {
      return newValue;
    } else {
      return oldValue;
    }
  }
}
