import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/member/view/find/template/id_template.dart';
import 'package:plandar/member/view/find/template/password_template.dart';

import '../signup/provider/reset_state.dart';

List<ButtonToggleModel> buttonToggles = [
  ButtonToggleModel(0, "아이디 찾기"),
  ButtonToggleModel(1, "비밀번호 찾기"),
];

class FindIdAndPasswordScreen extends ConsumerStatefulWidget {
  // 초기 탭 값을 전달받음. 기본값은 "아이디 찾기"
  final String initialTab;
  const FindIdAndPasswordScreen({Key? key, this.initialTab = "아이디 찾기"}) : super(key: key);

  @override
  ConsumerState<FindIdAndPasswordScreen> createState() => _FindIdAndPasswordScreenState();
}

class _FindIdAndPasswordScreenState extends ConsumerState<FindIdAndPasswordScreen> {
  late String toggleValue;

  @override
  void initState() {
    super.initState();
    // 생성자에서 전달받은 초기 탭 값을 사용
    toggleValue = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        ResetState.resetPhoneCertificationState(ref);
        context.pop();
        return Future.value(true);
      },
      child: Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          onBack: () async {
            ResetState.resetPhoneCertificationState(ref);
            context.pop();
          },
          title: "ID/PW 찾기",
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              ButtonToggle(
                type: ButtonToggleType.line,
                tabList: buttonToggles,
                onPress: (String value) {
                  if (value == "비밀번호 찾기") {
                    ResetState.resetPhoneCertificationState(ref);
                  }
                  setState(() {
                    toggleValue = value;
                  });
                },
                value: toggleValue,
              ),
              const Gap(24.0),
              if (toggleValue == "아이디 찾기")
                PhoneInputWithCertification()
              else if (toggleValue == "비밀번호 찾기")
                PasswordTemplate(),
            ],
          ),
        ),
      ),
    );
  }
}
