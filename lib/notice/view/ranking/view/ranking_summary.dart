// lib/common/widgets/ranking_summary.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/components/info/rank_board.dart';

class RankingSummary extends StatelessWidget {
  final String month;
  final String rankCount;
  final String description;
  final String message;
  final int upDownCount;
  final ThemeMode mode;
  final String brandName;
  final String storeName;
  final String nickname;
  final String percent;
  final String amount;
  final int categoryId;

  const RankingSummary({
    required this.month,
    required this.rankCount,
    required this.description,
    required this.message,
    required this.upDownCount,
    required this.mode,
    required this.brandName,
    required this.storeName,
    required this.nickname,
    required this.percent,
    required this.amount,
    required this.categoryId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 18.0),
        decoration: BoxDecoration(
          color: backColor2,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26.0),
              child: Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: grey700,
                      borderRadius: BorderRadius.circular(31.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          rankCount,
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1),
                        ),
                        Text(
                          "위",
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2),
                        )
                      ],
                    ),
                  ),
                  Gap(11.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            month,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, white),
                          ),
                          Text(
                            "월 최종 순위입니다",
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, white),
                          ),
                        ],
                      ),
                      Text(
                        message,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey300),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(10.0),
            Divider(height: 1.0, indent: 9.0),
            Gap(15.0),
            Padding(
              padding: const EdgeInsets.only(left: 23.0, right: 17.0),
              child: RankBoard(
                type: RankBoardType.total,
                upDownCount: upDownCount,
                brandName: brandName,
                storeName: storeName,
                nickname: nickname,
                percent: percent,
                amount: amount,
                categoryId: categoryId,
              ),
            )
          ],
        ),
      ),
    );
  }
}
