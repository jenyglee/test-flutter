import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart'; // AppColors 및 색상 변수 사용

class ButtonPhotoUpload extends StatelessWidget {
  final VoidCallback onTap;
  final VoidCallback? onRemove; // 이미지 제거 시 호출되는 콜백
  final Color? backgroundColor;
  final double width;
  final double height;
  final BorderRadius borderRadius;
  final ImageProvider? image; // 이미지 제공자

  const ButtonPhotoUpload({
    Key? key,
    required this.onTap,
    this.onRemove, // 이미지 제거 콜백
    this.backgroundColor = Colors.transparent,
    this.width = 50.0,
    this.height = 50.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(6.0)),
    this.image, // 이미지 제공자
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: grey400, width: 0.5),
          borderRadius: borderRadius,
          image: image != null
              ? DecorationImage(
                  image: image!,
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: Stack(
          clipBehavior: Clip.none, // 'X' 버튼이 컨테이너 밖으로 벗어나지 않도록
          children: [
            // '+' 아이콘을 중앙에 배치 (이미지가 없는 경우)
            if (image == null)
              Center(
                child: Text(
                  "+",
                  style: TextStyle(color: grey400, fontSize: 24),
                ),
              ),
            // 'X' 버튼을 오른쪽 위에 배치 (이미지가 있는 경우)
            if (image != null && onRemove != null)
              Positioned(
                top: -8,
                right: -8,
                child: GestureDetector(
                  onTap: onRemove, // 'X' 버튼 클릭 시 호출되는 콜백
                  child: Container(
                    decoration: BoxDecoration(
                      color: pink300,
                      shape: BoxShape.circle,
                      border: Border.all(color: pink300, width: 1.5),
                    ),
                    child: Icon(
                      Icons.close,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
