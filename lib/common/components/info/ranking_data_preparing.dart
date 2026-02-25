import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class RankingDataPreparing extends StatelessWidget {
  final String value;

  const RankingDataPreparing({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Center(
          // 전체 내용을 중앙에 배치
          child: Container(
            // color: Colors.red, // 디버깅을 위한 배경색 (필요 시 제거)
            padding: const EdgeInsets.all(16.0), // 내부 여백 추가
            child: Column(
              mainAxisSize: MainAxisSize.min, // Column 크기를 자식에 맞게 축소
              mainAxisAlignment: MainAxisAlignment.center, // 수직 중앙 정렬
              crossAxisAlignment: CrossAxisAlignment.center, // 수평 중앙 정렬
              children: [
                Container(
                  // color: Colors.yellow, // 디버깅을 위한 배경색 (필요 시 제거)
                  child: Semantics(
                    label: "랭킹 데이터 대기 아이콘",
                    child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/hourglass.svg",
                    ),
                  ),
                ),
                const SizedBox(height: 10.0), // 아이콘과 텍스트 사이 여백
                RichText(
                  textAlign: TextAlign.center,
                  text: _buildRichText(value),
                ),
                const Gap(100.0), // 위젯과의 간격
              ],
            ),
          ),
        );
      },
    );
  }

  TextSpan _buildRichText(String value) {
    const String keyword = '준비중';
    List<TextSpan> spans = [];
    int start = 0;

    int index;
    while ((index = value.indexOf(keyword, start)) != -1) {
      if (index > start) {
        spans.add(TextSpan(
          text: value.substring(start, index),
          style: PlandarTextStyles.getTextStyle(
            PlandarTextStyle.head3,
            grey600,
          ),
        ));
      }
      spans.add(TextSpan(
        text: keyword,
        style: PlandarTextStyles.getTextStyle(
          PlandarTextStyle.head3,
          const Color(0xFFFFC700),
        ),
      ));
      start = index + keyword.length;
    }

    if (start < value.length) {
      spans.add(TextSpan(
        text: value.substring(start),
        style: PlandarTextStyles.getTextStyle(
          PlandarTextStyle.head3,
          grey600,
        ),
      ));
    }

    return TextSpan(children: spans);
  }
}
