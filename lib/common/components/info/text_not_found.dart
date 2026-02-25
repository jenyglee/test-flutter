import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

class TextNotFound extends StatelessWidget {
  final String value;

  const TextNotFound({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      alignment: Alignment.center,
      child: Text(
        value,
        textAlign: TextAlign.center,
        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, grey600),
      ),
    );
  }
}
