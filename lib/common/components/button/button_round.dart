import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

enum ButtonRoundType { normal }

class ButtonRound extends StatelessWidget {
  final ButtonRoundType type;
  final Color? bgColor;
  final String title;
  final void Function() onPress;

  const ButtonRound({
    super.key,
    this.type = ButtonRoundType.normal,
    this.bgColor,
    required this.title,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
            side: BorderSide(width: 1, color: grey300),
          ),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          minimumSize: Size(0, 0),
          padding: EdgeInsets.symmetric(horizontal: 13, vertical: 1.5),
        ),
        onPressed: onPress,
        // child: Text("sds"),
        child: Semantics(
          child: Text(
            title,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
          ),
          label: title,
        ),
      ),
    );
  }
}
