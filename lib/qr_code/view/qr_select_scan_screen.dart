import 'dart:developer';
import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_text.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/components/popup/popup_wrap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/permission_utils.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:plandar/qr_code/repository/qr_designer_repository.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

final isScannedProvider = StateProvider<bool>((ref) => false);

class QrSelectScanScreen extends ConsumerStatefulWidget {
  final String role; // staff, owner
  const QrSelectScanScreen({
    super.key,
    required this.role,
  });

  @override
  ConsumerState<QrSelectScanScreen> createState() => _QrSelectScanScreen();
}

class _QrSelectScanScreen extends ConsumerState<QrSelectScanScreen> with WidgetsBindingObserver {
  late Barcode result;

  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  void initState() {
    super.initState();
    cameraPermissionCheck();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (controller != null) {
      if (state == AppLifecycleState.resumed) {
        controller!.resumeCamera();
      } else {
        controller!.pauseCamera();
      }
    }
  }

  @override
  void reassemble() {
    super.reassemble();
    controller?.resumeCamera(); // 항상 카메라 재개
  }

  @override
  Widget build(BuildContext context) {
    print("widget.role : ${widget.role}");
    return WillPopScope(
      onWillPop: () async {
        ref.read(isScannedProvider.notifier).state = false; // 상태 초기화
        controller?.resumeCamera();
        return true;
      },
      child: Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "코드 스캔하기",
          onBack: () async {
            ref.read(isScannedProvider.notifier).state = false; // 상태 초기화
            controller?.resumeCamera();
            context.pop();
          },
        ),
        body: Column(
          children: [
            Gap(45.0),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 300,
              color: grey800,
              child: _buildQrView(context), // _buildQrView를 body에 추가
            ),
            Gap(45.0),
            Text(
              "사각 테두리안에 플랜더 스테프\nQR코드를 인식해주세요.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white),
              textAlign: TextAlign.center,
            ),
            Gap(100.0),
          ],
        ),
      ),
    );
  }

  Future<void> cameraPermissionCheck() async {
    final isPermission = await PermissionUtils.permissionCameraCheck();
    if (!isPermission) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return PopupBasic(
            content: '카메라 권한을 허용해주세요.',
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
              Navigator.pop(context);
              AppSettings.openAppSettings(type: AppSettingsType.settings);
            },
          );
        },
      );
    }
  }

  Future<QrDesigner> fetchDesignerInfo({
    required String encryptDesignerId,
    required String memberRole,
  }) async {
    final dio = Dio();
    loggerNoStack.f("현재 멤버 역할 : $memberRole");
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = QrDesignerRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.fetchDesignerInfo(
          encryptDesignerId: encryptDesignerId,
          memberRole: widget.role == "owner" ? "OWNER" : "DESIGNER");
      if (response.code == "S200") {
        loggerNoStack.i("QR 조회 성공: ${response.data}");
        controller?.pauseCamera();
        context.pushNamed(
          qrSelectInfoRouteName,
          pathParameters: {
            "encryptDesignerId": encryptDesignerId,
            "role": widget.role,
          },
        ).then((_) {
          controller?.resumeCamera();
        });

        return response.data!;
      }
    } on DioException catch (e) {
      loggerNoStack.w(e.message);
      loggerNoStack.w(e.response!.data);
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      switch (errorResponse.code) {
        case "M013":
          loggerNoStack.i("QR 조회 실패: ${errorResponse.message}");
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return PopupBasic(
                content: '등록되지 않은 코드입니다.',
                buttonTextFirst: '다시 촬영',
                onPressFirst: () {
                  ref.read(isScannedProvider.notifier).state = false;
                  Navigator.pop(context);
                  setState(() {
                    controller?.resumeCamera();
                  });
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
                buttonTextFirst: '확인',
                onPressFirst: () {
                  ref.read(isScannedProvider.notifier).state = false;
                  Navigator.pop(context);
                  setState(() {
                    controller?.resumeCamera();
                  });
                },
              );
            },
          );
          break;
        case "M024":
          loggerNoStack.i("QR 조회 실패: ${errorResponse.message}");
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return PopupBasic(
                content: '인증 실패하였습니다.',
                buttonTextFirst: '다시 촬영',
                onPressFirst: () {
                  ref.read(isScannedProvider.notifier).state = false;
                  Navigator.pop(context);
                  setState(() {
                    controller?.resumeCamera();
                  });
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
                buttonTextFirst: '확인',
                onPressFirst: () {
                  context.pop();
                  context.pop();
                },
              );
            },
          );
          break;
        case "S001":
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return PopupBasic(
                content: '매장 정보를 확인해 주세요',
                buttonTextFirst: '확인',
                onPressFirst: () {
                  context.pop();
                  context.pop();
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
                content: '매장이 등록이 되어있는 회원입니다.',
                buttonTextFirst: '확인',
                onPressFirst: () {
                  context.pop();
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
                buttonTextFirst: '확인',
                onPressFirst: () {
                  context.pop();
                },
              );
            },
          );
          break;

        default:
          break;
      }
    }
    return QrDesigner();
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) async {
      bool isScanned = ref.read(isScannedProvider);
      if (!isScanned) {
        setState(() {
          result = scanData;
        });

        if (result.code?.isNotEmpty ?? false) {
          final String encryptDesignerId = result.code!;
          loggerNoStack.i("encryptDesignerId : $encryptDesignerId");
          ref.read(isScannedProvider.notifier).state = true; // 스캔이 완료되었음을 표시
          await fetchDesignerInfo(encryptDesignerId: encryptDesignerId, memberRole: widget.role);

          // 일정 시간 동안 추가 스캔을 무시하도록 설정
          await Future.delayed(Duration(seconds: 2));
          ref.read(isScannedProvider.notifier).state = false; // 다시 스캔을 허용
        }
      }
    });
  }

  Widget _buildQrView(BuildContext context) {
    var scanArea =
        (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400)
            ? 150.0
            : 300.0;
    return QRView(
        key: qrKey,
        onQRViewCreated: _onQRViewCreated,
        overlay: QrScannerOverlayShape(
          borderColor: Colors.yellow,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea,
        ));
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
  }
}
