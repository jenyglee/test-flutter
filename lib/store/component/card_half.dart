import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';

class CardHalf extends StatelessWidget {
  final String title;
  final int mount;
  const CardHalf({
    super.key,
    required this.title,
    required this.mount,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: backColor2,
          borderRadius: BorderRadius.circular(10.0), // 원하는 값으로 둥글게 설정
        ),
        padding: const EdgeInsets.only(top: 13.0, right: 13.0, bottom: 15.0, left: 9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
            ),
            Gap(6.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  NumberFormat('#,###').format(mount),
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.head1,
                    white,
                  ),
                ),
                Gap(4.0),
                Text(
                  "원",
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body4,
                    grey300,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
