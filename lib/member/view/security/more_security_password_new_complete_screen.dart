import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/text_complete.dart';
import 'package:plandar/common/const/router.dart';

class MoreSecurityPasswordNewCompleteScreen extends StatelessWidget {
  const MoreSecurityPasswordNewCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextComplete(firstLine: "비밀번호 변경을 완료하였습니다."),
              ),
              ButtonContainer(
                  type: ButtonContainerType.deep,
                  title: "로그인 페이지로 이동",
                  onPress: () {
                    context.pushNamed(loginRouteName);
                  }),
              Gap(30.0),
            ],
          ),
        ),
      ),
    );
  }
}
