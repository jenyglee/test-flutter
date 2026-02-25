import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';

class ButtonSwitch extends StatefulWidget {
  final bool isOnoff;
  final void Function(bool bool) onPress;

  const ButtonSwitch({
    super.key,
    required this.isOnoff,
    required this.onPress,
  });

  @override
  State<ButtonSwitch> createState() => _SwitchState();
}

class _SwitchState extends State<ButtonSwitch> {
  late bool _isOnoff = false;

  @override
  void initState() {
    super.initState();

    _isOnoff = widget.isOnoff;
  }

  @override
  void didUpdateWidget(covariant ButtonSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOnoff != oldWidget.isOnoff) {
      setState(() {
        _isOnoff = widget.isOnoff;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          child: GestureDetector(
            onTap: () {
              setState(() {
                widget.onPress.call(!_isOnoff);
              });
            },
            child: _isOnoff
                ? Semantics(
                    label: "토글 활성",
                    child: SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/switch_active.svg'),
                  )
                : Semantics(
                    label: "토글 비활성",
                    child: SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/switch_inactive.svg'),
                  ),
          ),
        );
      },
    );
  }
}
