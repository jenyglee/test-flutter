import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'colors.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class CaptureToastNavigatorObserver extends NavigatorObserver {
  static const platform = MethodChannel('co.kr.plandarowner.app/capture');

  CaptureToastNavigatorObserver({required GlobalKey<NavigatorState> navigatorKey}) {
    // MethodChannel을 통해 iOS에서 캡처 이벤트 수신
    platform.setMethodCallHandler((call) async {
      if (call.method == "onScreenshot") {
        loggerNoStack.f("캡쳐 감지됨, 스크린샷 이벤트 수신");
        _showSnackBar(navigatorKey);
      }
    });
  }

  void _showSnackBar(GlobalKey<NavigatorState> navigatorKey) {
    // final snackBar = SnackBar(
    //   content: buildCaptureSnackBarContent(), // Widget을 반환하여 SnackBar의 content로 설정
    //   duration: const Duration(milliseconds: 2000),
    //   backgroundColor: grey900,
    //   behavior: SnackBarBehavior.floating, // SnackBar를 floating으로 설정
    //   margin: EdgeInsets.only(bottom: 60.0, left: 16.0, right: 16.0), // 아래쪽 여백 설정
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)), // 모서리 둥글게
    // );
    //
    // // GlobalKey를 사용해 SnackBar를 호출
    // scaffoldMessengerKey.currentState?.showSnackBar(snackBar);
    loggerNoStack.f("캡쳐 감지됨, 스낵바 호출");
    loggerNoStack.f(scaffoldMessengerKey.currentState!.context);

    showDialog(
      context: navigatorKey.currentContext!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopupBasic(
            icon: SvgPicture.asset(
              "assets/icons/${CustomThemeMode.themeMode.value == ThemeMode.light ? "light" : "dark"}/popup_warning.svg",
            ),
            title: "화면 캡쳐 감지",
            content: "캡쳐한 스크린샷을\n온/오프라인에 유포 및 공유할 경우\n법적인 제재를 받을 수 있습니다.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              Navigator.of(context).pop();
            });
      },
    );
  }
}

Widget buildCaptureSnackBarContent() {
  return ValueListenableBuilder(
    valueListenable: CustomThemeMode.themeMode,
    builder: (context, mode, _) {
      return Stack(
        alignment: Alignment.center, // Stack 안에서 모든 위젯이 중앙에 위치하도록 설정
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 0.0), // 왼쪽 여백
                child: Semantics(
                  label: "경고",
                  child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_capture_warning.svg",
                  ),
                ),
              ),
              Spacer(), // 남은 공간을 차지하게 해서 아이콘이 왼쪽에 고정되게 함
            ],
          ),
          Align(
            alignment: Alignment.center, // 텍스트를 중앙에 위치시킴
            child: Text(
              '화면 캡처를 감지했습니다.',
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, pink300),
            ),
          ),
        ],
      );
    },
  );
}
