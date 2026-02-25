import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ButtonCircle extends StatelessWidget {
  final void Function() onPress;

  final int count;

  const ButtonCircle({
    super.key,
    required this.onPress,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: onPress,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 60.0, vertical: 12.0),
              color: backColor2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3.0, vertical: 2.5),
                child: Row(
                  children: [
                    Semantics(
                      label: "댓글 이미지",
                      child: SvgPicture.asset(
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/chat_default.svg"),
                    ),
                    Gap(5.0),
                    Semantics(
                      label: "댓글이 ${count.toString()}개 달렸습니다",
                      child: MediaQuery(
                        data: MediaQuery.of(context).copyWith(
                          textScaler: const TextScaler.linear(1.0),
                        ),
                        child: Text(
                          count.toString(),
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, grey400),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
