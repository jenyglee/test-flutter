import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/provider/apply_top_designer_history_provider.dart';
import 'package:plandar/common/view/more/common/componets/apply_status.dart';

List<RadioModel> cutChargeRadios = [
  RadioModel(1, "디테일 리프트 (기본 성인 커트비 13,000원)"),
  RadioModel(2, "심플러 (기본 성인 커트비 15,000원)"),
];

class ApplyTopDesignerHistory extends ConsumerStatefulWidget {
  final String id;
  final String status;

  const ApplyTopDesignerHistory({
    super.key,
    required this.id,
    required this.status,
  });

  @override
  ConsumerState<ApplyTopDesignerHistory> createState() => _ApplyTopDesignerHistoryState();
}

class _ApplyTopDesignerHistoryState extends ConsumerState<ApplyTopDesignerHistory> {
  String? selectedEnquiry;
  String? selectedVisitor;

  bool isButtonDisabled = true;
  int isHeadManager = 0;

  // Initialization flag
  bool isInitialized = false;

  // Add state variables for designer list and store name
  String? storeName;
  AsyncValue<List<DesignersResponse?>> designerList = const AsyncValue.loading();

  @override
  void initState() {
    super.initState();
    _updateButtonState();
    loggerNoStack.w("ApplyTopDesignerScreen init state & id, from serviceHistory");
    loggerNoStack.i("id:: ${widget.id}");
    loggerNoStack.i("status:: ${widget.status}");

    // Fetch data after widget build using Future.delayed
    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<void> _fetchData() async {
    await ref.read(applyTopDesignerHistoryProvider.notifier).getPositionPromotion(
          topDesignerPromotionId: widget.id,
        );
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      isButtonDisabled = selectedEnquiry == null ||
          cutChargeRadios.every((element) => element.id != isHeadManager);
    });
  }

  Future<void> onSubmit() async {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return PopupBasic(
          title: "신청을 취소하시겠습니까?",
          content: "해당 내역은 사용자 취소로 처리되며,\n취소된 내용은 복구불가능합니다.",
          buttonTextFirst: "예",
          onPressFirst: () async {
            try {
              await ref.read(applyTopDesignerHistoryProvider.notifier).patchPositionPromotion(
                    topDesignerPromotionId: widget.id,
                    context: context,
                  );

              // applyTopDesignerHistoryState.applyTopDesignerHistory = null;
            } catch (e) {
              loggerNoStack.e("탑 트렌드 세터 신청 취소 실패: $e");
            }
          },
          buttonTextSecond: "아니요",
          onPressSecond: () async {
            loggerNoStack.d("탑 트렌드 세터 신청 취소 아니요 버튼 클릭");
            loggerNoStack.d("탑 트렌드 세터 신청 취소 id: ${widget.id}");
            context.pop();
          },
        );
      },
    );
  }

  String getSelectedCutChargeValue() {
    if (isHeadManager == 1) {
      return "DETAIL_LIFT"; // 1번 선택 시 "DETAIL_LIFT"
    } else if (isHeadManager == 2) {
      return "SIMPLER"; // 2번 선택 시 "SIMPLER"
    } else {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final applyTopDesignerHistoryState = ref.watch(applyTopDesignerHistoryProvider);

    // Initialize isHeadManager based on cutPriceType once data is loaded
    if (!isInitialized && applyTopDesignerHistoryState.applyTopDesignerHistory != null) {
      final cutPriceType = applyTopDesignerHistoryState.applyTopDesignerHistory!.cutPriceType;
      if (cutPriceType == "DETAIL_LIFT") {
        isHeadManager = 1;
      } else if (cutPriceType == "SIMPLER") {
        isHeadManager = 2;
      }
      isInitialized = true;
      _updateButtonState();
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "로이드밤 타이틀 신청",
            onBack: () async {
              context.pop();
            },
          ),
          body: SafeArea(
            child: GestureDetector(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(13.0),
                    const InfoComp(contents: "요금 인상은 성인 커트 요금만 해당됩니다."),
                    Gap(13.0),
                    const InfoComp(contents: "디테일 리프트 적용 매장은 심플러 가격 적용이 불가합니다."),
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
                    Gap(13.0),
                    IntrinsicHeight(
                      child: OverflowBox(
                        maxWidth: MediaQuery.of(context).size.width,
                        child: Container(height: 12.0, color: backColor2),
                      ),
                    ),
                    Gap(16.0),
                    Text(
                      "신청 대상",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                    ),
                    Text(
                      applyTopDesignerHistoryState.applyTopDesignerHistory?.name ?? "",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                    ),
                    Gap(16.0),
                    Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                    Gap(5.0),
                    Text(
                      applyTopDesignerHistoryState.applyTopDesignerHistory?.storeName ?? "",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                    ),
                    Gap(16.0),
                    Text(
                      "현재 적용된 가격 타입",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                    ),
                    Gap(3.0),
                    Column(
                      children: cutChargeRadios
                          .map((e) => RadioCustom(
                                disabled: true,
                                id: e.id,
                                label: e.label,
                                onSelect: (int id) {
                                  loggerNoStack.d("선택된 방문자: ${e.label}");
                                  loggerNoStack.d("선택된 방문자 id: ${e.id}");
                                  setState(() {
                                    isHeadManager = e.id;
                                    selectedVisitor = e.label;
                                    _updateButtonState();
                                  });
                                },
                                selected: e.id == isHeadManager,
                              ))
                          .toList(),
                    ),
                    const Gap(16.0),
                    Text(
                      "장기 위촉자 타이틀 신청",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                    ),
                    Gap(5.0),
                    Text(
                      applyTopDesignerHistoryState.applyTopDesignerHistory?.longTermDesignerTitle == true
                          ? "해당 있음"
                          : "해당 없음",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                    ),
                    const Gap(22.0),
                    ApplyStatusWidget(
                      label: "신청 상태",
                      status: widget.status,
                      statusColor: StaticData.statusMap[widget.status] ?? Colors.grey,
                      content:
                          applyTopDesignerHistoryState.applyTopDesignerHistory?.refuseContents ??
                              '',
                    ),
                    const Gap(7.0),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: widget.status == "승인 대기" // Condition to show the bottomNavigationBar
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
                    child: ButtonContainer(
                      title: "신청 취소",
                      onPress: () async {
                        onSubmit();
                      },
                      bgColor: grey400, // Adjust based on button state
                    ),
                  ),
                )
              : null, // Hide the bottomNavigationBar if the condition is not met
        );
      },
    );
  }
}
