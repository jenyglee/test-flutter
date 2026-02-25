import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class SimpleApplyStatusButton extends StatelessWidget {
  final String status;
  final Color statusColor;

  const SimpleApplyStatusButton({
    Key? key,
    required this.status,
    required this.statusColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (status == "승인 대기") {
      return Container(
        // 고정 높이 제거
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: black, // 상태별 색상
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: grey300),
        ),
        child: Center(
          child: Text(
            status,
            style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body7,
              grey300,
            ),
          ),
        ),
      );
    } else {
      return Container(
        // 고정 높이 제거
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: statusColor, // 상태별 색상
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            status,
            style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body7,
              Colors.white,
            ),
          ),
        ),
      );
    }
  }
}
