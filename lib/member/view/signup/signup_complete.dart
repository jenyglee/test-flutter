import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common/components/bar/step_progress_bar.dart';
import '../../../common/layout/header.dart';

class SignupCompleteScreen extends StatelessWidget {
  const SignupCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.pushReplacementNamed(loginRouteName);
        return Future.value(true);
      },
      child: Scaffold(
        appBar: Header(
          type: HeaderType.none,
        ),
        backgroundColor: black,
        body: Column(
          children: [
            const StepProgressBar(
              currentStep: 3,
              totalSteps: 3,
            ),
            Expanded(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Semantics(
                            label: "회원가입 완료 채크 아이콘",
                            child: SvgPicture.asset("assets/icons/dark/check_active.svg"),
                          ),
                          const Gap(8.0),
                          Text(
                            "회원가입 완료",
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, grey100),
                          ),
                          const Gap(8.0),
                          Text(
                            "로그인 후 다양한 플랜더 서비스를 이용해보세요.",
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey100),
                          ),
                        ],
                      ),
                      const Gap(30.0)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          bottom: true,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 32.0, left: 16.0, right: 16.0),
            child: ButtonContainer(
              type: ButtonContainerType.deep,
              title: "로그인 페이지로 이동",
              onPress: () {
                context.pushReplacementNamed(loginRouteName);
                // context.goNamed(loginRouteName);
              },
            ),
          ),
        ),
      ),
    );
  }
}
