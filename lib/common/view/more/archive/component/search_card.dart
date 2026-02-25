import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

enum SearchCardType { normal, image }

class SearchCard extends StatelessWidget {
  final SearchCardType type;
  final String categoryName;
  final String title;
  final String? imgUrl;
  final bool readOrNot;
  final void Function(int id) onPress;
  final int maxLines;

  const SearchCard({
    super.key,
    this.type = SearchCardType.normal,
    required this.categoryName,
    required this.title,
    required this.imgUrl,
    required this.onPress,
    required this.readOrNot,
    this.maxLines = 2,
  });

  @override
  Widget build(BuildContext context) {
    if (type == SearchCardType.normal)
      return GestureDetector(
        onTap: () {
          onPress(1);
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          color: readOrNot == true ? black : backColor2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 11.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categoryName,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                ),
                Gap(3.0),
                Text(
                  title,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.head2,
                    readOrNot == true ? grey300 : white,
                  ),
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          ),
        ),
      );
    else
      return GestureDetector(
        onTap: () {
          onPress(1);
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          color: readOrNot == true ? black : backColor2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  imgUrl!,
                  fit: BoxFit.cover,
                  width: 160,
                  height: 112,
                ),
                Gap(15.0),
                Expanded(
                  child: Text(
                    title,
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.head2,
                      readOrNot == true ? grey300 : white,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            ),
          ),
        ),
      );
  }
}
