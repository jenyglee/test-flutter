import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_area.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';

class QrSelectScreen extends StatelessWidget {
  final String role; // TODO : role(staff/owner) 값으로 스태프를 등록하지, 관리자를 등록할지 전달해주세요.
  const QrSelectScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: role == "staff" ? "스태프 등록" : "관리자 등록",
        onBack: () {
          context.pop();
        },
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(8.0),
              ButtonArea(
                title: "QR코드 스캔하기",
                onPress: () {
                  context.pushNamed(
                    qrSelectScanRouteName,
                    pathParameters: {
                      "role": role, // role 값을 함께 전달
                    },
                  );
                },
                showArrow: true,
              ),
              ButtonArea(
                title: "코드 번호로 등록하기",
                onPress: () {
                  context.pushNamed(
                    qrSelectTextRouteName,
                    pathParameters: {
                      "role": role, // role 값을 함께 전달
                    },
                  );
                },
                showArrow: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
