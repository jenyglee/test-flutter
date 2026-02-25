import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class CardWide extends StatelessWidget {
  final int workMount;
  final int productMount;
  final int headkerMount;
  final String brandType;
  final int? zimusaPrice; // 쇼핑몰 내역 금액
  final double? zimusaRate; // 쇼핑몰 내역 비율
  const CardWide({
    super.key,
    required this.workMount,
    required this.productMount,
    required this.headkerMount,
    required this.zimusaRate,
    required this.brandType,
    required this.zimusaPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 13.0, right: 23.0, bottom: 11.0, left: 15.0),
      decoration: BoxDecoration(
        color: backColor2,
        borderRadius: BorderRadius.circular(15.0), // 원하는 값으로 둥글게 설정
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "시술 매출",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
              ),
              Row(
                children: [
                  Text(
                    NumberFormat('#,###').format(workMount),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                  ),
                  Text(
                    "원",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                ],
              ),
            ],
          ),
          Gap(8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "점판 매출",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
              ),
              Row(
                children: [
                  Text(
                    NumberFormat('#,###').format(productMount),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                  ),
                  Text(
                    "원",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                ],
              ),
            ],
          ),
          Gap(8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "방문 고객수",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
              ),
              Row(
                children: [
                  Text(
                    NumberFormat('#,###').format(headkerMount),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                  ),
                  Text(
                    "명",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                ],
              ),
            ],
          ),
          Gap(8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "쇼핑몰 내역",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                  const Gap(9.0),
                  if (brandType != 'AMANNA')
                    Text(
                      "[$zimusaRate%]",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, white),
                    ),
                ],
              ),
              Row(
                children: [
                  Text(
                    NumberFormat('#,###').format(zimusaPrice),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                  ),
                  Text(
                    "원",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, white),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
