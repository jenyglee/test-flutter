import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_history/view/apply_status_button.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/provider/apply_top_designer_provider.dart';

List<RadioModel> cutChargeRadios = [
  RadioModel(1, "탑 디렉터 (커트비 18,000원)"),
  RadioModel(2, "헤드 디렉터 (커트비 21,000원)"),
];

// 심플러와 콘스템만 포함
List<String> availablePositions = [
  "심플러",
  "콘스템",
];

class ApplyTopDesignerScreen extends ConsumerStatefulWidget {
  const ApplyTopDesignerScreen({
    super.key,
  });

  @override
  ConsumerState<ApplyTopDesignerScreen> createState() => _ApplyTopDesignerScreenState();
}

class _ApplyTopDesignerScreenState extends ConsumerState<ApplyTopDesignerScreen> {
  String? selectedEnquiry;
  String? selectedVisitor;
  String? selectedPosition; // 가격표 선택

  bool isButtonDisabled = true;
  int isHeadManager = 0;
  bool longTermDesignerTitle = false; // 장기 위촉자 타이틀 신청 체크박스

  // Add state variables for designer list and store name
  String? storeName;
  AsyncValue<List<DesignersResponse?>> designerList = const AsyncValue.loading();

  @override
  void initState() {
    super.initState();
    _updateButtonState();

    // Fetch data after widget build using Future.delayed
    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<void> _fetchData() async {
    final storeName = await ref.read(applyTopDesignerProvider.notifier).getMyStoreName();
    setState(() {
      this.storeName = storeName;
    });

    final designerListResult = await ref.read(applyTopDesignerProvider.notifier).getDesignerList();
    setState(() {
      designerList = AsyncValue.data(designerListResult);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      isButtonDisabled = selectedEnquiry == null ||
          selectedPosition == null ||
          cutChargeRadios.every((element) => element.id != isHeadManager);
    });
  }

  Future<void> onSubmit() async {
    loggerNoStack.d("신청하기 버튼 클릭");

    // 라디오 버튼에서 선택된 값을 처리 (1번 -> "TOP_DIRECTOR", 2번 -> "HEAD_DIRECTOR")
    String cutPriceType = getSelectedCutChargeValue(); // 라디오 버튼 선택에 따라 값 결정
    loggerNoStack.d("선택된 커트 타입: $cutPriceType");

    // 가격표 한글 → 영문 변환 (심플러 -> SIMPLER, 콘스템 -> CONSTEM)
    String priceTableType = getPriceTableTypeValue(selectedPosition);
    loggerNoStack.d("선택된 가격표 타입: $priceTableType");

    // 선택된 방문자 (디자이너의 ID) 값 처리
    final selectedDesigner = designerList.when(
      data: (data) {
        return data.firstWhere((e) => e?.name == selectedEnquiry, orElse: () => null);
      },
      loading: () => null,
      error: (error, stack) => null,
    );

    if (selectedDesigner != null) {
      loggerNoStack.d("선택된 디자이너: ${selectedDesigner.name}");
      loggerNoStack.d("선택된 디자이너 ID: ${selectedDesigner.promotionTargetMemberId}");
    } else {
      loggerNoStack.d("선택된 디자이너가 없습니다.");
    }

    try {
      // API 요청 시 선택된 디자이너 ID, 커트 가격 타입, 가격표 타입, 장기 위촉자 타이틀 여부를 전달
      await ref.read(applyTopDesignerProvider.notifier).requestTopDesignerPromotion(
            context: context,
            promotionTargetMemberId: selectedDesigner!.promotionTargetMemberId,
            cutPriceType: cutPriceType,
            priceTableType: priceTableType,
            longTermDesignerTitle: longTermDesignerTitle,
          );
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
    }
  }

  String getSelectedCutChargeValue() {
    if (isHeadManager == 1) {
      return "TOP_DIRECTOR"; // 1번 선택 시 "TOP_DIRECTOR"
    } else if (isHeadManager == 2) {
      return "HEAD_DIRECTOR"; // 2번 선택 시 "HEAD_DIRECTOR"
    } else {
      return "";
    }
  }

  // 가격표 한글 → 영문 변환
  String getPriceTableTypeValue(String? koreanValue) {
    if (koreanValue == null) return "";
    const priceTableMap = {
      "심플러": "SIMPLER",
      "콘스템": "CONSTEM",
    };
    return priceTableMap[koreanValue] ?? "";
  }

  // 신청 타입별 서브타이틀 반환
  String _getApplicationTypeSubtitle(int id) {
    switch (id) {
      case 1: // 탑 디렉터
        return "3개월 평균 매출 7,000,000원 이상";
      case 2: // 헤드 디렉터
        return "3개월 평균 매출 9,000,000원 이상";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "타이틀 신청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(13.0),
                const InfoComp(contents: "요금 인상은 성인 커트 요금만 해당됩니다."),
                Gap(13.0),
                const InfoComp(contents: "커트 가격 인상 시 매출 하락의 원인이 될 수 있으므로 심도 있게 고려하여 주시기 바랍니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "요금 인상 시에는 반드시 본사 승인을 받아야 가능합니다. (문의사항 : 로이드밤 본사 010-4946-2523)"),
                Gap(13.0),
                const InfoComp(
                  contents: "기준 매출 자세한 내용 확인 후 신청바랍니다.",
                  categoryId: "1824",
                  categoryName: "듀티 테이블",
                ),
                const Gap(13.0),
                IntrinsicHeight(
                  child: OverflowBox(
                    maxWidth: MediaQuery.of(context).size.width,
                    child: Container(height: 12.0, color: backColor2),
                  ),
                ),
                Gap(16.0),
                Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                Gap(5.0),
                storeName != null
                    ? Text(
                  storeName!,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                )
                    : Text(
                  "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                ), // Show a loading spinner while fetching the store name
                Gap(16.0),
                Text(
                  "승급 대상",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                // InputSelect 위젯에 데이터를 바인딩
                InputSelect(
                  type: InputSelectType.contain,
                  selectList: designerList.when(
                    data: (data) {
                      // designers 리스트에서 name을 추출하여 InputSelectModel 리스트로 변환
                      return data.map((e) => InputSelectModel(e!.name)).toList();
                    },
                    loading: () => [],
                    error: (error, stack) => [],
                  ),
                  hintText: "승급 대상을 선택해주세요.",
                  value: selectedEnquiry,
                  onPress: (String value) {
                    setState(() {
                      selectedEnquiry = value;
                      _updateButtonState();

                      // 선택된 이름에 해당하는 디자이너를 찾아 promotionTargetMemberId를 출력
                      final selectedDesigner = designerList.when(
                        data: (data) {
                          // 선택된 이름과 일치하는 디자이너를 찾는다.
                          return data.firstWhere((e) => e?.name == value, orElse: () => null);
                        },
                        loading: () => null,
                        error: (error, stack) => null,
                      );

                      if (selectedDesigner != null) {
                        // 로그로 디자이너의 id를 출력
                        print("Selected Designer ID: ${selectedDesigner.promotionTargetMemberId}");
                      } else {
                        print("No designer selected or error occurred.");
                      }
                    });
                  },
                ),

                const Gap(22.0),
                Text("가격표", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                Gap(5.0),
                InputSelect(
                  type: InputSelectType.contain,
                  selectList: availablePositions.map((e) => InputSelectModel(e)).toList(),
                  hintText: "매장에서 적용 중인 가격 타입을 선택해주세요.",
                  value: selectedPosition,
                  onPress: (String value) {
                    setState(() {
                      selectedPosition = value;
                      _updateButtonState();
                    });
                  },
                ),

                const Gap(20.0),
                // 장기 위촉자 타이틀 신청 체크박스
                GestureDetector(
                  onTap: () {
                    setState(() {
                      longTermDesignerTitle = !longTermDesignerTitle;
                    });
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ValueListenableBuilder<ThemeMode>(
                        valueListenable: CustomThemeMode.themeMode,
                        builder: (context, mode, child) {
                          return Semantics(
                            label: "장기 위촉자 타이틀 신청 체크박스",
                            child: SvgPicture.asset(
                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_l_${longTermDesignerTitle ? "active" : "inactive"}.svg',
                            ),
                          );
                        },
                      ),
                      const Gap(8.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(
                                "장기 위촉자 타이틀 신청",
                                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey100),
                              ),
                            ),
                            const Gap(4.0),
                            Text(
                              "큐레이터 3년 위촉 시 → 탑 큐레이터",
                              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey400),
                            ),
                            const Gap(1.0),
                            Text(
                              "큐레이터 5년 위촉 시 → 마스터 큐레이터",
                              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey400),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Gap(25.0),
                Text(
                  "신청 타입",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                const Gap(12.0),

                // 라디오 버튼 리스트
                ...cutChargeRadios.map(
                  (e) => Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isHeadManager = e.id;
                            selectedVisitor = e.label;
                            _updateButtonState();
                          });
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // 라디오 버튼
                            ValueListenableBuilder<ThemeMode>(
                              valueListenable: CustomThemeMode.themeMode,
                              builder: (context, mode, child) {
                                return Semantics(
                                  label: "라디오 버튼",
                                  child: SvgPicture.asset(
                                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/radio_${e.id == isHeadManager ? "active" : "inactive"}.svg',
                                  ),
                                );
                              },
                            ),
                            const Gap(8.0),
                            // 타이틀과 서브타이틀
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    e.label,
                                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey100),
                                  ),
                                  const Gap(1.0),
                                  Text(
                                    _getApplicationTypeSubtitle(e.id),
                                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey400),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (e.id != cutChargeRadios.last.id) const Gap(12.0),
                    ],
                  ),
                ),
                const Gap(22.0),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
          child: ButtonContainer(
            title: "신청하기",
            onPress: () async {
              isButtonDisabled ? null : onSubmit();
            },
            disabled: isButtonDisabled,
          ),
        ),
      ),
    );
  }
}
