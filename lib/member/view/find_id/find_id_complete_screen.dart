import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/info/text_complete.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';

import '../../../mail_certification/view/find_password_screen.dart';

class FindIdCompleteScreen extends StatelessWidget {
  const FindIdCompleteScreen({Key? key, this.extra}) : super(key: key);
  final String? extra;

  @override
  Widget build(BuildContext context) {
    final String extraString = GoRouterState.of(context).extra! as String;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextComplete(
                    firstLine: "아이디 찾기를 완료하였습니다.", secondLine: "${extraString}" ?? "아이디가 없습니다"),
              ),
              Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      context.pushReplacementNamed(findIdAndPasswordRouteName, queryParameters: {
                        "initialTab": "비밀번호 찾기",
                      });
                    },
                    child: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.symmetric(vertical: 6.5, horizontal: 7.5),
                      child: ButtonText(
                        title: "비밀번호 찾기",
                        onPress: () async {
                          context
                              .pushReplacementNamed(findIdAndPasswordRouteName, queryParameters: {
                            "initialTab": "비밀번호 찾기",
                          });
                        },
                        underline: true,
                      ),
                    ),
                  ),
                  Gap(16.0),
                  ButtonContainer(
                      type: ButtonContainerType.deep,
                      title: "로그인 페이지로 이동",
                      onPress: () {
                        context.replaceNamed(loginRouteName);
                      }),
                  Gap(30.0),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
