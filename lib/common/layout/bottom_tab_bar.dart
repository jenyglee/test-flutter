import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/bottom_tabs.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomTabBar extends ConsumerWidget {
  final int? index;
  final void Function(int) onTab;

  BottomTabBar({
    this.index,
    Key? key,
    required this.onTab,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final currentIndex = ref.watch(templateNumberProvider);

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          decoration: BoxDecoration(border: Border(top: BorderSide(width: 0.5, color: grey600))),
          child: BottomNavigationBar(
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedLabelStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, blue100),
            unselectedLabelStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
            currentIndex: index!,
            // currentIndex: currentIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (int index) {
              onTab(index);
            },
            items: BOTTOM_TABS.asMap().entries.map((entry) {
              int idx = entry.key;
              TabInfo e = entry.value;

              String iconPath;

              if (mode == ThemeMode.light) {
                iconPath = index == idx ? e.activeLight : e.inactiveLight;
              } else {
                iconPath = index == idx ? e.activeDark : e.inactiveDark;
              }

              return BottomNavigationBarItem(
                  icon: Column(children: [
                    Semantics(label: "하단 아이콘", child: SvgPicture.asset(iconPath)),
                    // Gap(10.0),
                  ]),
                  label: e.label);
            }).toList(),
          ),
        );
      },
    );
  }
}
