import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/info/percent_label.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class ResultValue extends StatelessWidget {
  final int value;
  final int percent;
  final String unit;

  const ResultValue({
    super.key,
    required this.value,
    required this.percent,
    this.unit = "원",
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          NumberFormat('#,###').format(value),
          style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body4, percent < 0 ? blue100 : pink300),
        ),
        Gap(5.0),
        Text(
          unit,
          style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body4, percent < 0 ? blue100 : pink300),
        ),
        Gap(5.0),
        PercentLabel(value: percent)
      ],
    );
  }
}
