import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class TextComplete extends StatelessWidget {
  final String firstLine;
  final String? secondLine;

  TextComplete({
    super.key,
    required this.firstLine,
    this.secondLine,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Semantics(
                label: "체크",
                child: SvgPicture.asset("assets/icons/dark/check_active.svg"),
              ),
              Gap(8.0),
              DefaultTextStyle(
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                child: Text(
                  firstLine,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                ),
              ),
              if (secondLine != null)
                Column(
                  children: [
                    Gap(8.0),
                    DefaultTextStyle(
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                      child: Text(
                        secondLine!,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
