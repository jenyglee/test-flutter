import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter/gestures.dart'; // TapGestureRecognizer 추가

class InfoComp extends StatelessWidget {
  final String contents;
  final String? categoryName;
  final String? categoryId;
  const InfoComp({
    super.key,
    required this.contents,
    this.categoryName,
    this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Row(
          children: [
            GestureDetector(
              onTap: () {},
              child: Semantics(
                label: "정보",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg"),
              ),
            ),
            Gap(12.0),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                  children: _buildTextSpans(context),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // 텍스트에 '자세한 내용'이 포함되어 있을 경우 처리하는 부분
  List<TextSpan> _buildTextSpans(BuildContext context) {
    List<TextSpan> textSpans = [];
    if (contents.contains('자세한 내용')) {
      // '자세한 내용' 이전 텍스트
      textSpans.add(TextSpan(text: contents.split('자세한 내용')[0]));

      // '자세한 내용' 부분에 파란색 텍스트 및 클릭 이벤트 추가
      textSpans.add(
        TextSpan(
          text: '자세한 내용',
          style: TextStyle(
            color: blue100,
            decoration: TextDecoration.underline, // 밑줄 추가
            decorationColor: blue100, // 밑줄 색상도 파란색으로 설정
            decorationThickness: 1.0, // 밑줄 두께 설정 (기본값보다 굵게)
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              loggerNoStack.i("자세한 내용 클릭");
              loggerNoStack.i("categoryId : $categoryId");
              // Navigator.pushNamed(context, '/details'); // 특정 페이지로 이동
              if (categoryId != null) {
                context.pushNamed(homeDetailRouteName, pathParameters: {
                  "id": "$categoryId",
                  "categoryName": "$categoryName",
                }, extra: {
                  "type": "MANUAL",
                });
              }
            },
        ),
      );

      // '자세한 내용' 이후 텍스트
      if (contents.split('자세한 내용').length > 1) {
        textSpans.add(TextSpan(text: contents.split('자세한 내용')[1]));
      }
    } else {
      // '자세한 내용'이 없으면 그냥 전체 텍스트 표시
      textSpans.add(TextSpan(text: contents));
    }
    return textSpans;
  }
}
