import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/my_info/model/zimusa_pw_confirm.dart';
import 'package:plandar/member/view/my_info/provider/zimusa_provider.dart';

class ZimusaPWSettingScreen extends ConsumerStatefulWidget {
  final String zimusaId;

  const ZimusaPWSettingScreen({
    Key? key,
    required this.zimusaId,
  }) : super(key: key);

  @override
  ConsumerState<ZimusaPWSettingScreen> createState() => _ZimusaPWSettingScreenState();
}

class _ZimusaPWSettingScreenState extends ConsumerState<ZimusaPWSettingScreen> {
  String _currentPw = '';
  bool _isPwInput = false;

  String? _failedPw;
  bool _isPasswordError = false;

  @override
  void initState() {
    super.initState();
    loggerNoStack.f('🟢 zimusaId :: ${widget.zimusaId}');
  }

  @override
  Widget build(BuildContext context) {
    final zimusaState = ref.watch(zimusaPWSettingProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: '비밀번호 변경',
        onBack: () => context.pop(),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(), // 배경 터치 시 키보드 숨김
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    const Gap(30),
                    Input(
                      design: InputDesign.contain,
                      hintText: '기존 비밀번호를 입력해 주세요.',
                      type: InputType.password,
                      value: _currentPw,
                      isError: _isPasswordError,
                      errorText: '입력하신 비밀번호가 일치하지 않습니다.',
                      onChange: (value) {
                        setState(() {
                          _currentPw = value;
                          _isPwInput = value.isNotEmpty;
                          if (_isPasswordError && value != _failedPw) {
                            _isPasswordError = false;
                          }
                        });
                      },
                    ),
                    const Gap(50),
                    GestureDetector(
                      onTap: () async {
                        await ref
                            .read(zimusaPWSettingProvider.notifier)
                            .getTemporaryPassword(zimusaId: widget.zimusaId);
                        showToast(
                          context,
                          '등록된 이메일 주소로 임시비밀번호가 발송되었습니다.',
                          PopupToastType.normal,
                        );
                      },
                      child: Text(
                        '비밀번호를 잊으셨나요?',
                        style: PlandarTextStyles.getTextStyle(
                          PlandarTextStyle.body2,
                          grey300,
                        ).copyWith(
                          decoration: TextDecoration.underline,
                          decorationThickness: 1,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 30.0),
                  child: ButtonContainer(
                    title: '다음',
                    disabled: !_isPwInput,
                    onPress: () async {
                      await ref.read(zimusaPWSettingProvider.notifier).confirmPassword(
                            zimusaId: widget.zimusaId,
                            body: ZimusaPWRequest(password: _currentPw),
                          );

                      final errorCode = ref.read(zimusaPWSettingProvider).code;
                      loggerNoStack.w('❗️confirmPassword errorCode: $errorCode');

                      switch (errorCode) {
                        case 'M002':
                          setState(() {
                            _failedPw = _currentPw;
                            _isPasswordError = true;
                          });
                          return;
                        case 'S200':
                          context.pushNamed(
                            zimusaPWChangeRouteName,
                            queryParameters: {'zimusaId': widget.zimusaId},
                          );
                          return;
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
