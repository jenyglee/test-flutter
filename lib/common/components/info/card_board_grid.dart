import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:shimmer/shimmer.dart';

class CardBoardGrid extends StatelessWidget {
  final String title;
  final String imgUrl;
  final String categoryName;
  final int id;
  final void Function(int id, String categoryName) onPress;
  final int maxLines;

  const CardBoardGrid({
    super.key,
    required this.title,
    required this.imgUrl,
    required this.categoryName,
    required this.id,
    required this.onPress,
    this.maxLines = 2,
  });

  factory CardBoardGrid.fromModel({
    required String title,
    required String imgUrl,
    required String categoryName,
    required int id,
    required void Function(int id, String categoryName) onPress,
    int maxLines = 2,
    bool showArrow = false,
  }) {
    return CardBoardGrid(
      title: title,
      imgUrl: imgUrl,
      categoryName: categoryName,
      id: id,
      onPress: onPress,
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
            onPress.call(id, categoryName);
          },
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0), // 모서리 반경 10
                  child: CachedNetworkImage(
                    width: double.infinity, // MediaQuery 대신 double.infinity 사용
                    height: 112.0,
                    imageUrl: imgUrl,
                    fit: BoxFit.cover, // 이미지 비율 유지
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: double.infinity,
                        height: 112.0,
                        color: Colors.grey[300], // 스켈레톤 배경색 설정
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: double.infinity,
                      height: 112.0,
                      color: Colors.grey[300],
                      child: Icon(Icons.broken_image, size: 50, color: Colors.grey[700]),
                    ),
                  ),
                ),
                const Gap(3.0), // 필요 시 조정
                Text(
                  title,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, white).copyWith(
                    height: 1.2, // 폰트 크기 14
                  ),
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
