import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/contractor/model/contractor_model.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:shimmer/shimmer.dart';

class ContractorLinkCard extends StatelessWidget {
  final ContractorResponse value;
  final void Function(int id) onPress;
  final Function()? onTap;

  const ContractorLinkCard({
    super.key,
    required this.onPress,
    required this.value,
    this.onTap,
  });

  factory ContractorLinkCard.fromModel({
    required ContractorResponse model,
    required void Function(int id) onPress,
    required Function()? onTap,
  }) {
    return ContractorLinkCard(
      onPress: onPress,
      value: model,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    print("ContractorLinkCard.build : value.url = ${value.linkUrl}");
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(
                vertical: 11.0,
              ),
              decoration: BoxDecoration(
                color: black,
                border: Border(
                  bottom: BorderSide(
                    color: grey600, // 보더 색상
                    width: 0.3, // 보더 두께
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 50, // 정사각형 너비
                          height: 50, // 정사각형 높이
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5), // 모서리 둥글기
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5), // 이미지도 동일하게 둥글게 처리
                            child: CachedNetworkImage(
                              width: 50,
                              height: 50,
                              imageUrl: value.representationImage ?? "",
                              fit: BoxFit.cover, // 이미지가 영역을 채우도록 설정
                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  color: Colors.grey[300],
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                width: 50,
                                height: 50,
                                color: Colors.grey[300],
                                child: Icon(Icons.broken_image, size: 50, color: Colors.grey[700]),
                              ),
                            ),
                          ),
                        ),
                        Gap(7.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value.title,
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body8, white),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              Gap(3.0),
                              Text(
                                value.contents ?? '',
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
