import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class ButtonText extends StatelessWidget {
  final Color? color;
  final FontWeight? weight;
  final double? fontSize;
  final String title;
  final void Function()? onPress;
  final bool? underline;

  const ButtonText({
    super.key,
    this.color,
    this.weight,
    required this.title,
    this.onPress,
    this.fontSize,
    this.underline,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Text(
        title,
        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
      ),
    );
  }
}
