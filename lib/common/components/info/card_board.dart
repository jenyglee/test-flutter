import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

class CardBoard extends StatelessWidget {
  final NoticeListItemModel value;
  final int maxLines;
  final void Function(int id) onPress;
  final bool? showArrow;

  const CardBoard({
    super.key,
    required this.onPress,
    required this.value,
    this.showArrow,
    this.maxLines = 2,
  });

  factory CardBoard.fromModel({
    required NoticeListItemModel model,
    int maxLines = 2,
    required void Function(int id) onPress,
    bool showArrow = false,
  }) {
    return CardBoard(
      onPress: onPress,
      value: model,
      maxLines: maxLines,
      showArrow: showArrow,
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
            color: value.readOrNot == true ? black : backColor2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    value.categoryName,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                ),
                Gap(3.0),
                Padding(
                  padding: EdgeInsets.only(left: (value.includesVideo ?? false) ? 7.0 : 16.0, right: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          if (value.includesVideo ?? false)
                            Semantics(
                              label: "재생 아이콘",
                              child: SvgPicture.asset(
                                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/o_video_active.svg"),
                            ),
                          Container(
                            width: (value.includesVideo ?? false)
                                ? MediaQuery.of(context).size.width - 64
                                : MediaQuery.of(context).size.width - 32,
                            child: Text(
                              value.title,
                              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2,
                                  value.readOrNot == true ? grey300 : white),
                              maxLines: maxLines,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (showArrow == true)
                        Semantics(
                          label: "화살표",
                          child: SvgPicture.asset(
                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg'),
                        ),
                    ],
                  ),
                ),
                // Gap(3.0),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
                //   child: Text(
                //     "${value.organization} ${value.createdDate}",
                //     style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey400),
                //   ),
                // )
              ],
            ),
          ),
        );
      },
    );
  }
}
