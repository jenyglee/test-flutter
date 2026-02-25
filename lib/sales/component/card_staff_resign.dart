import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum CardStaffResignType { normal, subOwner }

class CardStaffResign extends StatelessWidget {
  final CardStaffResignType type;
  final SalesItemModel value;
  final void Function(
    int id,
    String role,
    String userName,
    String hasRequestResign,
    int index,
    int? memberStoreId,
    String? memberStatus,
  ) onPress; // 콜백 시그니처 수정
  final int index;

  const CardStaffResign({
    super.key,
    this.type = CardStaffResignType.normal,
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
              value.memberStoreId ?? -1, // memberStoreId null 처리
              value.memberStatus, // memberStatus 전달
            ); // role 전달
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
            color: backColor2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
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
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey400),
                        )
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${value.nickname} ${value.role}",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6),
                    ),
                    Text(
                      "${value.workingMonth}개월",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                    ),
                    Text(
                      "${value.joinDate?.substring(2)} ~ ${value.resignationDate?.substring(2)}",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body8, grey300),
                    ),
                    // Gap(5.0),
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
