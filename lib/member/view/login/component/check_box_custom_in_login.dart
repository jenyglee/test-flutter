import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class CheckBoxCustomInLogin extends StatefulWidget {
  final String label;
  final bool? isChecked;
  final void Function(bool bool) onCheck;

  const CheckBoxCustomInLogin({
    super.key,
    required this.label,
    required this.onCheck,
    this.isChecked,
  });

  @override
  State<CheckBoxCustomInLogin> createState() => _CheckBoxCustomInLoginState();
}

class _CheckBoxCustomInLoginState extends State<CheckBoxCustomInLogin> {
  late bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    if (widget.isChecked != null) _isChecked = widget.isChecked!;
  }

  bool get isChecked => _isChecked;

  @override
  void didUpdateWidget(covariant CheckBoxCustomInLogin oldWidget) {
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
        return GestureDetector(
          onTap: () {
            setState(() {
              _isChecked = !_isChecked;
              widget.onCheck.call(_isChecked);
            });
          },
          child: Row(
            children: [
              Container(
                child: _isChecked
                    ? Semantics(
                        label: "체크박스 활성",
                        child: SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_on.svg'),
                      )
                    : Semantics(
                        label: "체크박스 비활성",
                        child: SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_off.svg'),
                      ),
              ),
              Gap(4.0),
              Text(
                widget.label,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
              )
            ],
          ),
        );
      },
    );
  }
}
