import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/regex_info.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/mail_certification/view/find_password_screen.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';

final passwordProvider = StateProvider<String>((ref) => "");
final newPasswordProvider = StateProvider<String>((ref) => "");
final regexProvider = StateProvider<bool>((ref) => false);
final dio = Dio();

class FindPasswordNewScreen extends ConsumerWidget {
  const FindPasswordNewScreen({Key? key, this.extra}) : super(key: key);
  final String? extra;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String email = GoRouterState.of(context).extra! as String;
    print("받은 이메일값은? : $email");
    final String password = ref.watch(passwordProvider);
    final String newPassword = ref.watch(newPasswordProvider);
    final bool regex = ref.watch(regexProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "비밀번호 재설정",
        onBack: () async {
          ref.read(signupEmailCertificationProvider.notifier).state = false;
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
                children: [
                  Input(
                      hintText: "새로운 비밀번호를 입력해 주세요.",
                      value: password,
                      onChange: (String value) {
                        ref.read(passwordProvider.notifier).state = value;
                      },
                      type: InputType.password),
                  Input(
                      hintText: "새로운 비밀번호를 다시 입력해 주세요.",
                      value: newPassword,
                      onChange: (String value) {
                        ref.read(newPasswordProvider.notifier).state = value;
                      },
                      type: InputType.password),
                  Gap(10.0),
                  RegexInfo(
                      pw: password,
                      confirmPw: newPassword,
                      onGetResult: (bool result) {
                        ref.read(regexProvider.notifier).state = result;
                      }),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                  title: "다음",
                  disabled: !regex,
                  onPress: () async {
                    print("버튼을 클릭하였다");
                    print("email : $email, password : $password");
                    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
                    final resp = await repository.findPassword(email: email, password: password);
                    if (resp.message == "success") {
                      context.pushNamed(findPasswordNewCompleteRouteName);
                    } else {
                      print("비밀번호 변경 실패");
                    }
                  },
                  // disabled: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
