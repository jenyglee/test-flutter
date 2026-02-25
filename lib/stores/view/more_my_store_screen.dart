import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/button/radio_store.dart';
import 'package:plandar/common/components/button/select_store.dart';
import 'package:plandar/common/components/info/description_label.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/components/popup/popup_address.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/view/login/login_store_screen.dart';
import 'package:plandar/stores/model/stores_certifications_model.dart';
import 'package:plandar/stores/model/stores_my_model.dart';
import 'package:plandar/stores/repository/stores_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 공통 반환 타입 정의
abstract class StoreData {}

/// fetchStoreInfo()가 성공한 경우 반환할 데이터 타입
class MyStoreData extends StoreData {
  final StoresMyModel storeInfo;
  final bool isConnected;
  MyStoreData({required this.storeInfo, required this.isConnected});
}

/// fetchStoreInfo()가 실패하여 getStoresCertifications()로 대체된 경우 반환할 데이터 타입
class CertificationData extends StoreData {
  final List<StoresCertificationsModel> certifications;
  CertificationData({required this.certifications});
}

class MoreMyStoreScreen extends ConsumerStatefulWidget {
  const MoreMyStoreScreen({super.key});

  @override
  ConsumerState<MoreMyStoreScreen> createState() => _MoreMyStoreScreen();
}

class _MoreMyStoreScreen extends ConsumerState<MoreMyStoreScreen> {
  late Future<StoreData> _future;
  bool isConnected = true; // fetchStoreInfo() 호출 시 연결 상태 체크 변수
  int? radioValue; // 매장 선택값 (Certification UI에서 사용)

  @override
  void initState() {
    super.initState();
    // 최초에 fetchStoreInfo()를 시도, 실패 시 certifications 호출
    _future = getStoreData();
  }

  /// 기존 fetchStoreInfo() 함수 (StoresMyModel 반환)
  Future<StoresMyModel> fetchStoreInfo() async {
    try {
      final response = await ref.read(storeRepositoryProvider).getMyStores();
      if (response.data != null) {
        return response.data!;
      }
      throw Exception("데이터가 없습니다.");
    } on DioException catch (e) {
      print("QR 조회 에러: ${e.response?.data["message"]}");
      loggerNoStack.w("에러코드는 뭐야: ${e.response?.data["code"]}");
      if (e.response != null && e.response?.data["code"] == "S001") {
        setState(() {
          isConnected = false;
        });
      } else {
        setState(() {
          isConnected = true;
        });
      }
      throw Exception(e.response?.data["message"] ?? "알 수 없는 에러");
    }
  }

  /// 새로운 getStoresCertifications() 함수 (리스트 반환)
  Future<List<StoresCertificationsModel>> getStoresCertifications() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getCertificationsStores();
      return response.data!;
    } on DioException catch (e) {
      print("매장 조회 에러: ${e.response?.data["message"]}");
      return [];
    }
  }

  /// fetchStoreInfo() 시도 후 성공 시 MyStoreData, 실패 시 CertificationData 반환
  Future<StoreData> getStoreData() async {
    try {
      StoresMyModel storeInfo = await fetchStoreInfo();
      return MyStoreData(storeInfo: storeInfo, isConnected: isConnected);
    } catch (e) {
      List<StoresCertificationsModel> certifications = await getStoresCertifications();
      return CertificationData(certifications: certifications);
    }
  }

  /// 매장 추가 함수 – 추가 후 getStoreData() 재호출
  void addStore(int storeId) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.addStore(storeId: storeId);
      if (response.code == "S200") {
        setState(() {
          _future = getStoreData();
        });
      } else {
        loggerNoStack.w("매장 추가 실패: ${response.message}");
      }
    } on DioException catch (e) {
      print("지점 추가 에러 : ${e.response?.data["message"]}");
      loggerNoStack.w("지점 추가 에러 코드: ${e.response?.data["code"]}");
    }
  }

  /// Certification UI에서 매장 선택 시 실행하는 함수
  void changeRadioValue(int id, String storeName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(CURRENT_STORE, storeName);
    setState(() {
      radioValue = id;
    });
  }

  /// 인증 대기 등 상태에 따른 팝업 호출 함수
  void openClosePopup(StoresCertificationsModel item) {
    if (item.status == StoresCertificationsStatus.APPROVAL_WAITING) {
      showDialog(
        context: context,
        barrierColor: Theme.of(context).colorScheme.surface.withOpacity(0),
        builder: (_) {
          return PopupBasic(
            content: "지점 승인 대기 중입니다. 취소하시겠습니까?",
            buttonTextFirst: "예",
            onPressFirst: () async => onCloseCard(item.memberStoreId, item.status, item.storeName),
            buttonTextSecond: "아니오",
            onPressSecond: () {
              Navigator.pop(context);
            },
          );
        },
      );
    } else {
      onCloseCard(item.memberStoreId, item.status, item.storeName);
    }
  }

  /// Certification UI에서 매장 삭제/취소 호출 함수
  void onCloseCard(int storeId, StoresCertificationsStatus status, String storeName) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      if (status == StoresCertificationsStatus.APPROVAL_WAITING) {
        await repository.cancelCertificationsStore(memberStoreId: storeId);
        setState(() {
          _future = getStoreData();
        });
        Navigator.pop(context);
      }
      if (status == StoresCertificationsStatus.APPROVAL_REFUSAL ||
          status == StoresCertificationsStatus.APPROVAL_CANCEL ||
          status == StoresCertificationsStatus.APPROVAL_RESIGN) {
        await repository.deleteCertificationsStore(memberStoreId: storeId);
        setState(() {
          _future = getStoreData();
        });
      }
    } on DioException catch (e) {
      print("삭제 에러 : ${e.response?.data["message"]}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return FutureBuilder<StoreData>(
          future: _future,
          builder: (context, snapshot) {
            HeaderType headerType = HeaderType.back_center_title_change;
            if (snapshot.connectionState == ConnectionState.waiting) {
              // 로딩 중에는 기본 UI 표시
              return Scaffold(
                appBar: Header(
                  type: HeaderType.none,
                  title: "내 매장",
                  onBack: () {
                    Navigator.pop(context);
                  },
                ),
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              // 에러 발생 시 관리자 문의 문구
              return Scaffold(
                appBar: Header(
                  type: HeaderType.back_with_center_title,
                  title: "내 매장",
                  onBack: () {
                    Navigator.pop(context);
                  },
                ),
                body: Center(
                  child: TextNotFound(value: '에러가 발생했습니다. 관리자에 문의 부탁드립니다.'),
                ),
              );
            }
            if (snapshot.hasData) {
              // fetchStoreInfo() 성공 – 기존 UI 적용
              if (snapshot.data is MyStoreData) {
                MyStoreData data = snapshot.data as MyStoreData;
                StoresMyModel storeInfo = data.storeInfo;
                headerType = data.isConnected
                    ? HeaderType.back_center_title_change
                    : HeaderType.back_with_center_title;
                // 임시 item 생성 (원래 데이터 기반으로 필요한 경우 수정)
                StoresCertificationsModel item = StoresCertificationsModel(
                  memberStoreId: 1,
                  storeName: storeInfo.name,
                  status: StoresCertificationsStatus.APPROVAL_COMPLETE,
                );
                return Scaffold(
                  appBar: Header(
                    type: headerType,
                    title: "내 매장",
                    onBack: () {
                      Navigator.pop(context);
                    },
                  ),
                  body: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (data.isConnected)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 33.0, vertical: 45.0),
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
                                  decoration: BoxDecoration(
                                    color: grey800,
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: RadioStore(
                                    item: item,
                                    isSelected: true,
                                    changeRadioValue: (int id, String storeName) {
                                      // 추가 로직이 필요하면 여기에 작성
                                    },
                                  ),
                                ),
                                const Gap(25.0),
                                DescriptionLabel(
                                    content: storeInfo.phoneNumber, labelText: "Number"),
                                const Gap(19.0),
                                DescriptionLabel(
                                    content: storeInfo.openDate, labelText: "Start day"),
                                const Gap(19.0),
                                DescriptionLabel(content: storeInfo.address, labelText: "Address"),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }
              // fetchStoreInfo() 실패 – 새로운 UI 적용 (getStoresCertifications() 결과)
              else if (snapshot.data is CertificationData) {
                CertificationData data = snapshot.data as CertificationData;
                List<StoresCertificationsModel> certifications = data.certifications;
                return Scaffold(
                  appBar: Header(
                    type: certifications.isEmpty
                        ? HeaderType.back_with_center_title
                        : HeaderType.back_with_center_title,
                    title: "내 매장",
                    onBack: () {
                      Navigator.pop(context);
                    },
                  ),
                  body: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 46.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const Gap(110.0),
                                if (certifications.isEmpty)
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              barrierColor: Theme.of(context)
                                                  .colorScheme
                                                  .surface
                                                  .withOpacity(0),
                                              builder: (_) {
                                                return PopupAddress((id) {
                                                  addStore(id);
                                                });
                                              },
                                            );
                                          },
                                          child: SvgPicture.asset(
                                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_circle.svg",
                                          ),
                                        ),
                                        const Gap(40.0),
                                        Text(
                                          "운영 중인 지점을 등록해 주세요.\n지점 승인 후 서비스 이용이 가능합니다.",
                                          textAlign: TextAlign.center,
                                          style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body5),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (certifications.isNotEmpty)
                                  Expanded(
                                    child: ListView.separated(
                                      itemBuilder: (_, index) {
                                        final item = certifications[index];
                                        bool isSelected = item.memberStoreId == radioValue;
                                        return Column(
                                          children: [
                                            if (item.status ==
                                                StoresCertificationsStatus.APPROVAL_COMPLETE)
                                              SelectStore(
                                                item: item,
                                                isSelected: isSelected,
                                                changeRadioValue: changeRadioValue,
                                              ),
                                            if (item.status !=
                                                StoresCertificationsStatus.APPROVAL_COMPLETE)
                                              NotCompleteCard(
                                                item: item,
                                                openClosePopup: openClosePopup,
                                              ),
                                          ],
                                        );
                                      },
                                      separatorBuilder: (_, index) => const Gap(14.0),
                                      itemCount: certifications.length,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const Gap(45.0),
                          if (certifications.isNotEmpty) ...[
                            const Gap(45.0),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  barrierColor:
                                      Theme.of(context).colorScheme.surface.withOpacity(0),
                                  builder: (_) {
                                    return PopupAddress((id) {
                                      addStore(id);
                                    });
                                  },
                                );
                              },
                              child: SvgPicture.asset(
                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_circle.svg",
                              ),
                            ),
                            const Gap(0.0),
                          ],
                          const Gap(180.0),
                        ],
                      ),
                    ),
                  ),
                );
              }
            }
            return Container();
          },
        );
      },
    );
  }
}
