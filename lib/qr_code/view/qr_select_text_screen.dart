import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/qr_code/repository/qr_designer_repository.dart';

class QrSelectTextScreen extends StatefulWidget {
  final String role; // staff, owner
  const QrSelectTextScreen({super.key, required this.role});

  @override
  State<QrSelectTextScreen> createState() => _QrSelectTextScreenState();
}

class _QrSelectTextScreenState extends State<QrSelectTextScreen> {
  String encryptDesignerId = "";

  @override
  Widget build(BuildContext context) {
    void fetchDesignerInfo() async {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = QrDesignerRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

      try {
        final response = await repository.fetchDesignerInfo(
            encryptDesignerId: encryptDesignerId,
            memberRole: widget.role == "owner" ? "OWNER" : "DESIGNER");
        if (response.code == "S200") {
          loggerNoStack.i("QR 조회 성공: ${response.data}");
          context.pushNamed(
            qrSelectInfoRouteName,
            pathParameters: {"encryptDesignerId": encryptDesignerId, "role": widget.role},
          );
        }
      } on DioException catch (e) {
        loggerNoStack.w(e.message);
        loggerNoStack.w(e.response!.data);
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
        switch (errorResponse.code) {
          case "M024":
            loggerNoStack.i("QR 조회 실패: ${errorResponse.message}");
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '인증 실패하였습니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                    // context.pop();
                  },
                );
              },
            );
            break;
          case "M013":
            loggerNoStack.i("QR 조회 실패: ${errorResponse.message}");
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '해당 회원을 찾을 수 없습니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                    // context.pop();
                  },
                );
              },
            );
            break;
          case "M019":
            loggerNoStack.i("QR 조회 실패: ${errorResponse.message}");
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '뷰카프로에 등록되지 않은 회원입니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                    // context.pop();
                  },
                );
              },
            );
            break;

          case "M025":
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '뷰카프로에 등록되지 않은 회원입니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                    // context.pop();
                  },
                );
              },
            );
            break;

          case "S006":
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '지점 등록이 되어있는 회원입니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                    // context.pop();
                  },
                );
              },
            );
            break;

          case "M035":
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: '회원 권한의 분류가 잘못되었습니다.',
                  buttonTextFirst: "확인",
                  onPressFirst: () {
                    context.pop();
                  },
                );
              },
            );
          default:
            break;
        }
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "코드 번호 등록하기",
        onBack: () {
          context.pop();
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Gap(30.0),
                  Input(
                      design: InputDesign.contain,
                      hintText: "코드번호를 입력해주세요.",
                      value: encryptDesignerId,
                      onChange: (String value) {
                        setState(() {
                          encryptDesignerId = value;
                        });
                      })
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                  title: "다음",
                  disabled: encryptDesignerId == "",
                  onPress: () async {
                    fetchDesignerInfo();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
