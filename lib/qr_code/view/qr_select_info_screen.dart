import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/description_label.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:plandar/qr_code/repository/qr_designer_repository.dart';
import 'package:plandar/qr_code/view/qr_select_scan_screen.dart';

final nameProvider = StateProvider<String>((ref) => "");
final stylistProvider = StateProvider<String>((ref) => "");
final mbtiProvider = StateProvider<String>((ref) => "");
// final genderProvider = StateProvider<String>((ref) => "");
// final birthdayProvider = StateProvider<String>((ref) => "");
final phoneProvider = StateProvider<String>((ref) => "");
final addressProvider = StateProvider<String>((ref) => "");

final dio = Dio();

class QrSelectInfoScreen extends ConsumerStatefulWidget {
  final String encryptDesignerId;
  final String role;
  const QrSelectInfoScreen({
    super.key,
    required this.encryptDesignerId,
    required this.role,
  });

  @override
  ConsumerState<QrSelectInfoScreen> createState() => _StaffQrScanInfoScreen();
}

class _StaffQrScanInfoScreen extends ConsumerState<QrSelectInfoScreen> {
  late Future<QrDesigner> future;

  @override
  void initState() {
    super.initState();
    String originalString = widget.encryptDesignerId;
    String encryptDesignerId = originalString.replaceAll(RegExp(r'[{}]+'), '');
    future = fetchDesignerInfo(encryptDesignerId: encryptDesignerId);
  }

  Future<QrDesigner> fetchDesignerInfo({
    String? encryptDesignerId,
    String? memberRole,
  }) async {
    loggerNoStack.f(encryptDesignerId);
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = QrDesignerRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.fetchDesignerInfo(
          encryptDesignerId: encryptDesignerId ?? "",
          memberRole: widget.role == "owner" ? "OWNER" : "DESIGNER");
      if (response.data != null) {
        ref.read(nameProvider.notifier).state = response.data?.name ?? "";
        ref.read(stylistProvider.notifier).state = response.data?.nickname ?? "";
        ref.read(mbtiProvider.notifier).state = response.data?.mbti ?? "";
        // ref.read(genderProvider.notifier).state = response.data?.gender ?? "";
        // ref.read(birthdayProvider.notifier).state = response.data?.birth ?? "";
        ref.read(phoneProvider.notifier).state = response.data?.phoneNumber ?? "";
        ref.read(addressProvider.notifier).state = response.data?.address ?? "";
        return response.data!;
      } else {
        return response.data!;
      }
    } on DioException catch (e) {
      print("QR 조회 에러: ${e.response!.data["message"]}");
    }
    return QrDesigner();
  }

  @override
  Widget build(BuildContext context) {
    final String name = ref.watch(nameProvider);
    final String stylist = ref.watch(stylistProvider);
    final String mbti = ref.watch(mbtiProvider);
    // final String gender = ref.watch(genderProvider);
    // final String birthday = ref.watch(birthdayProvider);
    final String phone = ref.watch(phoneProvider);
    final String address = ref.watch(addressProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "정보 확인 하기",
        onBack: () async {
          ref.read(isScannedProvider.notifier).state = false; // 상태 초기화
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
                  Gap(45.0),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 19),
                    child: DescriptionLabel(content: name, labelText: "Name"),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 19),
                    child: DescriptionLabel(content: stylist, labelText: "Stylist"),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 19),
                    child: DescriptionLabel(content: mbti, labelText: "MBTI"),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 19),
                    child: DescriptionLabel(content: phone, labelText: "Phone"),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 19),
                    child: DescriptionLabel(content: address, labelText: "Address"),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 30.0),
                child: ButtonContainer(
                    title: "등록하기",
                    onPress: () async {
                      dio.interceptors.add(CustomInterceptor(storage: storage));
                      try {
                        final repository =
                            QrDesignerRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
                        final resp = await repository.registerDesignerToStore(
                          encryptDesignerId: widget.encryptDesignerId,
                        );
                        loggerNoStack.f("API Response: $resp");
                        loggerNoStack.f(resp.code);
                        loggerNoStack.f(resp.data);
                        loggerNoStack.f(resp.message);

                        if (resp.code == "S200") {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return PopupBasic(
                                content: '조인이 완료되었습니다.',
                                buttonTextFirst: "확인",
                                onPressFirst: () {
                                  context.pop();
                                  context.pop();
                                  // extra 파라미터로 1을 전달해 초기 인덱스를 StaffScreen으로 설정
                                  context.replaceNamed(rootTabRouteName, extra: 1);
                                },
                              );
                            },
                          );
                        }
                      } on DioException catch (e) {
                        loggerNoStack.w(e.message);
                        loggerNoStack.w(e.response!.data);
                        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
                        switch (errorResponse.code) {
                          case "M013":
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return PopupBasic(
                                  content: '회원 정보를 찾을 수 없습니다.',
                                  buttonTextFirst: "확인",
                                  onPressFirst: () {
                                    context.pop();
                                    context.pop();
                                  },
                                );
                              },
                            );
                            break;
                          case "M019":
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return PopupBasic(
                                  content: '뷰카프로에 등록되지 않은 회원입니다.',
                                  buttonTextFirst: "확인",
                                  onPressFirst: () {
                                    context.pop();
                                    context.pop();
                                  },
                                );
                              },
                            );
                            break;
                          case "M024":
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return PopupBasic(
                                  content: '잘못된 QR입니다.',
                                  buttonTextFirst: "확인",
                                  onPressFirst: () {
                                    context.pop();
                                    context.pop();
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
                                  buttonTextFirst: "확인",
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
                                  buttonTextFirst: "확인",
                                  onPressFirst: () {
                                    context.pop();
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
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
