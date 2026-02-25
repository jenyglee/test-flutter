import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../common/const/colors.dart';

class EmailInput extends StatelessWidget {
  final String email;
  final String domain;
  final void Function(String value) onChangeEmail;
  final void Function(String value) onChangeDomain;
  final bool isError;
  final bool isNoneGap;
  final bool? isEnableInputEmail;
  final bool? readOnly;

  const EmailInput({
    super.key,
    required this.email,
    required this.domain,
    required this.onChangeEmail,
    required this.onChangeDomain,
    this.isError = false,
    this.isNoneGap = false,
    this.isEnableInputEmail = true,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Row(
          children: [
            Expanded(
              child: Semantics(
                label: "이메일 입력",
                child: Input(
                  readOnly: readOnly ?? false,
                  design: InputDesign.contain,
                  hintText: "이메일 입력해주세요.",
                  value: email,
                  onChange: onChangeEmail,
                  isError: isError,
                  isNoneGap: isNoneGap,
                  enabled: isEnableInputEmail ?? true,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  ],
                ),
              ),
            ),
            const Gap(10.0),
            Text(
              "@",
              style: PlandarTextStyles.getTextStyle(
                PlandarTextStyle.body2,
                grey600,
              ),
            ),
            const Gap(10.0),
            Expanded(
              child: Semantics(
                label: "이메일 도메인 주소 입력",
                child: Input(
                  readOnly: readOnly ?? false,
                  design: InputDesign.contain,
                  hintText: "도메인 선택",
                  value: domain == "직접 입력" ? "" : domain,
                  onChange: onChangeDomain,
                  isError: isError,
                  isNoneGap: isNoneGap,
                  enabled: isEnableInputEmail ?? true,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  ],
                  // suffixIcon 추가: 내부 테두리 오른쪽에 아이콘 배치
                  suffixIcon: GestureDetector(
                    onTap: isEnableInputEmail ?? true
                        ? () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return ModalBottom(
                                  title: "이메일 주소를 선택해주세요.",
                                  selectList: [
                                    InputSelectModel("naver.com"),
                                    InputSelectModel("hanmail.net"),
                                    InputSelectModel("nate.com"),
                                    InputSelectModel("gmail.com"),
                                    InputSelectModel("daum.net"),
                                  ],
                                  onPress: onChangeDomain,
                                  select: domain,
                                );
                              },
                            );
                          }
                        : null,
                    child: Semantics(
                      label: "화살표",
                      child: SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_bottom_44.svg',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
