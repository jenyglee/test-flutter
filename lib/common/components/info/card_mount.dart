import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

class CardMount extends StatelessWidget {
  final String title;
  final String mount;

  CardMount({
    super.key,
    required this.title,
    required this.mount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                mount,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, white).copyWith(
                  height: 0.0,
                ),
              ),
              Gap(4.0),
              Text(
                "원",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
