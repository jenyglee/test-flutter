import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';

class InputAmount extends StatefulWidget {
  final String hintText;
  final String value;
  final void Function(String value) onChange;
  final String unit;

  const InputAmount({
    super.key,
    required this.hintText,
    required this.value,
    required this.onChange,
    required this.unit,
  });

  @override
  State<InputAmount> createState() => _InputAmountState();
}

class _InputAmountState extends State<InputAmount> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant InputAmount oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value) {
      controller.text = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(widget.hintText,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey400)),
        Row(
          children: [
            Container(
              width: 120.0,
              height: 44.0,
              child: TextField(
                controller: controller,
                autocorrect: false,
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    contentPadding: EdgeInsets.only(left: 12.0, bottom: 13.0, right: 12.0),
                    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: grey600))),
                cursorColor: Colors.white,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                textAlign: TextAlign.right,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, ThousandFormatter()],
                onChanged: (value) {
                  print(value);
                  setState(() {
                    widget.onChange.call(value);
                  });
                },
              ),
            ),
            Gap(6.0),
            Text(
              widget.unit,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
            ),
          ],
        ),
      ],
    );
  }
}
