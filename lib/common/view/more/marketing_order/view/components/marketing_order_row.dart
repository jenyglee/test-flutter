import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/marketing_order/view/components/marketing_order_status_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
// 상태와 색상을 매핑하는 Map
// grey600 이나 이런걸 넣을 수 있도록 반영해야한다

// ApplyHistoryRow 위젯
class MarketingOrderRow extends StatelessWidget {
  final String date; // 날짜
  final String title; // 신청 제목
  final String status; // 상태
  final String storeName; // 상점 이름
  final bool isMine;

  const MarketingOrderRow({
    required this.date,
    required this.title,
    required this.status,
    required this.storeName,
    required this.isMine,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            // Expanded를 사용하여 남은 공간을 차지하게 함
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body4,
                    white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    if (!isMine) ...[
                      ValueListenableBuilder<ThemeMode>(
                        valueListenable: CustomThemeMode.themeMode,
                        builder: (context, mode, child) {
                          return Semantics(
                            label: "자물쇠 아이콘",
                            child: SvgPicture.asset(
                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/lock.svg',
                              width: 15,
                              height: 15,
                            ),
                          );
                        },
                      ),
                      const Gap(5),
                    ],
                    Text(
                      date,
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body9,
                        grey400,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Gap(5),
                    Flexible(
                      child: Text(
                        storeName,
                        style: PlandarTextStyles.getTextStyle(
                          PlandarTextStyle.body9,
                          grey400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 상태 버튼은 Expanded 바깥에 위치하여 고정 크기를 유지
          MarketingOrderStatusButton(
            status: status,
          ),
        ],
      ),
    );
  }
}
