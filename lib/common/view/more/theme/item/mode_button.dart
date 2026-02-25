import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

class ModeButton extends StatelessWidget {
  final String imgPath;
  final String title;
  final int id;
  final void Function(int id) onSelect;
  final bool selected;

  const ModeButton({
    super.key,
    required this.imgPath,
    required this.title,
    required this.id,
    required this.onSelect,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onSelect(id);
      },
      child: Container(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 33.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(imgPath),
                  Gap(20.0),
                  Text(
                    title,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, grey300),
                  )
                ],
              ),
              RadioCustom(
                id: id,
                label: "",
                onSelect: (int radioId) {
                  onSelect(id);
                },
                selected: selected,
              )
            ],
          ),
        ),
      ),
    );
  }
}
