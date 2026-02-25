import 'package:flutter/material.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/logging/logger.dart';

class BackButtonInterceptor {
  static DateTime? currentBackPressTime;

  static Future<bool> onWillPop(BuildContext context) async {
    logger.w('onWillPop executed.');
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      showToast(context, "'뒤로' 버튼을 한번 더 누르시면 종료됩니다.", PopupToastType.normal, 70);

      return false;
    }
    return true;
  }
}
