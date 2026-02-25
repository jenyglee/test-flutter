import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

// Enum 정의
enum PlandarTextStyle {
  head1,
  head2,
  head3,
  head4,
  head5,
  body1,
  body2,
  body3,
  body4,
  body5,
  body6,
  body7,
  body8,
  body9,
  body10,
  body11,
  body12,
  button1,
  button2,
  button3,
}

// w300 : light
// w400 : regular
// w500 : medium
// w600 : semibold
// w700 : bold
// w800 : extrabold

/**
 * This class represents a custom text style.
 * 사용 방법 예시
 * child: Text(
    'Click Me',
    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.titleLarge),
    ),
 */
class PlandarTextStyles {
  // 각 스타일에 대한 상수 정의
  /* head */
  static TextStyle _head1(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 22,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w600,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _head2(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 15,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w600,
        decorationThickness: 0.0,
      );

  static TextStyle _head3(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 18,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        decorationThickness: 0.0,
      );

  static TextStyle _head4(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 12,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w800,
        decorationThickness: 0.0,
      );

  static TextStyle _head5(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 13,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w600,
        decorationThickness: 0.0,
      );

  /* body */
  static TextStyle _body1(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 15,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body2(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 16,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body3(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 15,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
      );

  static TextStyle _body4(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 14,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body5(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 14,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w300,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body6(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 13,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body7(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 10,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body8(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 9,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body9(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 13,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w300,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body10(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 8,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body11(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 12,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _body12(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 10,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.20,
      );

  /* button */
  static TextStyle _button1(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 18,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _button2(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 15,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  static TextStyle _button3(Color? color) => TextStyle(
        color: color ?? white,
        fontSize: 16,
        fontFamily: 'Pretendard',
        fontWeight: FontWeight.w500,
        letterSpacing: -0.20,
        decorationThickness: 0.0,
      );

  // enum 값에 따라 해당 스타일 반환
  static TextStyle getTextStyle(PlandarTextStyle style, [Color? color]) {
    switch (style) {
      // head 텍스트 스타일
      case PlandarTextStyle.head1:
        return _head1(color);
      case PlandarTextStyle.head2:
        return _head2(color);
      case PlandarTextStyle.head3:
        return _head3(color);
      case PlandarTextStyle.head4:
        return _head4(color);
      case PlandarTextStyle.head5:
        return _head5(color);
      // body 텍스트 스타일
      case PlandarTextStyle.body1:
        return _body1(color);
      case PlandarTextStyle.body2:
        return _body2(color);
      case PlandarTextStyle.body3:
        return _body3(color);
      case PlandarTextStyle.body4:
        return _body4(color);
      case PlandarTextStyle.body5:
        return _body5(color);
      case PlandarTextStyle.body6:
        return _body6(color);
      case PlandarTextStyle.body7:
        return _body7(color);
      case PlandarTextStyle.body8:
        return _body8(color);
      case PlandarTextStyle.body9:
        return _body9(color);
      case PlandarTextStyle.body10:
        return _body10(color);
      case PlandarTextStyle.body11:
        return _body11(color);
      case PlandarTextStyle.body12:
        return _body12(color);

      // button 텍스트 스타일
      case PlandarTextStyle.button1:
        return _button1(color);
      case PlandarTextStyle.button2:
        return _button2(color);
      case PlandarTextStyle.button3:
        return _button3(color);
      default:
        return _head1(color); // 기본값은 첫 번째 스타일로 설정
    }
  }
}
