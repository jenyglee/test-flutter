import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_area.dart';
import 'package:plandar/common/components/button/button_area_brand.dart';
import 'package:plandar/common/components/info/divide_title.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/splash/provider/app_version_provider.dart';
import 'package:plandar/splash/provider/more_provider.dart';
import 'package:plandar/splash/model/brand_list_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

// FutureProvider for BrandListModel
final brandListProvider = FutureProvider<List<BrandListModel>>((ref) async {
  return await ref.read(moreProvider.notifier).getBrandList();
});

class MoreScreen extends ConsumerStatefulWidget {
  MoreScreen({super.key});

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen> {
  String _version = '';
  String? brandType;
  String? applyWatingcount = '0';

  @override
  void initState() {
    super.initState();
    _loadVersionInfo();
    _initPackageInfo();

    Future.delayed(Duration.zero, () {
      ref.refresh(brandListProvider);
      _userBrandType();
    });
  }

  Future<void> _loadVersionInfo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _version = prefs.getString('appVersion') ?? '';
    });
  }

  Future<void> _userBrandType() async {
    final brandType = await ref.read(moreProvider.notifier).getMyBrandType();
    final applyWatingcount = await ref.read(moreProvider.notifier).getApplyHistoryCount();
    setState(() {
      this.brandType = brandType;
      this.applyWatingcount = applyWatingcount;
    });
  }

  Future<void> _initPackageInfo() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('appVersion', _version);
  }

  @override
  Widget build(BuildContext context) {
    final appVersion = ref.watch(appVersionProvider);
    // 구독: 브랜드 리스트 데이터를 가져옴
    final brandListAsync = ref.watch(brandListProvider);

    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: CustomThemeMode.themeMode,
          builder: (BuildContext context, ThemeMode mode, Widget? child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  DivideTitle(content: "D to A ACADEMY"),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/ic_note_green400_20.svg',
                    semanticLabel: '디투에이 교육 정보',
                    title: "D to A 교육 정보",
                    onPress: () async {
                      loggerNoStack.i('디투에이 교육 정보');
                      final result = await context.pushNamed(
                        moreLearningResourcesCenterRouteName,
                        queryParameters: {
                          "type": "DTOA_INFO",
                          "title": "D to A 교육 정보",
                        },
                      );
                      if (result == 'success') {
                        loggerNoStack.i('디투에이 교육 자료실로 부터 돌아옴');
                        _userBrandType();
                      }
                    },
                  ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/bulb.svg',
                    semanticLabel: '디투에이 교육 자료실',
                    title: "D to A 교육 자료실",
                    onPress: () async {
                      loggerNoStack.i('디투에이 교육 자료실 클릭');
                      final result = await context.pushNamed(
                        moreLearningResourcesCenterRouteName,
                        queryParameters: {
                          "type": "DTOA",
                          "title": "D to A 교육 자료실",
                        },
                      );
                      if (result == 'success') {
                        loggerNoStack.i('디투에이 교육 자료실로 부터 돌아옴');
                        _userBrandType();
                      }
                    },
                  ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/smart_consulting.svg',
                    semanticLabel: '디투에이 스마트상담',
                    title: "D to A 스마트상담",
                    onPress: () async {
                      loggerNoStack.i('디투에이 스마트상담 클릭');
                      final result = await context.pushNamed(smartCunsultingRouteName);
                      if (result == 'success') {
                        loggerNoStack.i('디투에이 스마트상담으로 부터 돌아옴');
                        _userBrandType();
                      }
                    },
                  ),
                  DivideTitle(content: "서비스"),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/docs.svg',
                    semanticLabel: '자료실',
                    title: "자료실",
                    onPress: () {
                      context.pushNamed(fileRouteName);
                    },
                  ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/salon_ess.svg',
                    semanticLabel: '살롱 필수 품목',
                    title: "살롱 필수 품목",
                    onPress: () async {
                      context.pushNamed(
                        contractorListRouteName,
                        pathParameters: {
                          "infoType": "ESSENTIAL",
                        },
                      );
                    },
                  ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/biz_info.svg',
                    semanticLabel: '다양한 업체 정보',
                    title: "다양한 업체 정보",
                    onPress: () async {
                      context.pushNamed(
                        contractorListRouteName,
                        pathParameters: {
                          "infoType": "DIVERSE_BUSINESS",
                        },
                      );
                    },
                  ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/edu_info.svg',
                    semanticLabel: '아카데미 협약업체정보',
                    title: "아카데미 협약업체정보",
                    onPress: () {
                      context.pushNamed(
                        contractorListRouteName,
                        pathParameters: {
                          "infoType": "TRAINING_BUSINESS",
                        },
                      );
                    },
                  ),
                  if (brandType != null && brandType != 'AMANNA')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/ic_legalconsult_22.svg',
                      semanticLabel: '법률 자문 요청',
                      title: "법률 자문 요청",
                      onPress: () async {
                        loggerNoStack.i('법률 자문 요청 클릭');
                        final result = await context.pushNamed(legalAdviceRouteName);
                        if (result == 'success') {
                          loggerNoStack.i('법률 자문 요청으로 부터 돌아옴');
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType != null && brandType != 'AMANNA')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/visiting_instructor.svg',
                      semanticLabel: '방문 강사 요청',
                      title: "방문 강사 요청",
                      onPress: () async {
                        loggerNoStack.i('방문 강사 요청 클릭');
                        final result = await context.pushNamed(requestTutorVisit);
                        if (result == 'success') {
                          loggerNoStack.i('방문 강사 요청으로 부터 돌아옴');
                          _userBrandType();
                        }
                      },
                    ),
                  ButtonArea(
                    isLeftIcon: true,
                    iconAsset:
                    'assets/images/ssalonpick_heart.png',
                    semanticLabel: '살롱픽 다운받기 클릭',
                    title: "근무지가 달라도 혜택은 하나로",
                    onPress: () async {
                      final isIOS = Platform.isIOS;
                      final storeUrl = isIOS
                          ? 'https://apps.apple.com/app/6747164569' // 실제 App Store URL
                          : 'https://play.google.com/store/apps/details?id=com.huuimcm.ssalonpick.ssalonpick&hl=ko'; // 실제 Play Store URL
                      final uri = Uri.parse(storeUrl);
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                      loggerNoStack.i('살롱픽 클릭');
                    },
                  ),

                  if (brandType != null)
                    DivideTitle(
                      content: "간편 신청",
                      isSimpleApply: true,
                      iconBtnTitle: "신청내역",
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/edu_info.svg',
                      onTap: () async {
                        final result = await context.pushNamed(applyHistoryRouteName);
                        if (result == 'success') {
                          loggerNoStack.i('신청내역으로 부터 돌아옴');
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType != null && brandType != 'KAIKIKI')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                      'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/ic_comeback_22.svg',
                      semanticLabel: '컴백 수당 신청',
                      title: "컴백 수당 신청",
                      onPress: () async {
                        loggerNoStack.i('컴백 수당 신청 클릭');
                        final result = await context.pushNamed(comebackAllowanceRouteName);
                        if (result == 'success') {
                          loggerNoStack.i('컴백 수당 신청으로 부터 돌아옴');
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType != null && brandType != 'KAIKIKI')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/store_visit.svg',
                      semanticLabel: '매장 방문 신청',
                      title: "매장 방문 신청",
                      onPress: () async {
                        final result = await context.pushNamed(storeVisitRouteName);
                        if (result == 'success') {
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType == 'HUUIM')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/position_promo.svg',
                      semanticLabel: '타이틀 신청',
                      title: "타이틀 신청",
                      onPress: () async {
                        final result = await context.pushNamed(applyPositionChange);
                        loggerNoStack.i('타이틀 신청 결과: $result');
                        if (result == 'success') {
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType == 'LLOYDBOMB')
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/position_promo.svg',
                      semanticLabel: '타이틀 신청',
                      title: "타이틀 신청",
                      onPress: () async {
                        final result = await context.pushNamed(applyTopDesigner);
                        if (result == 'success') {
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType != null)
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/resort_benefit.svg',
                      semanticLabel: '리조트 이용 혜택 신청',
                      title: "리조트 이용 혜택 신청",
                      onPress: () async {
                        final result = await context.pushNamed(applyResort);
                        if (result == 'success') {
                          _userBrandType();
                        }
                      },
                    ),
                  if (brandType != null)
                    ButtonArea(
                      isLeftIcon: true,
                      iconAsset:
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/marketing_order.svg',
                      semanticLabel: '마케팅 오더 요청',
                      title: "마케팅 오더 요청",
                      onPress: () async {
                        final result = await context.pushNamed(marketingOrder);
                        // if (result == 'success') {
                        //   _userBrandType();
                        // }
                      },
                    ),
                  DivideTitle(
                    content: "브랜드 소개",
                    isSimpleApply: true,
                    iconBtnTitle: "본사문의",
                    onTap: () async {
                      context.pushNamed(moreContactsRouteName);
                    },
                  ),
                  // 예시: API로 받아온 브랜드 리스트 데이터를 UI에 표시
                  brandListAsync.when(
                    data: (list) {
                      // 1) 타입에 따라 분리
                      final normalBrands = list.where((b) => b.type != 'MOU').toList();
                      final mouBrands = list.where((b) => b.type == 'MOU').toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 2) 일반 브랜드
                          ...normalBrands.map((brand) => ButtonAreaBrand(
                                isIconUrl: true,
                                isLeftIcon: true,
                                iconAsset: brand.iconImage,
                                logoImage: brand.logoImage,
                                semanticLabel: brand.logoTitle,
                                onPress: () async {
                                  loggerNoStack.i("${brand.iconTitle} 클릭");
                                  final uri = Uri.parse('${brand.url}');
                                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                                },
                              )),


                        ],
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (err, _) => Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text('브랜드 리스트 로드 실패: $err'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

void _launchURL(String url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}
