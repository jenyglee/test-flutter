import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/divide_title.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/theme/item/mode_button.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "테마 설정",
        onBack: () {
          context.pop();
        },
      ),
      backgroundColor: black,
      body: SafeArea(
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: CustomThemeMode.themeMode,
          builder: (context, mode, child) {
            return Column(
              children: [
                Gap(5.0),
                DivideTitle(content: "기본"),
                Gap(30.0),
                // TODO : 시스템 설정에서 테마 불러오기
                ModeButton(
                  imgPath:
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/theme_system.svg",
                  title: "시스템 설정 모드",
                  id: 1,
                  onSelect: (int id) {},
                  selected: false,
                ),
                Gap(30.0),
                ModeButton(
                  imgPath:
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/theme_light.svg",
                  title: "라이트 모드",
                  id: 2,
                  onSelect: (int id) {
                    CustomThemeMode.changeLight();
                  },
                  selected: mode == ThemeMode.light,
                ),
                Gap(30.0),
                ModeButton(
                  imgPath:
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/theme_dark.svg",
                  title: "다크 모드",
                  id: 3,
                  onSelect: (int id) {
                    CustomThemeMode.changeDark();
                  },
                  selected: mode == ThemeMode.dark,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _itemComp({required String content}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: white,
            ),
          ),
        ),
        const Gap(8.0),
        Expanded(
          child: Text(
            content,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, white),
          ),
        ),
      ],
    );
  }
}
