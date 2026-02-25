import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

enum ButtonContainerType { normal, deep, warning, muted, normal_no_bgcolor }

enum ButtonContainerSize { big, small }

class ButtonContainer extends StatelessWidget {
  final ButtonContainerType type;
  final ButtonContainerSize size;
  final Color? bgColor;
  final String title;
  final void Function() onPress;
  final bool disabled;
  final double? bottomPadding;
  final bool isLoading;
  final Color? textColor;

  const ButtonContainer({
    super.key,
    this.type = ButtonContainerType.normal,
    this.size = ButtonContainerSize.big,
    required this.title,
    required this.onPress,
    this.bgColor,
    this.disabled = false,
    this.bottomPadding,
    this.isLoading = false,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final backColors = {
      ButtonContainerType.normal: blue500,
      ButtonContainerType.deep: indigoa800,
      ButtonContainerType.warning: grey800,
      ButtonContainerType.muted: grey800,
      ButtonContainerType.normal_no_bgcolor: Colors.transparent,
    };
    switch (size) {
      case ButtonContainerSize.big:
        return Padding(
          padding: EdgeInsets.only(bottom: bottomPadding ?? 0.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: type == ButtonContainerType.normal_no_bgcolor
                    ? BorderSide(width: 1, color: indigoa800)
                    : BorderSide.none,
              ),
              backgroundColor: disabled ? grey800 : (bgColor ?? backColors[type]),
              foregroundColor:
                  disabled ? white : (type == ButtonContainerType.warning ? pink300 : Colors.white),
              disabledBackgroundColor: grey800,
              disabledForegroundColor: white,
              minimumSize: Size(double.infinity, 50),
              textStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.button1),
            ),
            onPressed: disabled == true ? null : onPress,
            child: !isLoading
                ? Semantics(
                    child: Text(
                      title,
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.button1,
                        type == ButtonContainerType.warning
                            ? pink300
                            : (type == ButtonContainerType.normal_no_bgcolor
                                ? indigoa800
                                : Colors.white),
                      ),
                    ),
                    label: title,
                  )
                : _LoadingComp(width: 20, height: 20),
          ),
        );

      case ButtonContainerSize.small:
        return Container(
          width: 86,
          height: 27,
          decoration: ShapeDecoration(
            color: blue500,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          ),
          child: TextButton(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero, // 패딩을 0으로 설정
            ),
            onPressed: onPress,
            child: !isLoading
                ? Semantics(
                    child: Text(
                      title,
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body3, Colors.white),
                    ),
                    label: title,
                  )
                : _LoadingComp(width: 10, height: 10),
          ),
        );
    }
  }

  Widget _LoadingComp({
    required double width,
    required double height,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }
}
