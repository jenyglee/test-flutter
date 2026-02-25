import 'dart:math';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconTextButton extends StatelessWidget {
  final String iconBtnTitle;
  final VoidCallback onTap;
  final String iconAsset;
  final String? semanticLabel;

  const IconTextButton({
    required this.iconBtnTitle,
    required this.onTap,
    required this.iconAsset,
    this.semanticLabel,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 200, // 원하는 최대 가로 크기
          maxHeight: 40, // 원하는 최대 세로 크기
        ),
        child: Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: grey400, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Semantics(
                  label: semanticLabel,
                  child: SvgPicture.asset(
                    iconAsset,
                  ),
                ),
              ),
              const Gap(3.0),
              // 텍스트에 최대 textScaleFactor를 적용
              MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                child: Text(
                  iconBtnTitle,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body9,
                    grey400,
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }
}
