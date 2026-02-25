import 'dart:io';

import 'package:flutter/material.dart';

class ProfilePhotoButton extends StatelessWidget {
  final VoidCallback onPressed;
  final File? image;

  const ProfilePhotoButton({
    Key? key,
    required this.onPressed,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: Colors.black, // 보더 색상
          width: 1.0, // 보더 두께
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0), // 반경 10
        ),
        minimumSize: Size(double.infinity, 150.0), // 버튼의 크기
        backgroundColor: Colors.transparent, // 배경색을 투명으로 설정
        padding: EdgeInsets.zero, // 내부 패딩을 제거
      ),
      child: image == null
          ? Center(
              child: Text(
                "여기에 프로필 사진을 첨부하세요",
                style: TextStyle(
                  color: Colors.black54, // 안내 텍스트 색상
                  fontSize: 16.0, // 텍스트 크기
                ),
              ),
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.file(
                image!,
                width: double.infinity,
                height: 150.0,
                fit: BoxFit.cover,
              ),
            ),
    );
  }
}
