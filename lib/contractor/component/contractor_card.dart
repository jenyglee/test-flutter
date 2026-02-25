import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:plandar/contractor/model/contractor_model.dart';
import 'package:shimmer/shimmer.dart';

class ContractorCard extends StatelessWidget {
  final ContractorResponse value;
  final void Function(int id) onPress;

  const ContractorCard({
    super.key,
    required this.value,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPress.call(value.salonId);
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: 26.0),
        child: Hero(
          tag: "contractor_${value.salonId}_content",
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Card(
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    children: [
                      // 대표 이미지
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: CachedNetworkImage(
                            width: double.infinity,
                            height: double.infinity,
                            imageUrl: value.representationImage ?? "",
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                color: Colors.grey[300],
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              alignment: Alignment.center,
                              color: Colors.black,
                              child: Text(
                                "이미지가 없습니다",
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // 배경색 (아래 1/3 영역)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: MediaQuery.of(context).size.height / 13,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                            color: Color(
                              int.parse((value.representationColor ?? '#FFFFFF')
                                  .replaceFirst('#', '0xff')),
                            ),
                          ),
                        ),
                      ),
                      // 로고 이미지
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: MediaQuery.of(context).size.height / 13,
                          alignment: Alignment.center,
                          child: SizedBox(
                            height: 50,
                            width: 160,
                            child: CachedNetworkImage(
                              imageUrl: value.logoImage ?? "",
                              fit: BoxFit.contain,
                              errorWidget: (context, url, error) => Container(
                                alignment: Alignment.center,
                                color: Colors.black,
                                child: Text(
                                  "로고 이미지가 없습니다",
                                  style: TextStyle(fontSize: 16, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
