import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/text_complete.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';

class SignupTermsInfoCompleteScreen extends StatelessWidget {
  const SignupTermsInfoCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextComplete(
                  firstLine: "회원가입 완료",
                  secondLine: "",
                ),
              ),
              ButtonContainer(
                type: ButtonContainerType.deep,
                title: "로그인 페이지로 이동",
                onPress: () {
                  context.pushReplacementNamed(loginRouteName);
                },
              ),
              const Gap(30.0)
            ],
          ),
        ),
      ),
    );
  }
}
