import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/info/ranking_progressbar.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/utils/plandar_math.dart';
import 'package:plandar/plandar/view/plandar_animated_progressbar.dart';
import 'package:universal_html/js.dart';

enum RankBoardType { normal, my, total }

class RankBoard extends StatelessWidget {
  final RankBoardType type; // my(나의 현재), total(나의 전달 최종값), normal(나머지)
  final int? rankCount; // 순위
  final int upDownCount;
  final String brandName;
  final String storeName;
  final String nickname;
  final String? percent;
  final String? amount;
  final int categoryId;

  const RankBoard({
    super.key,
    required this.type,
    this.rankCount,
    required this.upDownCount,
    required this.brandName,
    required this.storeName,
    required this.nickname,
    this.percent,
    this.amount,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        switch (type) {
          case RankBoardType.normal:
            return _buildNormalRankBoard(mode, context);
          case RankBoardType.my:
            return _buildMyRankBoard(mode, context);
          case RankBoardType.total:
            loggerNoStack.d("RankBoardType.total 실행");
            loggerNoStack.f("SS :: $amount // $percent");
            return _buildTotalRankBoard();
        }
      },
    );
  }

  Widget _buildNormalRankBoard(ThemeMode mode, BuildContext context) {
    return Row(
      children: [
        _buildUpDownIndicator(context: context),
        _buildRankNumber(mode, context),
        Gap(10),
        Expanded(
          child: RankingProgressBar(
            brandName: brandName,
            storeName: storeName,
            nickname: TextTransformer.truncateNickname(nickname),
            percent: percent ?? "0",
            rankCount: rankCount ?? 0, // rankCount를 전달
          ),
        ),
        Gap(13),
        SizedBox(
          width: 50, // 필요한 너비로 조정
          child: Center(
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
              child: Text(
                "$amount${TextTransformer.getRankAmountSuffix(categoryId)}",
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.head5,
                  rankCount == 1
                      ? yellow500
                      : rankCount == 2
                          ? grey100
                          : rankCount == 3
                              ? brown
                              : grey600,
                ),
                textAlign: TextAlign.right, // 텍스트를 오른쪽 정렬
                overflow: TextOverflow.ellipsis, // 넘치는 텍스트 생략
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMyRankBoard(ThemeMode mode, BuildContext context) {
    if (categoryId != 3) {
      return Container(
        color: indigoa800,
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
        child: Row(
          children: [
            if (rankCount != 0) _buildUpDownIndicator(defaultColor: Colors.white, context: context),
            if (rankCount == 0) const Gap(25),
            _buildRankNumber(mode, context, isMyType: true),
            Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 브랜드명, 상호명, 닉네임
                  MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "$brandName $storeName",
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body11,
                            Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          TextTransformer.truncateNickname(nickname),
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body11,
                            Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const Gap(5),
                  // 프로그레스 바
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Container(
                            height: 4,
                            width: constraints.maxWidth,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              color: backColor2,
                              borderRadius: BorderRadius.circular(2.0),
                            ),
                            child: PlandarAnimatedProgressBar(
                              percentage: PlandarMath().convertPercentage(percent),
                              color: Colors.white,
                              backgroundColor: Colors.black,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 50,
              child: Align(
                alignment: Alignment.centerRight, // 오른쪽 정렬
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: Text(
                    "$amount${TextTransformer.getRankAmountSuffix(categoryId)}",
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.head5,
                      Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const Gap(12),
          ],
        ),
      );
    } else {
      return Container(
        color: indigoa800,
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20.0),
        child: Row(
          children: [
            Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 브랜드명, 상호명, 닉네임
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "※ 오너 회원은 역사짱 랭킹에 포함되지 않습니다.",
                        style: PlandarTextStyles.getTextStyle(
                          PlandarTextStyle.body11,
                          Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildTotalRankBoard() {
    return Row(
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
                      white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                          percentage:
                              PlandarMath().convertPercentage(percent), // 10%를 나타내기 위해 0.1 사용
                          color: white,
                          backgroundColor: grey600,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const Gap(13),
        Text(
          "$amount${TextTransformer.getRankAmountSuffix(categoryId)}",
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white),
        ),
      ],
    );
  }

  Widget _buildUpDownIndicator({Color? defaultColor, required BuildContext context}) {
    final Color indicatorColor = defaultColor ?? grey700;

    if (upDownCount > 0) {
      return Semantics(
        // VoiceOver가 전체를 읽을 때 지정한 텍스트를 읽음
        label: "${upDownCount.toString()} 순위가 상승하였습니다",
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // 자식들은 개별적으로 읽히지 않도록 ExcludeSemantics 적용
            ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 3.0),
                child: SizedBox(
                  width: 10,
                  child: SvgPicture.asset(
                    "assets/icons/${CustomThemeMode.themeMode.value == ThemeMode.light ? "light" : "dark"}/ranking_up.svg",
                  ),
                ),
              ),
            ),
            const Gap(2),
            ExcludeSemantics(
              child: Container(
                width: 12,
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: Text(
                    upDownCount.toString(),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, pink300),
                  ),
                ),
              ),
            ),
            const Gap(4),
          ],
        ),
      );
    } else if (upDownCount < 0) {
      return Semantics(
        label: "${upDownCount.abs().toString()} 순위가 하락하였습니다",
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ExcludeSemantics(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 3.0),
                  child: SizedBox(
                    width: 10,
                    child: SvgPicture.asset(
                      "assets/icons/${CustomThemeMode.themeMode.value == ThemeMode.light ? "light" : "dark"}/ranking_down.svg",
                    ),
                  ),
                ),
              ),
              const Gap(2),
              ExcludeSemantics(
                child: Container(
                  width: 12,
                  child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                    child: Text(
                      upDownCount.abs().toString(),
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, blue100),
                    ),
                  ),
                ),
              ),
              const Gap(4),
            ],
          ),
        ),
      );
    } else {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
        child: Semantics(
          label: "순위 변동이 없습니다",
          child: Row(
            children: [
              ExcludeSemantics(
                child: SizedBox(
                  width: 10,
                  child: Text(
                    "-",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, indicatorColor),
                  ),
                ),
              ),
              const Gap(2),
              ExcludeSemantics(
                child: Container(
                  width: 12,
                  child: Text(
                    upDownCount.toString(),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, indicatorColor),
                  ),
                ),
              ),
              const Gap(4),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildRankNumber(ThemeMode mode, BuildContext context, {bool isMyType = false}) {
    final String rankLabel = rankCount != null ? "$rankCount위입니다" : "";
    return Semantics(
      label: rankLabel,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
        child: Container(
          width: 30, // 최대 세 자리 숫자를 수용할 수 있도록 설정
          height: 24,
          alignment: Alignment.center, // 중앙 정렬
          child: rankCount == 1
              ? Image.asset("assets/images/ranking_number_one.png")
              : rankCount == 2
                  ? Image.asset("assets/images/ranking_number_two.png")
                  : rankCount == 3
                      ? Image.asset("assets/images/ranking_number_three.png")
                      : Text(
                          rankCount == 0 ? '-' : rankCount.toString(),
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body4,
                            isMyType ? Colors.white : null,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
        ),
      ),
    );
  }
}
