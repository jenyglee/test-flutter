import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'tabs/camera_tab.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: CameraTab(
          onPhotoTaken: (targetTabIndex) {
            // 촬영 완료 후 결과 탭 인덱스와 함께 이전 화면으로 돌아가기
            context.pop(targetTabIndex);
          },
        ),
      ),
    );
  }
}
