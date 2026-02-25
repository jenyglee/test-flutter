import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/network/api_router.dart';

final dio = Dio();
late final passwordProvider = StateProvider<String>((ref) => "");
late final isPasswordErrorProvider = StateProvider<bool>((ref) => false);

class MoreSecurityPasswordScreen extends ConsumerStatefulWidget {
  const MoreSecurityPasswordScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MoreSecurityPasswordScreenState();
}

class _MoreSecurityPasswordScreenState extends ConsumerState<MoreSecurityPasswordScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(passwordProvider.notifier).state = "";
      ref.read(isPasswordErrorProvider.notifier).state = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    late final passwordValue = ref.watch(passwordProvider);
    late final isPasswordError = ref.watch(isPasswordErrorProvider);

    Future<void> onConfirm() async {
      print("confirm 클릭됨");
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        print("내가 입력한 패스워드 : ${passwordValue}");
        final response = await repository.confirmPassword(passowrd: passwordValue);
        print("response.data : ${response.code}");
        if (response.code == "S200") {
          print("비밀번호를 채크하자");
          context.pushNamed(moreSecurityPasswordNewRouteName);
        }
      } on DioException catch (e) {
        print("비밀번호 수정 에러 ${e.response!.data["code"]}");
        if (e.response!.data["code"] == "M002") {
          print("비밀번호 수정에러");
          ref.read(isPasswordErrorProvider.notifier).state = true;
          // ref.read(passwordProvider.notifier).state = "";
        }
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "비밀번호 변경",
        onBack: () async {
          ref.read(passwordProvider.notifier).state = "";
          ref.read(isPasswordErrorProvider.notifier).state = false;
          print("백 버튼 눌렀음?");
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
                  const Gap(30.0),
                  Input(
                      design: InputDesign.contain,
                      hintText: "기존 비밀번호를 입력해 주세요.",
                      value: passwordValue,
                      onChange: (String value) async {
                        ref.read(passwordProvider.notifier).state = value;
                        print("passwordValue : ${passwordValue}");
                        if (value.isEmpty) {
                          print("여기 안오나");
                          ref.read(isPasswordErrorProvider.notifier).state = false;
                        }
                      },
                      isError: isPasswordError,
                      errorText: "입력하신 비밀번호가 일치하지 않습니다.",
                      type: InputType.password),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                    title: "다음",
                    disabled: passwordValue.isEmpty ? true : false,
                    onPress: () async {
                      print("버튼 클릭됨");
                      await onConfirm();
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
