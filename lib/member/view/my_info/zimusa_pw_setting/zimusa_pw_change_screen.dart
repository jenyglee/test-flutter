import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/card_zimusa_id_info.dart';
import 'package:plandar/common/components/info/regex_info.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/my_info/model/zimusa_pw_confirm.dart';
import 'package:plandar/member/view/my_info/provider/zimusa_provider.dart';

/// 기존 Screen에서 사용하는 예시
class ZimusaPWChangeScreen extends ConsumerStatefulWidget {
  final String zimusaId;

  const ZimusaPWChangeScreen({
    required this.zimusaId,
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<ZimusaPWChangeScreen> createState() => _ZimusaPWChangeScreen();
}

class _ZimusaPWChangeScreen extends ConsumerState<ZimusaPWChangeScreen> {
  @override
  void initState() {
    super.initState();
    loggerNoStack.f('🟢 zimusaId :: ${widget.zimusaId}');
  }

  // 1) 로컬 상태로 선언
  String password = "";
  String newPassword = "";
  bool regex = false;

  @override
  Widget build(BuildContext context) {
    final zimusaState = ref.watch(zimusaPWChangeProvider);
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "비밀번호 설정",
        onBack: () => context.pop(),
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

                  // 2) 입력값 변경 시 상태 갱신
                  Input(
                    design: InputDesign.contain,
                    hintText: "새로운 비밀번호를 입력해 주세요.",
                    value: password,
                    onChange: (val) {
                      setState(() {
                        password = val;
                      });
                    },
                    type: InputType.password,
                  ),
                  const Gap(16.0),
                  Input(
                    design: InputDesign.contain,
                    hintText: "비밀번호를 다시 한번 입력해 주세요.",
                    value: newPassword,
                    onChange: (val) {
                      setState(() {
                        newPassword = val;
                      });
                    },
                    type: InputType.password,
                  ),
                  const Gap(10.0),

                  // 3) onGetResult 에서 regex 업데이트
                  RegexInfo(
                    pw: password,
                    confirmPw: newPassword,
                    onGetResult: (result) {
                      setState(() {
                        loggerNoStack.i("정규식 결과: $result");
                        regex = result;
                      });
                    },
                  ),
                ],
              ),

              // 4) 버튼 활성/비활성 반영
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                  title: "다음",
                  disabled: !regex,
                  onPress: () async {
                    loggerNoStack.i("🟢버튼 클릭");
                    loggerNoStack.i("🟢비밀번호: $password");
                    loggerNoStack.i("🟢새 비밀번호: $newPassword");

                    await ref.read(zimusaPWChangeProvider.notifier).updatePassword(
                          zimusaId: widget.zimusaId,
                          body: ZimusaPWRequest(password: newPassword),
                        );

                    final code = ref.read(zimusaPWChangeProvider).code;
                    loggerNoStack.w('❗️confirmPassword errorCode: $code');

                    switch (code) {
                      case 'S200':
                        // 성공
                        await showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (_) {
                              return PopupBasic(
                                  title: "비밀번호 변경 완료",
                                  content: "${widget.zimusaId} 계정의\n비밀번호 설정이 완료되었습니다.",
                                  buttonTextFirst: "확인",
                                  onPressFirst: () async {
                                    loggerNoStack.i("🟢확인 버튼 클릭");
                                    context.pop();
                                    context.pop();
                                    context.pop();
                                  });
                            });
                        loggerNoStack.i("🟢비밀번호 변경 성공");

                        return;
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
