import 'dart:math';
import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class MarketingOrderStatusButton extends StatelessWidget {
  final String status;

  const MarketingOrderStatusButton({
    Key? key,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // status에 따라 표시할 텍스트 결정
    String displayText;
    if (status == "COMPLETE") {
      displayText = "완료";
    } else if (status == "WAITING") {
      displayText = "대기";
    } else {
      displayText = status;
    }

    // '대기'인 경우에만 border를 지정합니다.
    final border = displayText == "대기" ? Border.all(color: grey300) : null;

    return Container(
      // 고정 높이 제거, 필요시 최소 높이만 지정 (예: minHeight: 25)
      constraints: const BoxConstraints(minHeight: 25),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: displayText == "대기" ? black : indigoa800,
        borderRadius: BorderRadius.circular(14),
        border: border,
      ),
      child: Center(
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: min(MediaQuery.of(context).textScaleFactor, 1.2),
          ),
          child: Text(
            displayText,
            style: displayText == "대기"
                ? PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey300)
                : PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, Colors.white),
          ),
        ),
      ),
    );
  }
}
