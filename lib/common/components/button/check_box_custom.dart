import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; 
import 'package:gap/gap.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

enum CheckBoxCustomType { small, large }

class CheckBoxCustom extends StatefulWidget {
  final CheckBoxCustomType type;
  final String label;
  final bool? isChecked;
  final void Function(bool bool) onCheck;

  const CheckBoxCustom({
    super.key,
    required this.type,
    required this.label,
    required this.onCheck,
    this.isChecked,
  });

  @override
  State<CheckBoxCustom> createState() => _CheckBoxCustomState();
}

class _CheckBoxCustomState extends State<CheckBoxCustom> {
  late bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    if (widget.isChecked != null) _isChecked = widget.isChecked!;
  }

  bool get isChecked => _isChecked;

  @override
  void didUpdateWidget(covariant CheckBoxCustom oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isChecked != oldWidget.isChecked) {
      _isChecked = widget.isChecked!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Row(
          children: [
            Container(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isChecked = !_isChecked;
                    widget.onCheck.call(_isChecked);
                  });
                },
                child: _isChecked
                    ? Semantics(
                        label: "체크박스 활성",
                        child: SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_${widget.type == CheckBoxCustomType.small ? "s" : "l"}_active.svg'),
                      )
                    : Semantics(
                        label: "체크박스 비활성",
                        child: SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_${widget.type == CheckBoxCustomType.small ? "s" : "l"}_inactive.svg'),
                      ),
              ),
            ),
            Gap(4.0),
            Text(
              widget.label,
              style: PlandarTextStyles.getTextStyle(widget.type == CheckBoxCustomType.small
                  ? PlandarTextStyle.body5
                  : PlandarTextStyle.body1),
            )
          ],
        );
      },
    );
  }
}
