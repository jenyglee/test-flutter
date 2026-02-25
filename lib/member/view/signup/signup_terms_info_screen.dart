// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import 'package:plandar/common/components/button/button_container.dart';
// import 'package:plandar/common/components/info/regex_info.dart';
// import 'package:plandar/common/components/input/input.dart';
// import 'package:plandar/common/components/input/input_select.dart';
// import 'package:plandar/common/components/popup/popup_basic.dart';
// import 'package:plandar/common/utils/data_utils.dart';
// import 'package:plandar/member/model/user_signup_v4.dart';
// import 'package:plandar/member/view/signup/component/singup_popup_address.dart';
// import 'package:plandar/common/const/StaticData.dart';
// import 'package:plandar/common/const/colors.dart';
// import 'package:plandar/common/const/gender.dart';
// import 'package:plandar/common/const/router.dart';
// import 'package:plandar/config/baseurl.dart';
// import 'package:plandar/member/repository/member_repository.dart';
// import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
// import 'package:plandar/common/layout/header.dart';
// import 'package:plandar/common/logging/logger.dart';
// import 'package:plandar/common/model/input_select_model.dart';
// import 'package:plandar/common/model/radio_custom_model.dart';
// import 'package:plandar/common/network/error_response.dart';
// import 'package:plandar/common/provider/timer_provider.dart';
// import 'package:plandar/common/utils/text_utils.dart';
// import 'package:plandar/member/view/signup/provider/auth_number.dart';
// import 'package:plandar/terms/view/signup_terms_screen.dart';
//
// final signupEmailCertificationProvider = StateProvider<bool>((ref) => false);
// final emailCertificationProvider = StateProvider<bool>((ref) => false);
// final signupEmailProvider = StateProvider<String>((ref) => "");
// final domainProvider = StateProvider<String>((ref) => "");
// final authNumberEmailProvider = StateProvider<String>((ref) => "");
// final emailErrorMessage = StateProvider<String>((ref) => "");
// final storeErrorMessage = StateProvider<String>((ref) => "");
// final nameErrorMessage = StateProvider<String>((ref) => "");
// final passwordProvider = StateProvider<String>((ref) => "");
// final recheckPasswordProvider = StateProvider<String>((ref) => "");
//
// // final genderProvider = StateProvider<int>((ref) => 1);
// final userNameProvider = StateProvider<String>((ref) => "");
// // final birthdayProvider = StateProvider<String>((ref) => "");
// final mbtiProvider = StateProvider<String?>((ref) => "");
// final phoneProvider = StateProvider<String>((ref) => "");
// // final authNumberProvider = StateProvider<String>((ref) => "");
//
// // 에러 상태 채크 (이메일 에러와 인증번호 불일치 에러만 있음)
// final isEmailError = StateProvider<bool>((ref) => false);
// final authNumberErrorMessage = StateProvider<String>((ref) => "");
// String textUserNameContent = "";
//
// // TEXT AUTH
// final isErrorTextAuthStateProvider = StateProvider<bool>((ref) => false);
//
// enum EMAIL_ERROR_TXT {
//   IDLE,
//   ALEADY_EXISITED_ID,
//   NO_REGISTER_VIEWCAPRO,
// }
//
// enum BUTTON_AUTH_STATE {
//   AUTH_SENDED,
// }
//
// enum TxtAuthError {
//   TIME_OVER_TXT, // 시간 만료 UC : 유효시간이 만료되었습니다.
//   INCORRECT_NUMBER_TXT, // 번호 불일치 UC : 인증번호가 일치하지 않습니다
//   IDLE,
// }
//
// enum BtnAuthType {
//   IDLE,
//   BTN_REQUEST_ING,
//   BTN_CONFIRM_COMPLETE,
// }
//
// enum CertificationErrorType {
//   IDLE,
//   TIMEOVER,
//   PHONE_NUMBER_NOT_MATCH,
// }
//
// // 버튼 상태값 조절
// final btnPhoneCertificationProvider = StateProvider<bool>((ref) => false);
// final isBtnAtuhClickedProvider = StateProvider<bool>((ref) => false);
// final btnAuthProvider = StateProvider<bool>((ref) => false);
// final btnConfrimProvider = StateProvider<bool>((ref) => false);
// final btnAuthTypeProvider = StateProvider<BtnAuthType>((ref) => BtnAuthType.IDLE);
// final certificationErrorTypeProvider =
//     StateProvider<CertificationErrorType>((ref) => CertificationErrorType.IDLE);
//
// // final isEmailErrorProvider = StateProvider<bool>((ref) => false);
//
// // 시간 상태 채크
// // final timerProvider = StateProvider<TimerCountState>((ref) => TimerCountState.IDLE);
//
// // 인증번호 경고메시지 상태 채크
// final txtAuthErrorProvider = StateProvider<TxtAuthError>((ref) => TxtAuthError.IDLE);
//
// // 인증번호 도착 안한경우 메시지 상태 채크
// final txtAuthNotSendedProvider = StateProvider<bool>((ref) => false);
//
// // 비밀번호 인증 채크
// final regexProvider = StateProvider<bool>((ref) => false);
//
// // 버튼 다음 활성화
// final storeIdProvider = StateProvider<int?>((ref) => null);
// final storeNameProvider = StateProvider<String?>((ref) => null);
//
// // 버튼 다음 활성화
// // final btnNextProvider = StateProvider<bool>((ref) {
// //   // 모든 필드를 읽어옵니다.
// //   final email = ref.watch(signupEmailProvider);
// //   final password = ref.watch(passwordProvider);
// //   final recheckPassword = ref.watch(recheckPasswordProvider);
// //   final mbti = ref.watch(mbtiProvider);
// //   final phone = ref.watch(phoneProvider);
// //   final emailCertification = ref.watch(signupEmailCertificationProvider);
// //
// //   // 모든 필드가 비어있지 않은지 확인합니다.
// //   final allFieldsFilled = email.isNotEmpty &&
// //       password.isNotEmpty &&
// //       textUserNameContent.isNotEmpty && // 추가
// //       recheckPassword.isNotEmpty &&
// //       emailCertification == true &&
// //       password.toString() == recheckPassword.toString() &&
// //       mbti != null &&
// //       phone.isNotEmpty;
// //
// //   return allFieldsFilled;
// // });
// final dio = Dio();
//
// void showAuthFailCountDialog(BuildContext context) {
//   showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return PopupBasic(
//             title: "인증 실패",
//             content: "인증 요청 제한 횟수를 초과하였습니다.\n본사로 문의 부탁드립니다.",
//             buttonTextFirst: "확인",
//             onPressFirst: () {
//               Navigator.pop(context);
//             });
//       });
// }
//
// void showAlreadyRegisteredEamil(BuildContext context) {
//   showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return PopupBasic(
//             title: "가입 실패",
//             content: "뷰카프로에 등록되지 않은 이메일 주소입니다.\n이메일 주소를 확인해주세요",
//             buttonTextFirst: "확인",
//             onPressFirst: () {
//               Navigator.pop(context);
//             });
//       });
// }
//
// class SignupTermsInfoScreen extends ConsumerStatefulWidget {
//   const SignupTermsInfoScreen(this.termsId, {Key? key}) : super(key: key);
//   final List<int> termsId;
//
//   @override
//   _SignupTermsInfoScreenState createState() => _SignupTermsInfoScreenState();
// }
//
// class _SignupTermsInfoScreenState extends ConsumerState<SignupTermsInfoScreen> {
//   TextEditingController userNameTextController = TextEditingController();
//   late FocusNode _focusNodeEmail;
//   bool isLoading = false;
//   FocusNode passwordFirstInput = FocusNode();
//
//   void initEverything() {
//     ref.read(emailCertificationProvider.notifier).state = false; // Reset email certification
//     ref.read(authNumberEmailProvider.notifier).state = ""; // Reset authNumber
//     ref.read(domainProvider.notifier).state = ""; // Reset domain
//     ref.read(signupEmailProvider.notifier).state = ""; // Reset email
//
//     ref.read(passwordProvider.notifier).state = ""; // Reset password
//     ref.read(recheckPasswordProvider.notifier).state = ""; // Reset recheck password
//     // ref.read(genderProvider.notifier).state = 1; // Reset gender
//     ref.read(userNameProvider.notifier).state = ""; // Reset username
//     // ref.read(birthdayProvider.notifier).state = ""; // Reset birthday
//     ref.read(mbtiProvider.notifier).state = null; // Reset MBTI
//     ref.read(phoneProvider.notifier).state = ""; // Reset phone
//     ref.read(authNumberProvider.notifier).state = ""; // Reset auth number
//     ref.read(btnPhoneCertificationProvider.notifier).state =
//         false; // Reset phone certification button state
//     ref.read(signupEmailCertificationProvider.notifier).state = false;
//     ref.read(isBtnAtuhClickedProvider.notifier).state = false; // Reset button click status
//     ref.read(btnAuthProvider.notifier).state = false; // Reset auth button state
//     ref.read(timerProvider.notifier).state = TimerCountState.IDLE; // Reset timer state
//     ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
//     ref.read(isErrorTextAuthStateProvider.notifier).state = false; // Reset text auth error state
//     ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE; // Reset text auth error type
//     ref.read(txtAuthNotSendedProvider.notifier).state = false; // Reset auth number arrival status
//     ref.read(regexProvider.notifier).state = false; // Reset password regex validation state
//     // ref.read(btnNextProvider.notifier).state = false; // Reset next button activation state
//     ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
//     ref.read(authNumberErrorMessage.notifier).state = "";
//     ref.read(emailErrorMessage.notifier).state = "";
//     ref.read(nameErrorMessage.notifier).state = "";
//     ref.read(storeErrorMessage.notifier).state = "";
//     ref.read(storeNameProvider.notifier).state = null;
//     ref.read(storeIdProvider.notifier).state = null;
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     // initEverything();
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initEverything();
//     });
//     _focusNodeEmail = FocusNode();
//
//     userNameTextController.addListener(() {
//       setState(() {
//         textUserNameContent = userNameTextController.text;
//       });
//     });
//
//     // _focusNodeEmail = FocusNode();
//     // _focusNodeEmail.addListener(() {
//     //   if (!_focusNodeEmail.hasFocus) {
//     //     validateEmail(ref.watch(emailProvider));
//     //   }
//     // });
//   }
//
//   void validateEmail(String value) {
//     if (!TextUtils.isEmail(value)) {
//       ref.read(emailErrorMessage.notifier).state = "이메일 아이디를 다시 한번 확인해 주세요.";
//     } else {
//       ref.read(emailErrorMessage.notifier).state = "";
//     }
//   }
//
//   Future<void> navigateToSignupPopupAddress(BuildContext context) async {
//     final result = await Navigator.push(
//       context,
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) => SignupPopupAddress(),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           return child; // No animation
//         },
//       ),
//     );
//
//     if (result != null) {
//       ref.read(storeIdProvider.notifier).state = result['storeId'];
//       ref.read(storeNameProvider.notifier).state = result['name'];
//       loggerNoStack.i(result['storeId']);
//       loggerNoStack.i(result['name']);
//     }
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     userNameTextController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final email = ref.watch(signupEmailProvider);
//     final domain = ref.watch(domainProvider);
//     final password = ref.watch(passwordProvider);
//     final recheckPassword = ref.watch(recheckPasswordProvider);
//     final storeId = ref.watch(storeIdProvider);
//     final storeName = ref.watch(storeNameProvider);
//     // final gender = ref.watch(genderProvider);
//     final userName = ref.watch(userNameProvider);
//     // final birthday = ref.watch(birthdayProvider);
//     final mbti = ref.watch(mbtiProvider);
//     final phone = ref.watch(phoneProvider);
//     final authNumber = ref.watch(authNumberProvider);
//     final bool regex = ref.watch(regexProvider);
//     final bool btnConfrim = ref.watch(btnConfrimProvider);
//     // late TimeCount _timeCount;
//
//     // 버튼 상태관리
//     final bool btnPhoneCertification = ref.watch(btnPhoneCertificationProvider);
//     final bool btnAuth = ref.watch(btnAuthProvider);
//     final bool isBtnAtuhClicked = ref.watch(isBtnAtuhClickedProvider);
//     // final bool btnNext = ref.watch(btnNextProvider);
//
//     // 시간 상태관리
//     final timerState = ref.watch(timerProvider);
//
//     // 에러 상태관리
//     final bool textAuthState = ref.watch(isErrorTextAuthStateProvider);
//
//     List<RadioModel> radios = [
//       RadioModel(1, Gender.male),
//       RadioModel(2, Gender.female),
//       RadioModel(3, Gender.other),
//     ];
//
//     List<InputSelectModel> mbtiItems =
//         StaticData.mbtiList.map((type) => InputSelectModel(type)).toList();
//
//     // 인증 요청 따닥방지
//     void onLoading() async {
//       setState(() {
//         isLoading = true;
//       });
//       await Future.delayed(const Duration(milliseconds: 700));
//       setState(() {
//         isLoading = false;
//       });
//     }
//
//     return Scaffold(
//       appBar: Header(
//         type: HeaderType.back_with_center_title,
//         title: "회원가입",
//         onBack: () async {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             initEverything();
//           });
//           context.pop(); // Navigate back
//         },
//       ),
//       backgroundColor: black,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   children: [
//                     Gap(5.0),
//                     EmaillnputWithCertification(
//                       email: ref.watch(signupEmailProvider),
//                       domain: ref.watch(domainProvider),
//                       emailErrorMessage: ref.watch(emailErrorMessage),
//                       onChangeEmail: (String value) {
//                         ref.read(signupEmailProvider.notifier).state = value;
//                         ref.read(emailErrorMessage.notifier).state = "";
//                       },
//                       onChangeDomain: (String value) {
//                         ref.read(domainProvider.notifier).state = value;
//                       },
//                       focusScopeNode: FocusScope.of(context),
//                       focusNode: passwordFirstInput,
//                       context: context,
//                     ),
//                     Gap(24.0),
//                   ],
//                 ),
//               ),
//               Container(
//                 width: MediaQuery.of(context).size.width,
//                 height: 12,
//                 color: backColor2,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   children: [
//                     Gap(16.0),
//                     _PasswordInput(password, ref),
//                     Gap(10.0),
//                     _PasswordRecheckInput(recheckPassword, ref),
//                     Gap(10.0),
//                     RegexInfo(
//                         pw: password,
//                         confirmPw: recheckPassword,
//                         onGetResult: (bool result) {
//                           ref.read(regexProvider.notifier).state = result;
//                         }),
//                     Gap(22.0),
//                     // StoreInput(ref: ref),
//                     // genderSelectRadio(radios, ref, gender),
//                     _NameInput(userName, ref, textUserNameContent, userNameTextController),
//                     // birthdayInput(birthday, ref),
//                     Input(
//                       keyboardType: TextInputType.number,
//                       hintText: "휴대폰 번호를 입력해 주세요.",
//                       value: ref.watch(phoneProvider),
//                       errorText: ref.watch(authNumberErrorMessage),
//                       isError: ref.watch(authNumberErrorMessage) != "",
//                       maxLength: 11,
//                       onChange: (String value) {
//                         ref.read(phoneProvider.notifier).state = value;
//                       },
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                     ),
//                     Gap(10.0),
//                     _MbtiSelect(mbti, mbtiItems, ref),
//
//                     Gap(32.0),
//                     ButtonContainer(
//                       title: "다음",
//                       disabled: false,
//                       onPress: () async {
//                         if (isLoading) return;
//                         onLoading();
//                         validateEmail(ref.watch(signupEmailProvider));
//                         final String mobileId = await getMobileId();
//                         // loggerNoStack.f("${ref.read(btnNextProvider.notifier).state}");
//                         loggerNoStack.f("email : ${email + "@" + domain}");
//                         final resultEmail = email + "@" + domain;
//                         loggerNoStack.f("domain : ${domain}");
//                         loggerNoStack.f("password : ${password}");
//                         loggerNoStack.f("textUserNameContent : ${textUserNameContent}");
//                         loggerNoStack.f("phone : ${phone}");
//                         loggerNoStack.f("mbti : ${mbti.toString()}");
//                         loggerNoStack.f("widget.termsId : ${widget.termsId}");
//                         loggerNoStack.f("storeId : ${storeId}");
//                         loggerNoStack.f("deviceNumber : ${mobileId}");
//
//                         final memberRepository = await MemberRepository(
//                           dio,
//                           baseUrl: BaseUrlConstants.baseUrl,
//                         );
//
//                         if (mbti == "선택안함") {
//                           mbti == "NONE";
//                         }
//
//                         loggerNoStack.i("mbti : $mbti");
//
//                         // none
//
//                         final UserSingupV4 request = UserSingupV4(
//                           email: resultEmail,
//                           password: password,
//                           name: textUserNameContent,
//                           nickname: textUserNameContent,
//                           phoneNumber: phone,
//                           mbti: mbti.toString() == "선택안함" ? "NONE" : mbti.toString(),
//                           termsIds: widget.termsId,
//                           deviceNumber: mobileId,
//                         );
//
//                         try {
//                           final resp = await memberRepository.signUp4(request);
//
//                           if (resp.code == "S200") {
//                             ref.read(allCheckedProvider.notifier).state = false;
//                             ref.read(checkboxStateManagerProvider.notifier).clear();
//                             Future.delayed(Duration.zero, () {
//                               // 상태 변경 코드 작성
//                               initEverything();
//                             });
//
//                             context.pushReplacementNamed(signupInfoCompleteRouteName);
//                           }
//                         } on DioException catch (e) {
//                           loggerNoStack.w(e);
//                           ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
//                           loggerNoStack.f(errorResponse.code);
//                           loggerNoStack.f(errorResponse.message);
//                           switch (errorResponse.code) {
//                             case "M010": // 핸드폰 본인 인증 해주세요
//                               break;
//                             case "M011": // 유효한 비밀번호를 입력해주세요.
//                               break;
//                             case "M012": // 이미 사용중인 이메일이 있습니다.
//                               ref.read(emailErrorMessage.notifier).state = "이미 등록된 아이디 입니다.";
//                               break;
//                             case "M019":
//                               break;
//                             case "M023": // 이미 사용중인 전화번호가 있습니다.
//                               ref.read(authNumberErrorMessage.notifier).state =
//                                   "이미 사용중인 전화번호가 있습니다.";
//                               break;
//                             case "C001": // Invalid Input Value
//                               ref.read(txtAuthErrorProvider.notifier).state =
//                                   TxtAuthError.TIME_OVER_TXT;
//                               break;
//                             case "M031":
//                               ref.read(storeErrorMessage.notifier).state = "지점등록은 필수사항 입니다.";
//                               break;
//                             case "M030":
//                               ref.read(nameErrorMessage.notifier).state = "입력하신 내용을 다시한번 확인해 주세요.";
//                               break;
//                             default:
//                               ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
//                           }
//                         }
//                       },
//                       isLoading: isLoading,
//                     ),
//                     Gap(72),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   String getErrorText(TxtAuthError error) {
//     switch (error) {
//       case TxtAuthError.TIME_OVER_TXT:
//         return "유효시간이 만료되었습니다.";
//       case TxtAuthError.INCORRECT_NUMBER_TXT:
//         return "인증 번호가 일치하지 않습니다.";
//       case TxtAuthError.IDLE:
//       default:
//         return ""; // 기본값으로 빈 문자열 반환
//     }
//   }
//
//   // 여기서 함수를 던져서 버튼 타이틀도 변경하고, 해당 텍스트를 고정하여 수정하지 못하게끔 한다. + 컬러값도 변경한다
//   String getBtnAuthType(BtnAuthType btnAuthType) {
//     switch (btnAuthType) {
//       case BtnAuthType.BTN_CONFIRM_COMPLETE:
//         Future.delayed(Duration.zero, () {
//           // 상태 변경 코드 작성
//           ref.read(btnConfrimProvider.notifier).state = true;
//         });
//         return "인증 완료";
//       case BtnAuthType.IDLE:
//         Future.delayed(Duration.zero, () {
//           // 상태 변경 코드 작성
//           ref.read(btnConfrimProvider.notifier).state = false;
//         });
//         return "인증 확인"; // 기본값으로 빈 문자열 반환
//       default:
//         Future.delayed(Duration.zero, () {
//           // 상태 변경 코드 작성
//           ref.read(btnConfrimProvider.notifier).state = false;
//         });
//         return "인증 확인"; // 기본값으로 빈 문자열 반환
//     }
//   }
//
//   bool getTest(bool btnConfrim) {
//     return btnConfrim;
//   }
//
//   InputSelect _MbtiSelect(String? mbti, List<InputSelectModel> mbtiItems, WidgetRef ref) {
//     return InputSelect(
//       hintText: "MBTI를 선택해 주세요.",
//       value: mbti ?? "",
//       selectList: mbtiItems,
//       onPress: (String value) {
//         ref.read(mbtiProvider.notifier).state = value;
//       },
//       errorText: "필수 선택사항 입니다.",
//       isError: false,
//     );
//   }
//
//   Input _NameInput(String userName, WidgetRef ref, String textUserNameContent,
//       TextEditingController textEditingController) {
//     return Input(
//       controller: textEditingController,
//       isHangle: true,
//       hintText: "이름(본명)을 입력해 주세요.",
//       value: userName,
//       onChange: (String value) async {
//         final updatedValue = value.replaceAll(' ', '');
//         textUserNameContent = updatedValue;
//         if (ref.watch(nameErrorMessage) != "") {
//           loggerNoStack.f("여기로 오는가");
//           ref.read(nameErrorMessage.notifier).state = ""; // 에러 메시지 초기화
//         }
//         // ref.read(userNameProvider.notifier).state = textUserNameContent;
//       },
//       inputFormatters: [
//         KoreanEnglishInputFormatter(),
//       ],
//       isError: ref.watch(nameErrorMessage) != "",
//       keyboardType: TextInputType.name,
//       errorText: ref.watch(nameErrorMessage),
//     );
//   }
//
//   Input _PasswordRecheckInput(String recheckPassword, WidgetRef ref) {
//     return Input(
//       hintText: "비밀번호를 다시 입력해 주세요.",
//       type: InputType.password,
//       value: recheckPassword,
//       inputFormatters: [
//         FilteringTextInputFormatter.deny(RegExp(r'\s')),
//       ],
//       onChange: (String value) {
//         print(value);
//         ref.read(recheckPasswordProvider.notifier).state = value;
//       },
//       isError: false,
//     );
//   }
//
//   Input _Emaillnput(String email, WidgetRef ref) {
//     return Input(
//       design: InputDesign.line,
//       hintText: "이메일 아이디를 입력해 주세요.",
//       value: email,
//       onChange: (String value) {
//         ref.read(signupEmailProvider.notifier).state = value;
//         ref.read(emailErrorMessage.notifier).state = "";
//       },
//       // onSubmitted: (String value) {
//       //   if (!TextUtils.isEmail(value)) {
//       //     ref.read(emailErrorMessage.notifier).state = "이메일 아이디를 다시 한번 확인해 주세요.";
//       //   } else {
//       //     ref.read(emailErrorMessage.notifier).state = "";
//       //   }
//       // },
//       focusNode: _focusNodeEmail,
//       disableOnSubmitted: true,
//       isError: ref.watch(emailErrorMessage) != "",
//       keyboardType: TextInputType.emailAddress,
//       errorText: ref.watch(emailErrorMessage),
//     );
//   }
//
//   Input _PasswordInput(String password, WidgetRef ref) {
//     return Input(
//       hintText: "비밀번호를 입력해 주세요.",
//       type: InputType.password,
//       value: password,
//       focusNode: passwordFirstInput,
//       inputFormatters: [
//         FilteringTextInputFormatter.deny(RegExp(r'\s')),
//       ],
//       onChange: (String value) {
//         ref.read(passwordProvider.notifier).state = value;
//       },
//       isError: false,
//     );
//   }
// }
//
// class KoreanEnglishInputFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
//     // 한글과 영문만 허용하는 정규 표현식 (천지인 키보드 대응)
//     final RegExp regex = RegExp(r'^[a-zA-Zㄱ-ㅎㅏ-ㅣ가-힣ㆍᆢᆞ]*$');
//
//     // 새 입력값이 정규 표현식에 맞는지 확인
//     if (regex.hasMatch(newValue.text)) {
//       return newValue;
//     } else {
//       return oldValue;
//     }
//   }
// }
