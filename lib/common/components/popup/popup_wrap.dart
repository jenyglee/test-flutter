import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class PopupWrap extends StatelessWidget {
  final String title;
  final String content;

  const PopupWrap({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: black.withOpacity(1.0), // 반투명 배경
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return Center(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Semantics(
                            label: "엑스",
                            child: SvgPicture.asset(
                              "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg",
                            ),
                          )),
                    ],
                  ),
                  Gap(18.0),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                          ),
                          Gap(30.0),
                          Text(
                            content,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                          ),
                          Gap(60.0),
                          ButtonContainer(
                              title: "확인",
                              onPress: () {
                                Navigator.of(context).pop();
                              }),
                          Gap(30.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
