import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

class CardBoardSearch extends StatelessWidget {
  final NoticeListItemModel value;
  final int maxLines;
  final void Function(int id) onPress;
  final bool isReadView;
  final bool isTopDivider;

  const CardBoardSearch({
    super.key,
    required this.onPress,
    required this.value,
    required this.isReadView,
    required this.isTopDivider,
    this.maxLines = 2,
  });

  factory CardBoardSearch.fromModel({
    required NoticeListItemModel model,
    int maxLines = 2,
    required void Function(int id) onPress,
    required bool isReadView,
    required bool isTopDivider,
  }) {
    return CardBoardSearch(
      onPress: onPress,
      value: model,
      maxLines: maxLines,
      isReadView: isReadView,
      isTopDivider: isTopDivider,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () {
            onPress.call(value.noticeId);
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(vertical: 11.0),
            color: isReadView ? (value.readOrNot == true ? black : backColor2) : black,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 첫 번째 항목일 때만 상단에 Divider 추가
                  if (isTopDivider) ...[
                    Divider(
                      color: grey600,
                      thickness: 0.3,
                      height: 0.3,
                    ),
                    Gap(9),
                  ],
                  Text(
                    value.categoryName,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                  Gap(3.0),
                  Text(
                    value.title,
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head2, value.readOrNot == true ? grey300 : white),
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
