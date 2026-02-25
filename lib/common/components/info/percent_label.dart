import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';

class PercentLabel extends StatelessWidget {
  const PercentLabel({
    super.key,
    required this.value,
  });

  final int? value;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: 55.0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (value != 0)
                Semantics(
                  label: value! < 0 ? "하락" : "상승",
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4.0),
                    child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_${value! < 0 ? "low" : "high"}.svg",
                    ),
                  ),
                ),
              if (value == 0) Gap(0.0), // '-%'일 경우 라벨이 우측 끝으로 밀리도록
              Text(
                "${value != 0 ? value?.abs() : "-"}%",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9,
                    value != 0 ? (value! < 0 ? blue100 : pink300) : grey400),
                overflow: TextOverflow.ellipsis, // 텍스트 넘침 방지를 위해 추가
                textAlign: TextAlign.end, // 텍스트를 오른쪽 정렬
              ),
            ],
          ),
        );
      },
    );
  }
}
