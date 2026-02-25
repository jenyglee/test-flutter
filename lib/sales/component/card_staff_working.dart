import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/sales/model/sales_list_model.dart';

enum CardStaffWorkingType { normal, me, owner, subOwner }

class CardStaffWorking extends StatelessWidget {
  final CardStaffWorkingType type;
  final SalesItemModel value;
  final void Function(
    int id,
    String test,
    String userName,
    String hasRequestResign,
    int index,
    int? memberStoreId,
    String memberStatus,
  ) onPress;
  final int index;

  const CardStaffWorking({
    super.key,
    this.type = CardStaffWorkingType.normal,
    required this.value,
    required this.onPress,
    required this.index,
  });

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return "";
    DateTime parsedDate = DateTime.parse(date);
    DateFormat formatter = DateFormat('yy-MM-dd');
    return formatter.format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () {
            onPress.call(
              value.memberId,
              value.role,
              value.name,
              value.hasRequestResign.toString(),
              index,
              value.memberStoreId ?? -1,
              value.memberStatus ?? "",
            );
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
            color: backColor2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (value.memberStatus == "ME")
                      Semantics(
                        label: "본인 표시",
                        child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/me_default.svg"),
                      ),
                    if (value.memberStatus == "MAIN_OWNER")
                      Semantics(
                        label: "금색 왕관",
                        child: SvgPicture.asset(
                          'assets/icons/dark/crown_gold.svg',
                        ),
                      ),
                    if (value.memberStatus == "SUB_OWNER")
                      Semantics(
                        label: "은색 왕관",
                        child: SvgPicture.asset(
                          'assets/icons/dark/crown_silver.svg',
                        ),
                      ),
                    Gap(4.0),
                    if (value.memberStatus == "STAFF") Gap(4.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "${value.name}",
                              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                            ),
                            Gap(3.0),
                            Text(
                              value.mbti,
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey400),
                            )
                          ],
                        ),
                        Gap(2.0),
                        Row(
                          children: [
                            Text(
                              "${value.workingMonth}개월",
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                            ),
                            Gap(3.0),
                            Text(
                              "(${value.joinDate?.substring(2)})",
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body8, grey300),
                            ),
                          ],
                        ),
                        Gap(3.0),
                        if (value.hasRequestResign == true)
                          Row(
                            children: [
                              Semantics(
                                  label: "포인트",
                                  child: SvgPicture.asset('assets/icons/dark/point.svg')),
                              Gap(2.0),
                              Text(
                                "연동 상태 확인 필요",
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body8, pink300),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${value.nickname} ${value.role == "ROLE_OWNER" ? "대표" : "디자이너"}",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6),
                    ),
                    // Gap(5.0),
                    Text(
                      "${NumberFormat('#,###').format(value.totalPrice)}원",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, yellow500),
                    ),
                    Text(
                      "객단가 ${NumberFormat('#,###').format(value.customerTransaction)}원",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
