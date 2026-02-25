import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class PopupGuide extends StatelessWidget {
  const PopupGuide({
    super.key,
    required this.title,
    required this.contents,
    this.buttonTextFirst = "확인",
    this.onPressFirst,
  });

  final String title;
  final List<String> contents;
  final String buttonTextFirst;
  final VoidCallback? onPressFirst;

  @override
  Widget build(BuildContext context) {
    return PopupBasic(
      title: title,
      widgetContent: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min, // 내용 높이에 맞춰 최소 크기
          crossAxisAlignment: CrossAxisAlignment.start,
          children: contents.map((text) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: _itemComp(content: text),
            );
          }).toList(),
        ),
      ),
      buttonTextFirst: buttonTextFirst,
      onPressFirst: onPressFirst ?? () => Navigator.pop(context),
    );
  }

  Widget _itemComp({required String content}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: white,
            ),
          ),
        ),
        const Gap(8.0),
        Expanded(
          child: Text(
            content,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, white),
          ),
        ),
      ],
    );
  }
}
