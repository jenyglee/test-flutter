import 'package:flutter/material.dart';
import 'package:plandar/common/const/custom_theme.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF22A45D);
  static const _light = _LightColors();
  static const _dark = _DarkColors();

  static AppColorScheme get current {
    return CustomThemeMode.themeMode.value == ThemeMode.light ? _light : _dark;
  }

  // Make the individual color getters private
  static Color get _grey100 => current.grey100;
  static Color get _grey300 => current.grey300;
  static Color get _grey400 => current.grey400;
  static Color get _grey600 => current.grey600;
  static Color get _grey700 => current.grey700;
  static Color get _grey800 => current.grey800;
  static Color get _grey900 => current.grey900;
  static Color get _white => current.white;
  static Color get _black => current.black;
  static Color get _backColor1 => current.backColor1;
  static Color get _backColor2 => current.backColor2;
  static Color get _pink300 => current.pink300;
  static Color get _yellow500 => current.yellow500;
  static Color get _amber600 => current.amber600;
  static Color get _indigoa200 => current.indigoa200;
  static Color get _indigoa800 => current.indigoa800;
  static Color get _blue100 => current.blue100;
  static Color get _blue200 => current.blue200;
  static Color get _blue500 => current.blue500;
  static Color get _green300 => current.green300;
  static Color get _green400 => current.green400;
  static Color get _green500 => current.green500;
  static Color get _brown => current.brown;
  static Color get _red400 => current.red400;

  AppColors._(); // 인스턴스화 방지
}

// Global color getters
Color get grey100 => AppColors._grey100;
Color get grey300 => AppColors._grey300;
Color get grey400 => AppColors._grey400;
Color get grey600 => AppColors._grey600;
Color get grey700 => AppColors._grey700;
Color get grey800 => AppColors._grey800;
Color get grey900 => AppColors._grey900;
Color get white => AppColors._white;
Color get black => AppColors._black;
Color get backColor1 => AppColors._backColor1;
Color get backColor2 => AppColors._backColor2;
Color get pink300 => AppColors._pink300;
Color get yellow500 => AppColors._yellow500;
Color get amber600 => AppColors._amber600;
Color get indigoa200 => AppColors._indigoa200;
Color get indigoa800 => AppColors._indigoa800;
Color get blue100 => AppColors._blue100;
Color get blue200 => AppColors._blue200;
Color get blue500 => AppColors._blue500;
Color get green300 => AppColors._green300;
Color get green400 => AppColors._green400;
Color get green500 => AppColors._green500;
Color get brown => AppColors._brown;
Color get brown700 => AppColors._brown;
Color get red400 => AppColors._red400;

abstract class AppColorScheme {
  Color get grey100;
  Color get grey300;
  Color get grey400;
  Color get grey600;
  Color get grey700;
  Color get grey800;
  Color get grey900;
  Color get white;
  Color get black;
  Color get backColor1;
  Color get backColor2;
  Color get pink300;
  Color get yellow500;
  Color get amber600;
  Color get indigoa200;
  Color get indigoa800;
  Color get blue100;
  Color get blue200;
  Color get blue500;
  Color get green300;
  Color get green400;
  Color get green500;
  Color get brown;
  Color get brown700;
  Color get red400;
}

class _LightColors implements AppColorScheme {
  const _LightColors();
  @override
  Color get grey100 => const Color(0xFF534F4F);
  @override
  Color get grey300 => const Color(0xFF626262);
  @override
  Color get grey400 => const Color(0xff999999);
  @override
  Color get grey600 => const Color(0xFFA6A6A6);
  @override
  Color get grey700 => const Color(0xFFD3D3D3);
  @override
  Color get grey800 => const Color(0xFFD1D1D1);
  @override
  Color get grey900 => const Color(0xFFEAEAEA);
  @override
  Color get white => const Color(0xFF000000);
  @override
  Color get black => const Color(0xFFFFFFFF);
  @override
  Color get backColor1 => const Color(0xFFFFFFFF);
  @override
  Color get backColor2 => const Color(0xFFF7F7F7);
  @override
  Color get pink300 => const Color(0xFFFF5891);
  @override
  Color get yellow500 => const Color(0xFFFFC700);
  @override
  Color get amber600 => const Color(0xFFFF8A00);
  @override
  Color get indigoa200 => const Color(0xFF2196F3);
  @override
  Color get indigoa800 => const Color(0xFF283593);
  @override
  Color get blue100 => const Color(0xFF449AFF);
  @override
  Color get blue200 => const Color(0xFF565DFF);
  @override
  Color get blue500 => const Color(0xFF5B78F6);
  @override
  Color get green300 => const Color(0xFF05BE45);
  @override
  Color get green400 => const Color(0xFF14AF49);
  @override
  Color get green500 => const Color(0xFF007327);
  @override
  Color get brown => const Color(0xFFBB7700);
  @override
  Color get brown700 => const Color(0x7B423B00);
  @override
  Color get red400 => const Color(0xFFFE5151);
}

class _DarkColors implements AppColorScheme {
  const _DarkColors();
  @override
  Color get grey100 => const Color(0xFFF5F5F5);
  @override
  Color get grey300 => const Color(0xFFCBCBCB);
  @override
  Color get grey400 => const Color(0xFFBCBCBC);
  @override
  Color get grey600 => const Color(0xFF727272);
  @override
  Color get grey700 => const Color(0xFF4C4C4C);
  @override
  Color get grey800 => const Color(0xFF2F2F2F);
  @override
  Color get grey900 => const Color(0xFF454545);
  @override
  Color get white => const Color(0xFFFFFFFF);
  @override
  Color get black => const Color(0xFF000000);
  @override
  Color get backColor1 => const Color(0xFF141414);
  @override
  Color get backColor2 => const Color(0xFF262626);
  @override
  Color get pink300 => const Color(0xFFFF5891);
  @override
  Color get yellow500 => const Color(0xFFFFC700);
  @override
  Color get amber600 => const Color(0xFFFFB300);
  @override
  Color get indigoa200 => const Color(0xFF2196F3);
  @override
  Color get indigoa800 => const Color(0xFF283593);
  @override
  Color get blue100 => const Color(0xFF449AFF);
  @override
  Color get blue200 => const Color(0xFF565DFF);
  @override
  Color get blue500 => const Color(0xFF5B78F6);
  @override
  Color get green300 => const Color(0xFF04DF4F);
  @override
  Color get green400 => const Color(0xFF14AF49);
  @override
  Color get green500 => const Color(0xFF007327);
  @override
  Color get brown => const Color(0xFFBB7700);
  @override
  Color get brown700 => const Color(0x7B423B00);
  @override
  Color get red400 => const Color(0xFFFE5151);
}
