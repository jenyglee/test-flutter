import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/plandar_math.dart';
import 'package:plandar/plandar/view/plandar_animated_progressbar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RankBoardCountry extends StatelessWidget {
  final String order; // 순위
  final String brandName; // 브랜드명
  final String storeName; // 지점명
  final String nickname; // 디자이너명
  final String percent; // 퍼센트
  final String amount; // 시간/돈/정보의 양
  final String city; // 시도

  const RankBoardCountry({
    super.key,
    required this.order,
    required this.brandName,
    required this.storeName,
    required this.nickname,
    required this.percent,
    required this.amount,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Column(
          children: [
            Row(
              children: [
                Semantics(
                  // 접근성용 라벨
                  label: "$city $order위",
                  child: SizedBox(
                    width: 32, // 아이콘 크기에 맞춰 조절
                    height: 32,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // 1) Crown SVG
                        SvgPicture.asset(
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/local_crown.svg',
                          width: 32,
                          height: 32,
                        ),
                        // 2) 아이콘 중앙에 city 텍스트
                        Text(
                          city,
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.head5,
                            brown,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(6.0),
                      MediaQuery(
                        data: MediaQuery.of(context)
                            .copyWith(textScaler: const TextScaler.linear(1.0)),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "$brandName $storeName",
                                        style: PlandarTextStyles.getTextStyle(
                                          PlandarTextStyle.body11,
                                        ),
                                      ),
                                      Text(
                                        TextTransformer.truncateNickname(nickname),
                                        style: PlandarTextStyles.getTextStyle(
                                          PlandarTextStyle.body11,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Gap(5),
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Stack(
                                        children: [
                                          // 프로그레스 바
                                          Container(
                                            height: 4,
                                            width: constraints.maxWidth,
                                            clipBehavior: Clip.hardEdge, // 오버플로우 방지
                                            decoration: BoxDecoration(
                                              color: backColor2,
                                              borderRadius: BorderRadius.circular(2.0),
                                            ),
                                            child: PlandarAnimatedProgressBar(
                                              percentage: PlandarMath().convertPercentage(
                                                  percent), // 10%를 나타내기 위해 0.1 사용
                                              color: yellow500,
                                              backgroundColor: grey700,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Gap(13),
                            Text(
                              "$amount%",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.head5,
                                yellow500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
