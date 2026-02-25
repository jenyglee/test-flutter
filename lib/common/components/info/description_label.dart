import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class DescriptionLabel extends StatelessWidget {
  final String content;
  final String labelText;
  final void Function()? onPress;
  final bool? showArrow;
  final Color? color;

  const DescriptionLabel({
    super.key,
    required this.content,
    required this.labelText,
    this.onPress,
    this.showArrow,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final labelWidthScale = MediaQuery.textScalerOf(context).scale(60);
    final contentWidthScale = MediaQuery.of(context).size.width - labelWidthScale - 80;

    return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return GestureDetector(
            onTap: onPress,
            child: Container(
              color: Colors.transparent,
              width: MediaQuery.of(context).size.width,
              // height: 46.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: labelWidthScale,
                        child: Text(
                          labelText!,
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: SizedBox(
                          width: contentWidthScale,
                          child: Text(
                            content,
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body5,
                              color ?? white,
                            ),
                            maxLines: 3, // 최대 두 줄로 설정
                            overflow: TextOverflow.ellipsis, // 넘치는 부분은 생략 부호로 처리
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (showArrow == true)
                    Semantics(
                      label: "화살표",
                      child: SvgPicture.asset(
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg'),
                    ),
                ],
              ),
            ),
          );
        });
  }
}
