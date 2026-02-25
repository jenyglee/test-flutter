import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/regex_info.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/network/api_router.dart';

final passwordProvider = StateProvider<String>((ref) => "");
final newPasswordProvider = StateProvider<String>((ref) => "");
final regexProvider = StateProvider<bool>((ref) => false);

class MoreSecurityPasswordNewScreen extends ConsumerStatefulWidget {
  const MoreSecurityPasswordNewScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MoreSecurityPasswordNewScreenState();
}

class _MoreSecurityPasswordNewScreenState extends ConsumerState<MoreSecurityPasswordNewScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(passwordProvider.notifier).state = "";
      ref.read(newPasswordProvider.notifier).state = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final String password = ref.watch(passwordProvider);
    final String newPassword = ref.watch(newPasswordProvider);
    final bool regex = ref.watch(regexProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "비밀번호 변경",
        onBack: () async {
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
                  Gap(30.0),
                  Input(
                      design: InputDesign.contain,
                      hintText: "새로운 비밀번호를 입력해 주세요.",
                      value: password,
                      onChange: (String value) {
                        ref.read(passwordProvider.notifier).state = value;
                      },
                      type: InputType.password),
                  Gap(16.0),
                  Input(
                      design: InputDesign.contain,
                      hintText: "새로운 비밀번호를 다시 한번 입력해 주세요.",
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
                    final dio = Dio();
                    dio.interceptors.add(CustomInterceptor(storage: storage));
                    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
                    try {
                      print("비밀번호값 : $password");
                      print("비밀번호 변경 요청");
                      final resp = await repository.updateMyPassword(password: password);
                      if (resp.message == "success") {
                        context.replaceNamed(moreSecurityPasswordNewCompleteRouteName);
                      } else {
                        print("비밀번호 변경 실패");
                      }
                    } on DioException catch (e) {
                      print("에러내용");
                      print(e);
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
