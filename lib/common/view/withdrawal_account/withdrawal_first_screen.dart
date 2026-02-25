import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/info/description_label.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/withdrawal_account/withdrawal_second_screen.dart';

class WithdrawalFirstScreen extends ConsumerStatefulWidget {
  final String email;
  const WithdrawalFirstScreen({super.key, required this.email});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WithdrawalFirstScreen();
}

class _WithdrawalFirstScreen extends ConsumerState<WithdrawalFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "이메일 아이디",
        onBack: () async {
          print("백 버튼 눌렀음?");
          context.pop();
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            Gap(30.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DescriptionLabel(
                    content: widget.email,
                    labelText: "Email ID",
                    showArrow: false,
                  ),
                  Gap(11.0),
                  Text(
                    "서비스 이용과정에서 등록된 이메일 계정은 \n직접 삭제 혹은 변경할 수 없습니다.",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                  )
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned(
                    bottom: 150.0,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: ButtonText(
                        title: '회원 탈퇴',
                        underline: true,
                        onPress: () async {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const WithdrawalSecondScreen(),
                          ));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
