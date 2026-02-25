import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeaderReplySub extends StatelessWidget {
  // 뒤로가기 버튼을 눌렀을 때 기능
  final void Function() onBack;
  const HeaderReplySub({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: onBack,
                    child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg",
                      semanticsLabel: '뒤로가기',
                    ),
                  ),
                  Text(
                    "답글",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_inactive.svg",
                        semanticsLabel: '닫기'),
                  )
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
