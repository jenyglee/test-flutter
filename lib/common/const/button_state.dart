import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

enum ButtonState {
  inactive,
  active,
  complete,
}

Color getButtonColor(ButtonState state) {
  switch (state) {
    case ButtonState.inactive:
      return grey600; // 비활성화 상태 색상
    case ButtonState.active:
      return blue500; // 활성화 상태 색상
    case ButtonState.complete:
      return indigoa800; // 완료 상태 색상
    default:
      return Colors.grey;
  }
}
