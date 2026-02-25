// 커스텀 상태 버튼 위젯
import 'package:flutter/material.dart';
import 'package:plandar/common/style/text_style.dart';

class StatusButton extends StatelessWidget {
  final String status;
  final Color statusColor;
  final Color textColor;
  final VoidCallback? onTap; // optional onTap callback

  const StatusButton({
    Key? key,
    required this.status,
    required this.statusColor,
    required this.textColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonContent = Container(
      height: 26, // 고정 높이
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: textColor,
          width: 0.5,
        ),
      ),
      child: Center(
        child: Text(
          status,
          style: PlandarTextStyles.getTextStyle(
            PlandarTextStyle.body7,
            textColor,
          ),
        ),
      ),
    );

    // onTap이 제공되면 GestureDetector로 감싸고, 그렇지 않으면 그냥 반환
    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: buttonContent,
      );
    } else {
      return buttonContent;
    }
  }
}
