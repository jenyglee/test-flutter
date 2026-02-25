import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class RadioCustom extends StatefulWidget {
  final int id;
  final String label;
  final void Function(int id) onSelect;
  final bool selected;
  final bool disabled;

  const RadioCustom({
    super.key,
    required this.id,
    required this.label,
    required this.onSelect,
    required this.selected,
    this.disabled = false,
  });

  @override
  _RadioCustomState createState() => _RadioCustomState();
}

class _RadioCustomState extends State<RadioCustom> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: widget.disabled
              ? null // 비활성화된 경우 탭 무시
              : () {
                  widget.onSelect.call(widget.id);
                },
          child: Row(
            children: [
              Semantics(
                label: "라디오 버튼",
                child: SvgPicture.asset(
                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/radio_${widget.selected ? "active" : "inactive"}.svg'),
              ),
              Text(
                widget.label,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey100),
              ),
              Gap(14),
            ],
          ),
        );
      },
    );
  }
}
