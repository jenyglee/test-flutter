import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/info/description_graph_price.dart';
import 'package:plandar/common/components/info/description_price.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/template/component/result_value.dart';

class WorkComp extends StatelessWidget {
  final int current;
  final int goal;
  final int distance;
  final int percent;
  final double targetGraphPercent;
  final double monthGraphPercent;

  const WorkComp({
    super.key,
    required this.current,
    required this.goal,
    required this.distance,
    required this.percent,
    required this.targetGraphPercent,
    required this.monthGraphPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Work",
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: DescriptionGraphPrice(
            labelText: "목표 매출",
            amount: goal,
            size: DescriptionGraphPriceSize.large,
            percentage: targetGraphPercent,
            color: yellow500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: DescriptionGraphPrice(
            labelText: "이달 매출",
            amount: current,
            size: DescriptionGraphPriceSize.small,
            percentage: monthGraphPercent,
          ),
        ),
        Gap(10.0),
        ResultValue(value: distance, percent: percent)
      ],
    );
  }
}
