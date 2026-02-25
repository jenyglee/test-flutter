import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'dart:io';

class PhotoSelectBottomSheet extends StatelessWidget {
  final String title;
  final void Function(String value) onPress;

  const PhotoSelectBottomSheet({
    super.key,
    required this.title,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          decoration: BoxDecoration(
            color: backColor2,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Column(
              mainAxisSize: MainAxisSize.min, // 콘텐츠에 맞게 크기 조절
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(
                children: [
                  // 왼쪽에 공간을 채우기 위해 빈 SizedBox 사용
                  SizedBox(width: 48), // IconButton의 너비와 동일하게 설정

                  // 제목을 중앙에 배치
                  Expanded(
                    child: Center(
                      child: Text(
                        title,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, white),
                      ),
                    ),
                  ),

                  // 오른쪽에 X 버튼 배치
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Semantics(
                      label: "닫기",
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg",
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),

              // 버튼들을 감쌀 부모 컨테이너
              Row(
                mainAxisAlignment: MainAxisAlignment.center, // 버튼들을 균등하게 배치
                children: [
                  Container(
                    width: 160,
                    height: 140,
                    decoration: BoxDecoration(
                      color: grey900,
                      borderRadius: BorderRadius.circular(10.0), // 원하는 반경 값으로 설정
                    ),
                    alignment: Alignment.center, // 버튼들을 중앙에 배치
                    child: Semantics(
                      button: true,
                      label: "사진 촬영",
                      child: InkWell(
                        onTap: () {
                          onPress("사진촬영");
                        },
                        borderRadius: BorderRadius.circular(8.0),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/camera.svg",
                              ),
                              const Gap(5.0),
                              Text(
                                "사진 촬영",
                                style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.head2,
                                  white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(8.0), // 버튼 간격
                  Container(
                    width: 160,
                    height: 140,
                    decoration: BoxDecoration(
                      color: grey900,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    alignment: Alignment.center, // 버튼들을 중앙에 배치
                    child: Semantics(
                      button: true,
                      label: "사진 불러오기",
                      child: InkWell(
                        onTap: () {
                          onPress("사진 불러오기");
                        },
                        borderRadius: BorderRadius.circular(8.0),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/photo.svg",
                              ),
                              const Gap(5.0),
                              Text(
                                "사진 불러오기",
                                style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.head2,
                                  white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(30.0), // 버튼 간격
              ],
              ),
            ),
          ),
        );
      },
    );
  }
}
