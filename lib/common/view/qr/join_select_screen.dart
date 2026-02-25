import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:plandar/common/components/button/button_area.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/style/text_style.dart';

class JoinSelectScreen extends StatelessWidget {
  const JoinSelectScreen({super.key});

  Future<void> requestCameraPermission() async {
    PermissionStatus status = await Permission.camera.request();

    if (status.isGranted) {
      print('User granted camera permission');
    } else if (status.isDenied) {
      print('User denied camera permission');
    } else if (status.isPermanentlyDenied) {
      print('User permanently denied camera permission');
      // You can redirect the user to the app settings to enable the permission
    } else if (status.isRestricted) {
      print('Camera permission is restricted');
    } else if (status.isLimited) {
      print('Camera permission is limited');
    }
  }

  @override
  Widget build(BuildContext context) {
    requestCameraPermission();
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "살롱 멤버 등록",
            onBack: () {
              context.pop();
            },
          ),
          body: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ButtonComp(
                      imgPath:
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/person_plus_default.svg",
                      title: "스태프 등록",
                      bgColor: green400,
                      onPress: () {
                        context.pushNamed(
                          qrSelectRouteName,
                          pathParameters: {"role": "staff"},
                        );
                      }),
                  Gap(38.0),
                  _ButtonComp(
                      imgPath:
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/person_plus_crown.svg",
                      title: "관리자 등록",
                      bgColor: blue500,
                      onPress: () {
                        context.pushNamed(
                          qrSelectRouteName,
                          pathParameters: {"role": "owner"},
                        );
                      }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _ButtonComp({
    required String imgPath,
    required String title,
    required Color bgColor,
    required void Function() onPress,
  }) {
    return GestureDetector(
      onTap: onPress,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: Container(
          width: 155,
          height: 155,
          color: bgColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Semantics(
                label: "멤버 추가",
                child: SvgPicture.asset(
                  imgPath,
                  width: 80,
                  height: 80,
                ),
              ),
              // "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_default.svg")
              Gap(8.0),
              Text(
                title,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, Colors.white),
              )
            ],
          ),
        ),
      ),
    );
  }
}
