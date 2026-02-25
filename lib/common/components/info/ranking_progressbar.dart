import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/plandar_math.dart';
import 'package:plandar/plandar/view/plandar_animated_progressbar.dart';

class RankingProgressBar extends StatelessWidget {
  final String brandName;
  final String storeName;
  final String nickname;
  final String percent;
  final int rankCount;

  const RankingProgressBar({
    Key? key,
    required this.brandName,
    required this.storeName,
    required this.nickname,
    required this.percent,
    required this.rankCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$brandName $storeName",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, white),
              ),
              Gap(5),
              Text(
                nickname,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, white),
              ),
            ],
          ),
        ),
        Gap(5),
        LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                // 프로그레스 바 배경
                Container(
                  height: 4,
                  width: constraints.maxWidth,
                  clipBehavior: Clip.hardEdge, // 오버플로우 방지
                  decoration: BoxDecoration(
                    color: backColor2,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                  child: PlandarAnimatedProgressBar(
                    percentage: PlandarMath().convertPercentage(percent),
                    color: getProgressBarColor(rankCount), // 동적 색상 적용
                    backgroundColor: backColor2,
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  // rankCount에 따른 색상 선택 함수
  static Color getProgressBarColor(int rankCount) {
    switch (rankCount) {
      case 1:
        return yellow500;
      case 2:
        return grey100;
      case 3:
        return brown;
      default:
        return grey600;
    }
  }
}
