import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

class CardBoardPost extends StatelessWidget {
  final NoticeListItemModel value;
  final int maxLines;
  final void Function(int id) onPress;

  const CardBoardPost({
    super.key,
    required this.onPress,
    required this.value,
    this.maxLines = 2,
  });

  factory CardBoardPost.fromModel({
    required NoticeListItemModel model,
    int maxLines = 2,
    required void Function(int id) onPress,
  }) {
    return CardBoardPost(
      onPress: onPress,
      value: model,
      maxLines: maxLines,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value.categoryName,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                  Gap(3.0),
                  if (value.thumbnailUrl != null) ...[
                    Image.network(
                      value.thumbnailUrl!,
                      width: MediaQuery.of(context).size.width,
                      height: 130,
                      fit: BoxFit.cover,
                    ),
                    Gap(7.0)
                  ],
                  Text(
                    value.title,
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head2, value.readOrNot == true ? grey300 : white),
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(3.0),
                  Row(
                    children: [
                      Semantics(
                        label: "말풍선",
                        child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/chat_small.svg"),
                      ),
                      Gap(3.0),
                      Text(
                        "${value.replyCount}",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey400),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
