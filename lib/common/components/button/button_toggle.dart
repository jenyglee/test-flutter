import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/common/style/text_style.dart';

enum ButtonToggleType { contain, line }

enum ButtonToggleSize { normal, small }

class ButtonToggle extends StatefulWidget {
  final ButtonToggleType type;
  final ButtonToggleSize size;
  final List<ButtonToggleModel> tabList;
  final void Function(String value) onPress;
  final String value;

  const ButtonToggle({
    super.key,
    required this.type,
    this.size = ButtonToggleSize.normal,
    required this.onPress,
    required this.value,
    required this.tabList,
  });

  @override
  State<ButtonToggle> createState() => _ButtonToggleState();
}

class _ButtonToggleState extends State<ButtonToggle> {
  late String value;
  late ButtonToggleModel first;
  late ButtonToggleModel second;

  @override
  void initState() {
    super.initState();
    value = widget.value;
    first = widget.tabList[0];
    second = widget.tabList[1];
  }

  @override
  void didUpdateWidget(covariant ButtonToggle oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value) {
      setState(() {
        value = widget.value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ButtonWrap(widget: widget, index: first, value: value),
        Gap(6.0),
        ButtonWrap(widget: widget, index: second, value: value),
      ],
    );
  }
}

class ButtonWrap extends StatelessWidget {
  const ButtonWrap({
    super.key,
    required this.widget,
    required this.index,
    required this.value,
  });

  final ButtonToggle widget;
  final ButtonToggleModel index;
  final String value;

  @override
  Widget build(BuildContext context) {
    if (widget.type == ButtonToggleType.contain) {
      if (widget.size == ButtonToggleSize.normal)
        return GestureDetector(
          onTap: () {
            widget.onPress.call(index.value);
          },
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(vertical: 6.0, horizontal: 18.0),
            decoration: BoxDecoration(
                color: value == index.value ? blue200 : Colors.transparent,
                borderRadius: BorderRadius.circular(25)),
            child: Text(
              index.value,
              style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body3, value == index.value ? Colors.white : grey300),
            ),
          ),
        );
      else if (widget.size == ButtonToggleSize.small)
        return GestureDetector(
          onTap: () {
            widget.onPress.call(index.value);
          },
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(vertical: 3.0, horizontal: 13.0),
            decoration: BoxDecoration(
                color: value == index.value ? blue200 : Colors.transparent,
                borderRadius: BorderRadius.circular(25.0),
                border: Border.all(
                  color: value == index.value ? blue200 : grey700,
                )),
            child: Text(
              index.value,
              style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body6, value == index.value ? Colors.white : grey300),
            ),
          ),
        );
      else
        return Container();
    } else if (widget.type == ButtonToggleType.line) {
      return Expanded(
        child: GestureDetector(
          onTap: () {
            widget.onPress.call(index.value);
          },
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.only(bottom: 8.0),
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(
                width: 2.0,
                color: value == index.value ? blue500 : grey600,
              )),
            ),
            child: Text(
              index.value,
              style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body3, value == index.value ? blue500 : grey600),
            ),
          ),
        ),
      );
    } else {
      return Container();
    }
  }
}
