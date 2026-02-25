import 'package:flutter/material.dart';
import 'package:plandar/brand/model/brand_model.dart';

class BrandCard extends StatelessWidget {
  final BrandInfoDetailResponse value;
  final void Function(int id) onPress;

  const BrandCard({
    super.key,
    required this.value,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPress.call(value.brandInfoId);
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: 30.0),
        child: Hero(
          tag: "brand_${value.brandInfoId}_content",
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
                          child: Image.network(
                            value.representationImage,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                alignment: Alignment.center,
                                color: Colors.black,
                                child: Text(
                                  "이미지가 없습니다",
                                  style: TextStyle(fontSize: 16, color: Colors.white),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      // 배경색 (아래 1/3 영역)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: MediaQuery.of(context).size.height / 13, // 높이를 1/13로 설정
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                            color: Color(
                                int.parse(value.representationColor.replaceFirst('#', '0xff'))),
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
                            width: 160, // 너비를 160으로 설정
                            child: Image.network(
                              value.logoImage,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  alignment: Alignment.center,
                                  color: Colors.black,
                                  child: Text(
                                    "로고 이미지가 없습니다",
                                    style: TextStyle(fontSize: 16, color: Colors.white),
                                  ),
                                );
                              },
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
