import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:localization/localization.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/input/input.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/provider/mbti_provider.dart';
import 'package:plandar/config/fcm/fcm_message_handler.dart';
import 'package:plandar/config/flavors.dart';
import 'package:plandar/member/component/email_input.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/data_utils.dart';
import 'package:plandar/member/view/login/component/check_box_custom_in_login.dart';
import 'package:plandar/member/view/my_info/provider/zimusa_provider.dart';
import 'package:plandar/member/view/signup/signup_terms_info_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_svg/flutter_svg.dart';

final emailProvider = StateProvider<String>(
    (ref) => ""); // chooseStore : false, loginChange : true
final domainProvider = StateProvider<String>((ref) => "");
final passwordProvider = StateProvider<String>((ref) => "");
var _deviceType = "";
// final emailProvider = StateProvider<String>(
//     (ref) => "rotnpfr97@huuimcm.com"); // chooseStore : false, loginChange : true
// final passwordProvider = StateProvider<String>((ref) => "thdud919");

// final emailProvider = StateProvider<String>((ref) =>
//     "com136ssdds@naver.com"); // chooseStore : true, loginChange : false
// final emailProvider = StateProvider<String>(
//     (ref) => "aaaa@naver.com"); // chooseStore : false, loginChange : false

final autoLoginProvider = StateProvider<bool>((ref) => false);
final isIdOrPwErrorProvider = StateProvider<bool>((ref) => false);
final storage = FlutterSecureStorage();
bool _initialized = false;

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool isLoading = false;
  bool hidePassword = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    requestPermission();
    // isLoginSuccessBefore();
    // PermissionUtils.permissionNotificationCheck();
  }

  void isLoginSuccessBefore() async {
    final email = await storage.read(key: LAST_LOGIN_USERID);
    final password = await storage.read(key: LAST_LOGIN_USERPW);

    ref.read(emailProvider.notifier).state = email ?? "";
    ref.read(passwordProvider.notifier).state = password ?? "";
  }

  Future<void> _login(String email, String password) async {
    final String deviceNumber = await getMobileId();
    SharedPreferences pref = await SharedPreferences.getInstance();
    final dio = Dio();
    try {
      final response = await dio.post(
        ApiEndpoints.login.value,
        data: {
          'email': '$email',
          'password': '$password',
          'deviceNumber': '$deviceNumber',
        },
      );

      final data = response.data["data"];

      if (response.data["code"] == "S200") {
        pref.setBool(LOGIN_COMPLETE_KEY, true);
        ref.read(isIdOrPwErrorProvider.notifier).state = false;

        // 여기에 나머지 로그인 성공 로직 추가
      } else {
        print("로그인 실패");
      }

      final String accessToken = response.headers['authorization']![0];
      String refreshToken = response.headers.map['set-cookie']![0]
          .split('refresh_token=')[1]
          .split("; ")[0];

      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setBool(LOGIN_CHANGE_KEY, data['loginChange']);

      storage.write(key: REFRESH_TOKEN_KEY, value: refreshToken);
      storage.write(key: ACCESS_TOKEN_KEY, value: accessToken);
      loggerNoStack.f("MBTI 값은 무엇인가?");
      loggerNoStack.f("${data['hasMBTI']}");
      ref.read(statusMbtiProvider.notifier).setMbti("${data['hasMBTI']}");

      if (!data['chooseStore']) {
        prefs.setBool(LOGIN_COMPLETE_KEY, false);
        context.pushNamed(loginStoreRouteName, pathParameters: {
          "prevRoute": "login",
        });
      } else {
        prefs.setBool(LOGIN_COMPLETE_KEY, true);
        // context.pushNamed(homeRouteName);
        context.pushReplacementNamed(rootTabRouteName);
      }
    } on DioException catch (e) {
      pref.setBool(LOGIN_COMPLETE_KEY, false);
      loggerNoStack.w(e.response);
      if (e.response != null) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
        switch (errorResponse.code) {
          case "C001":
          case "M001":
          case "M002":
            ref.read(isIdOrPwErrorProvider.notifier).state = true;
            break;
          case "M003":
            ref.read(isIdOrPwErrorProvider.notifier).state = true;
            break;
          case "M004":
            loggerNoStack.f("심사승인 채크");
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  title: "가입 승인 대기 중",
                  content: "본사 승인 완료 후 서비스 이용이 가능합니다. \n승인은 영업일 기준 1-2일 소요됩니다.",
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    Navigator.pop(context);
                  },
                );
              },
            );
            break;
          case "M005":
            loggerNoStack.f("심사승인 채크");
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                    title: "가입 승인 거절",
                    content: "시스템에 등록된 정보와 일치하지 않습니다. \n재신청 또는 본사로 문의 바랍니다.",
                    buttonTextFirst: "확인",
                    onPressFirst: () {
                      Navigator.pop(context);
                    });
              },
            );
            break;
          case "M027":
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                    title: "로그인 실패",
                    content: "해당 계정은 회원 탈퇴 처리 중입니다.\n계정 복구는 관리자에 문의해 주세요.",
                    buttonTextFirst: "확인",
                    onPressFirst: () {
                      Navigator.pop(context);
                    });
              },
            );
          default:
            break;
        }
      } else {
        loggerNoStack.e("네트워크 에러 : ${e.message}");
      }
    } catch (e) {
      loggerNoStack.e("예상치 못한 에러 : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.read(initialMessageProvider.notifier).state = null;
    final isIdOrPwError = ref.watch(isIdOrPwErrorProvider);

    if (!_initialized) {
      _initAutoLoginToggle(ref);
      _initialized = true;
    }

    final String email = ref.watch(emailProvider);
    final String domain = ref.watch(domainProvider);
    final String password = ref.watch(passwordProvider);
    final bool isAuto = ref.watch(autoLoginProvider);

    void onLoading() async {
      setState(() {
        isLoading = true;
      });
      await Future.delayed(const Duration(milliseconds: 500));
      setState(() {
        isLoading = false;
      });
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            resizeToAvoidBottomInset: false, // 키보드로 인한 레이아웃 리사이즈 방지
            appBar: Header(
              type: HeaderType.center_title,
              title: 'login'.i18n(),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 16.0),
                child: Column(
                  children: [
                    const Gap(115),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 이메일 입력 필드
                            Semantics(
                              textField: true,
                              label: "이메일 아이디를 입력해 주세요.",
                              child: EmailInput(
                                email: email,
                                domain: domain,
                                onChangeEmail: (String value) {
                                  ref.read(emailProvider.notifier).state =
                                      value;
                                  ref
                                      .read(isIdOrPwErrorProvider.notifier)
                                      .state = false;
                                },
                                onChangeDomain: (String value) {
                                  ref.read(domainProvider.notifier).state =
                                      value;
                                  ref
                                      .read(isIdOrPwErrorProvider.notifier)
                                      .state = false;
                                },
                                isError: isIdOrPwError,
                                isNoneGap: true,
                              ),
                            ),
                            // 비밀번호 입력 필드
                            const Gap(12.0),
                            Semantics(
                              label: "비밀번호를 입력해 주세요.",
                              textField: true,
                              child: Input(
                                design: InputDesign.contain,
                                hintText: "비밀번호를 입력해 주세요.",
                                value: password,
                                onChange: (String value) {
                                  ref.read(passwordProvider.notifier).state =
                                      value;
                                  ref
                                      .read(isIdOrPwErrorProvider.notifier)
                                      .state = false;
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter.deny(
                                      RegExp(r'\s')),
                                ],
                                isError: isIdOrPwError,
                                onSubmitted: (String value) {
                                  _login("${email}@${domain}", password);
                                },
                                type: InputType.password,
                                isNoneGap: true,
                              ),
                            ),
                            Gap(10.0),
                            // 자동 로그인 체크박스
                            GestureDetector(
                              onTap: () {
                                ref.read(autoLoginProvider.notifier).state =
                                    !isAuto;
                              },
                              child: Column(
                                children: [
                                  CheckBoxCustomInLogin(
                                    label: "로그인 상태 유지",
                                    onCheck: (bool value) async {
                                      ref
                                          .read(autoLoginProvider.notifier)
                                          .state = value;
                                      SharedPreferences prefs =
                                          await SharedPreferences.getInstance();
                                      prefs.setBool(AUTO_LOGIN_KEY, value);
                                    },
                                    isChecked: isAuto,
                                  ),
                                  if (isIdOrPwError) ...[
                                    const Gap(15),
                                    Center(
                                      child: Text(
                                        "아이디 또는 비밀번호가 일치하지 않습니다.",
                                        style: PlandarTextStyles.getTextStyle(
                                            PlandarTextStyle.body5, pink300),
                                      ),
                                    )
                                  ],
                                  const Gap(45),
                                  ButtonContainer(
                                    title: "로그인",
                                    onPress: () async {
                                      if (isLoading) return;
                                      onLoading();
                                      await _login(
                                          "${email}@${domain}", password);
                                    },
                                    disabled: email.isEmpty || password.isEmpty,
                                    isLoading: isLoading,
                                  ),
                                  const Gap(22),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ButtonText(
                                        title: "회원가입",
                                        onPress: () {
                                          ref
                                              .read(isIdOrPwErrorProvider
                                                  .notifier)
                                              .state = false;
                                          GoRouter.of(context)
                                              .pushNamed(signupFirstEmail);
                                        },
                                      ),
                                      const Gap(30),
                                      Text("|",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: grey400,
                                          )),
                                      const Gap(30),
                                      ButtonText(
                                        title: "계정 찾기",
                                        onPress: () {
                                          ref
                                              .read(isIdOrPwErrorProvider
                                                  .notifier)
                                              .state = false;
                                          GoRouter.of(context).pushNamed(
                                              findIdAndPasswordRouteName);
                                        },
                                      ),
                                    ],
                                  ),
                                  const Gap(75),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 0.0, horizontal: 16.0),
                                    child: Row(
                                      children: [
                                        // 왼쪽 선
                                        Expanded(
                                          child: Divider(
                                            color: grey600, // 원하시는 색으로
                                            thickness: 1, // 선 두께
                                          ),
                                        ),
                                        // OR 텍스트
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text(
                                            'OR',
                                            style:
                                                PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body2,
                                              grey600,
                                            ),
                                          ),
                                        ),
                                        // 오른쪽 선
                                        Expanded(
                                          child: Divider(
                                            color: grey600, // 원하시는 색으로
                                            thickness: 1, // 선 두께
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // 에러 메시지 표시
                          ],
                        ),
                      ),
                    ),
                    // 고정된 버튼들
                    Column(
                      children: [
                        Gap(12.0),
                        ButtonContainer(
                            type: ButtonContainerType.normal_no_bgcolor,
                            title: "지무사 전용 로그인",
                            textColor: blue500,
                            onPress: () async {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled:
                                    true, // 키보드 올라와도 시트가 밀리지 않도록
                                backgroundColor: white, // 모서리 둥글게 하려면 투명
                                builder: (context) {
                                  return DraggableScrollableSheet(
                                    initialChildSize: 0.8,
                                    minChildSize: 0.2,
                                    maxChildSize: 0.8,
                                    expand: false,
                                    builder: (context, scrollCtrl) {
                                      return Container(
                                        padding: EdgeInsets.only(
                                          left: 16,
                                          right: 16,
                                          top: 16,
                                          bottom: MediaQuery.of(context)
                                                  .viewInsets
                                                  .bottom +
                                              24,
                                        ),
                                        decoration: BoxDecoration(
                                          color: backColor2,
                                          borderRadius:
                                              const BorderRadius.vertical(
                                                  top: Radius.circular(16)),
                                        ),
                                        child: _ZimusaLoginForm(
                                            scrollCtrl: scrollCtrl),
                                      );
                                    },
                                  );
                                },
                              );
                            }),
                        const Gap(12.0),
                        const Gap(50),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          // '현재 환경: ',
                          '현재 환경: ${FlavorConfig.instance.name}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          // 'API URL:',
                          'API URL: ${FlavorConfig.instance.apiBaseUrl}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        // 환경에 따라 다른 UI 표시
                        // if (FlavorConfig.isDevelopment)
                        //   ElevatedButton(
                        //     onPressed: () {},
                        //     child: const Text('개발 전용 기능'),
                        //   ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _initAutoLoginToggle(WidgetRef ref) async {
    // SharedPreferences에서 값을 가져와서 autoLoginProvider 값을 초기화

    SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? isAutoEnabled = prefs.getBool(AUTO_LOGIN_KEY);

    if (isAutoEnabled == null) {
      // AUTO_LOGIN_KEY에 대한 값이 아직 저장되어 있지 않으면 true 값을 저장합니다.
      prefs.setBool(AUTO_LOGIN_KEY, true);
      ref.read(autoLoginProvider.notifier).state = true;
    } else {
      ref.read(autoLoginProvider.notifier).state = isAutoEnabled;
    }

    print("자동로그인 여부 가져오기");
    print(isAutoEnabled);
    // 아아 로그인 여부에 따라 UI를 업데이트합니다.
    // ㅇㅇ ㅇㅇ ㅇㅇㅇ
  }
}

Future<void> requestPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
    provisional: false,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }
}

class _ZimusaLoginForm extends ConsumerStatefulWidget {
  final ScrollController scrollCtrl;
  const _ZimusaLoginForm({required this.scrollCtrl});

  @override
  ConsumerState<_ZimusaLoginForm> createState() => _ZimusaLoginFormState();
}

class _ZimusaLoginFormState extends ConsumerState<_ZimusaLoginForm> {
  // 1) Controllers
  final TextEditingController _idCtrl = TextEditingController();
  final TextEditingController _pwCtrl = TextEditingController();

  bool _isLoading = false;
  bool _isError = false;
  bool _canSubmit = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadSavedManagerId();
  }

  Future<void> _loadSavedManagerId() async {
    final savedId = await storage.read(key: ZIMUSA_MANAGERID);
    loggerNoStack.d("??지무사 로그인 savedId : $savedId");
    if (mounted && savedId != null && savedId.isNotEmpty) {
      setState(() {
        _idCtrl.text = savedId;
        _updateCanSubmit(); // 버튼 활성화도 같이 업데이트
      });
    }
  }

  @override
  void dispose() {
    _idCtrl.dispose();
    _pwCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    final id = _idCtrl.text.trim();
    final pw = _pwCtrl.text;
    final zimusaAccessToken = await storage.read(key: ZIMUSA_ACCESS_TOKEN_KEY);
    loggerNoStack.f("🟢 지무사 로그인 zimusaAccessToken : $zimusaAccessToken");

    // 아이디/비번 비어있다면 무시
    if (id.isEmpty || pw.isEmpty) return;

    // 로딩 표시
    setState(() => _isLoading = true);

    // 2) 클릭 시 로그 출력
    loggerNoStack.i("🟢 지무사 로그인 버튼 클릭 :: ID: $id / PW: $pw");

    try {
      // 3) 실제 로그인 호출
      await ref.read(zimusaLoginProvider.notifier).login(
            id: id,
            password: pw,
          );

      final errorCode = ref.read(zimusaLoginProvider).code;
      loggerNoStack.w('❗지무사 로그인 버튼 클릭 errorCode: $errorCode');

      switch (errorCode) {
        case 'M002':
          // 비밀번호 불일치
          loggerNoStack.d("🔴지무사 로그인 실패 M002");
          setState(() {
            _isError = true;
            // 입력 필드는 그대로 두고 에러만 표시
          });
          return;

        case 'M016':
          // 지무사 아이디를 찾을 수 없습니다. 관리자에게 문의 바랍니다.
          setState(() {
            loggerNoStack.d("🔴지무사 로그인 실패 M016");
            _isError = true;
            // 입력 필드는 그대로 두고 에러만 표시
          });
          return;

        case 'S200':
          // 성공
          loggerNoStack.d(" 🟢지무사 로그인 성공");
          // 성공 시 토큰 저장
          storage.write(key: ZIMUSA_MANAGERID, value: id);
          loggerNoStack.d("??지무사 로그인 성공 id : $id");
          storage.read(key: ZIMUSA_MANAGERID).then((value) {
            loggerNoStack.d("??지무사 로그인 성공 id : $value");
          });
          final zimusaAccessToken = ref.read(zimusaLoginProvider).zimusaToken;
          loggerNoStack
              .d("??지무사 로그인 성공 zimusaAccessToken : $zimusaAccessToken");

          if (zimusaAccessToken != null) {
            // await storage.write(key: ZIMUSA_ACCESS_TOKEN_KEY, value: "Bearer ${zimusaAccessToken}");
            // 성공 시 화면 전환
            context.pop();
            context.pushNamed(zimusaManagerRouteName, queryParameters: {
              "zimusaAccessToken": zimusaAccessToken,
            });
          } else {
            loggerNoStack.d("??지무사 로그인 실패");
          }
      }
    } on Exception {
      // 실패 시 에러 플래그
      setState(() => _isError = true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return Container(
            color: backColor2,
            child: ListView(
              controller: widget.scrollCtrl,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              children: [
                // 드래그 핸들러
                Center(
                  child: Container(
                    width: 52,
                    height: 4,
                    decoration: BoxDecoration(
                      color: grey300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const Gap(50),
                Center(
                  child: Text(
                    '지무사 전용 로그인',
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head3, white),
                  ),
                ),
                const Gap(50),

                // ID 입력
                Semantics(
                  label: "지무사 아이디를 입력해 주세요.",
                  textField: true,
                  child: Input(
                    design: InputDesign.contain,
                    controller: _idCtrl,
                    hintText: "지무사 아이디를 입력해 주세요.",
                    value: _idCtrl.text,
                    type: InputType.normal,
                    isError: _isError,
                    onChange: (value) {
                      _idCtrl.text = value;
                      if (_isError) setState(() => _isError = false);
                      _updateCanSubmit();
                    },
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'\s')),
                    ],
                    isNoneGap: true,
                  ),
                ),
                const Gap(12),

                // PW 입력
                Semantics(
                  label: "비밀번호를 입력해 주세요.",
                  textField: true,
                  child: Input(
                    design: InputDesign.contain,
                    hintText: "비밀번호를 입력해 주세요.",
                    value: _pwCtrl.text,
                    type: InputType.password,
                    isError: _isError,
                    onChange: (value) {
                      _pwCtrl.text = value;
                      if (_isError) setState(() => _isError = false);
                      _updateCanSubmit();
                    },
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'\s')),
                    ],
                    isNoneGap: true,
                  ),
                ),

                // 에러 메시지

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 35.0),
                  child: Center(
                    child: _isError
                        ? Text(
                            "아이디 또는 비밀번호가 일치하지 않습니다.",
                            style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body5, pink300),
                          )
                        : Text(
                            "",
                            style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body5, grey300),
                          ),
                  ),
                ),

                // 로그인 버튼
                ButtonContainer(
                  type: ButtonContainerType.deep,
                  title: "지무사 로그인",
                  onPress: _onSubmit,
                  disabled: !_canSubmit,
                  isLoading: _isLoading,
                ),
              ],
            ),
          );
        });
  }

  void _updateCanSubmit() {
    final id = _idCtrl.text.trim();
    final pw = _pwCtrl.text;
    final next = id.isNotEmpty && pw.isNotEmpty;
    if (next != _canSubmit) {
      setState(() => _canSubmit = next);
    }
    // 입력이 바뀌면 에러 리셋
    if (_isError) setState(() => _isError = false);
  }
}
