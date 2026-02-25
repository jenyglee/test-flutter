// side_bar_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/button/button_tooltip.dart';
import 'package:plandar/common/components/info/divide_title.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/splash/provider/more_provider.dart';
import 'package:plandar/store/component/card_half.dart';
import 'package:plandar/store/component/card_wide.dart';
import 'package:plandar/store/model/owner_list_model.dart';
import 'package:plandar/store/model/side_bar_details_info.dart';
import 'package:plandar/store/model/store_quickscroll_model.dart';
import 'package:plandar/store/provider/store_detail_provider.dart';
import 'package:plandar/store/provider/store_ownerlist_provider.dart';
import 'bar_chart_sample/bar_chart.dart';

class SideBarScreen extends ConsumerWidget {
  // ConsumerWidget에서 StatelessWidget으로 변경
  const SideBarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ownerListAsync = ref.watch(ownerListProvider);
    final bool storeLinked = ownerListAsync.maybeWhen(
      data: (ownerList) => ownerList.isNotEmpty,
      orElse: () => false,
    );
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_info,
        storeLinked: storeLinked, // 필요에 따라 동적으로 변경 가능
      ),
      body: const _BodyContent(), // 별도의 위젯으로 분리
    );
  }
}

class _BodyContent extends ConsumerStatefulWidget {
  const _BodyContent({Key? key}) : super(key: key);

  @override
  _BodyContentState createState() => _BodyContentState();
}

class _BodyContentState extends ConsumerState<_BodyContent> {
  String? brandType;

  Future<void> _userBrandType() async {
    final brandType = await ref.read(moreProvider.notifier).getMyBrandType();

    setState(() {
      this.brandType = brandType;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _userBrandType();
      final now = DateTime.now();
      ref.read(selectedDateProvider.notifier).updateDate(now.year, now.month);
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedDate = ref.watch(selectedDateProvider);
    final storeDataAsync = ref.watch(storeDataProvider);
    final ownerListAsync = ref.watch(ownerListProvider);
    final storeDetailsAsync = ref.watch(storeDetailsProvider);

    // "M034" 에러 여부를 추적하는 변수
    bool showJoinUI = false;
    if (storeDataAsync.hasError) {
      final error = storeDataAsync.error;
      if (error is Exception && error.toString().contains("M034")) {
        showJoinUI = true;
      }
    }

    return storeDataAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) {
        if (showJoinUI) {
          return _buildJoinUI(context);
        } else {
          return const Center(child: TextNotFound(value: "에러......."));
        }
      },
      data: (storeData) {
        if (storeData == null) {
          if (showJoinUI) {
            return _buildJoinUI(context);
          } else {
            return const Center(child: TextNotFound(value: "에러......."));
          }
        }

        return ValueListenableBuilder(
          valueListenable: CustomThemeMode.themeMode,
          builder: (BuildContext context, ThemeMode mode, Widget? child) {
            return SingleChildScrollView(
              key: const PageStorageKey<String>('sideBarScrollView'), // PageStorageKey 추가
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!showJoinUI) ...[
                    _buildStoreInfo(storeData, ownerListAsync, mode),
                    const Gap(15.0),
                    _buildStoreDetails(storeData, storeDetailsAsync, context),
                    const Gap(16.0),
                    _buildSalesSection(context, selectedDate, storeData),
                    const Gap(16.0),
                    SizedBox(
                      height: 300.0, // 적절한 높이 설정
                      child: BarChartSample(
                        mode: mode,
                        selectedYear: selectedDate.year,
                        selectedMonth: selectedDate.month,
                        onDateSelected: (year, month) {
                          ref.read(selectedDateProvider.notifier).updateDate(year, month);
                          // storeDataProvider가 selectedDateProvider를 watch하므로 자동으로 데이터가 갱신됩니다.
                        },
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// "M034" 에러일 때 표시할 Join UI
  Widget _buildJoinUI(BuildContext context) {
    return SingleChildScrollView(
      key: const PageStorageKey<String>('sideBarScrollView'),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DivideTitle(
            content: "Join",
            bgColor: blue500,
            textStyle: const TextStyle(color: Colors.white),
          ),
          const Gap(20.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "내 QR코드를 스캔하여 지점을 연동해 보세요."
                "\n지점 연동 후 다양한 서비스 이용이 가능합니다.",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, blue100),
              ),
              const Gap(7.0),
              GestureDetector(
                onTap: () {
                  context.pushNamed(moreMyInfoRouteName);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.5),
                  child: Text(
                    "QR코드 확인하기",
                    style: TextStyle(
                      fontFamily: "Pretendard",
                      color: blue100,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.0,
                      letterSpacing: -0.20,
                      decoration: TextDecoration.underline,
                      decorationColor: blue100,
                    ),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  /// 매출 섹션 표시 UI
  Widget _buildSalesSection(
      BuildContext context, SelectedDate selectedDate, StoreQuickscrollModel storeData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${selectedDate.year}년 ${selectedDate.month}월", // 선택된 연도와 월을 동적으로 표시
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4),
        ),
        const Gap(3.0),
        Row(
          children: [
            CardHalf(
              title: '매출 합계',
              mount: storeData.totalPrice,
            ),
            const Gap(8.0),
            CardHalf(
              title: '객단가',
              mount: storeData.customerTransaction,
            ),
          ],
        ),
        const Gap(7.0),
        CardWide(
          workMount: storeData.procedurePrice,
          productMount: storeData.productPrice,
          headkerMount: storeData.visitCount,
          zimusaPrice: storeData.zimusaPrice,
          zimusaRate: storeData.zimusaRate,
          brandType: brandType ?? "브랜드타입",
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "* 매출 데이터는 하루전 까지의 데이터가 표시됩니다.",
              style: PlandarTextStyles.getTextStyle(
                PlandarTextStyle.body8,
                grey600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// 매장 정보 표시 UI
  Widget _buildStoreInfo(
    StoreQuickscrollModel storeData,
    AsyncValue<List<Owner>> ownerListAsync,
    ThemeMode mode,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              storeData.storeName,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, white).copyWith(
                height: 0.0,
              ),
            ),
            const Gap(8.0),
            ownerListAsync.when(
              data: (owners) {
                if (owners.isEmpty) return Container();
                return ButtonTooltip(
                  mode: mode,
                  owners: owners,
                );
              },
              loading: () => Container(),
              error: (_, __) => Container(),
            ),
          ],
        ),
      ],
    );
  }

  /// 매장 상세 정보 표시 UI
  Widget _buildStoreDetails(
    StoreQuickscrollModel storeData,
    AsyncValue<SideBarDetailsInfoModel?> storeDetailsAsync,
    BuildContext context,
  ) {
    return storeDetailsAsync.when(
      data: (detailsInfo) {
        if (detailsInfo == null) {
          return Container();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "스토어 등급",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300).copyWith(
                height: 0.0,
              ),
            ),
            const Gap(5.0),
            Text(
              storeData.name,
              style: PlandarTextStyles.getTextStyle(
                PlandarTextStyle.body9,
                _getGradeColor(storeData.name),
              ).copyWith(
                height: 0.0,
              ),
            ),
            const Gap(5.0),
            Text(
              "${storeData.benefitPercent}%",
              style: PlandarTextStyles.getTextStyle(
                PlandarTextStyle.body9,
                _getGradeColor(storeData.name),
              ).copyWith(
                height: 0.0,
              ),
            ),
            const Gap(15.0),
            Text(
              storeData.contents,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey100),
            ),
            const Gap(8.0),
            ButtonText(
              title: "더많은 혜택보기 +",
              onPress: detailsInfo != null
                  ? () {
                      loggerNoStack.w(detailsInfo.noticeId);
                      loggerNoStack.w(detailsInfo.categoryName);
                      context.pushNamed(homeDetailRouteName, pathParameters: {
                        "id": "${detailsInfo.noticeId}",
                        "categoryName": "${detailsInfo.categoryName}",
                      });
                    }
                  : null,
              underline: true,
              fontSize: 13.0,
              weight: FontWeight.w300,
            ),
          ],
        );
      },
      loading: () => Container(),
      error: (error, stack) => Container(),
    );
  }

  /// Helper method to get grade color
  Color _getGradeColor(String gradeName) {
    final gradeTextColors = {
      "마운틴": green400,
      "블루 마운틴": blue100,
      "스카이 마운틴": amber600,
    };
    return gradeTextColors[gradeName] ?? grey300;
  }
}
