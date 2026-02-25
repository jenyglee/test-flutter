import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

class CardBoardArchive extends StatelessWidget {
  final ArchiveModel value;
  final int maxLines;
  final void Function(int id, String categoryName) onPress;
  final bool? showArrow;

  const CardBoardArchive({
    super.key,
    required this.onPress,
    required this.value,
    this.showArrow,
    this.maxLines = 2,
  });

  factory CardBoardArchive.fromModel({
    required ArchiveModel model,
    int maxLines = 2,
    required void Function(int id, String categoryName) onPress,
    bool showArrow = false,
  }) {
    return CardBoardArchive(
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
            onPress.call(value.archiveId, value.categoryName);
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: backColor2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    top: 18.0,
                  ),
                  child: Text(
                    value.categoryName,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                  ),
                ),
                Gap(3.0),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, bottom: 18.0),
                  child: Text(
                    value.title,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, white),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
