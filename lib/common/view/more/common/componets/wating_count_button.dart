import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/style/text_style.dart';

// 미사용
class WaitingCountButton extends StatelessWidget {
  final String count;
  final VoidCallback onTap;

  const WaitingCountButton({
    Key? key,
    required this.count,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 27,
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.transparent, // 투명 배경
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: blue200),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // 내용에 맞게 크기 조절
          children: [
            Text(
              "신청내역",
              style: PlandarTextStyles.getTextStyle(
                PlandarTextStyle.body7,
                blue200,
              ),
            ),
            const SizedBox(width: 4), // 텍스트와 동그라미 사이 간격
            if (count != "0")
              Container(
                width: 16, // width 증가
                height: 16, // height 증가
                decoration: BoxDecoration(
                  color: blue200, // 동그라미 배경색
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(2.0), // 텍스트 주변 패딩
                  child: Text(
                    count,
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body7,
                      Colors.white, // 숫자 흰색
                    ).copyWith(fontSize: 8), // 폰트 크기 조정
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
