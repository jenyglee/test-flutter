import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_resort/provider/apply_resort_history_provider.dart';

List<RadioModel> radios = [
  RadioModel(1, "한화 리조트"),
  RadioModel(2, "대명 리조트"),
];

class ApplyResortHistory extends ConsumerStatefulWidget {
  final String id;
  final String status;
  const ApplyResortHistory({
    super.key,
    required this.id,
    required this.status,
  });

  @override
  ConsumerState<ApplyResortHistory> createState() => _ApplyResortHistoryState();
}

class _ApplyResortHistoryState extends ConsumerState<ApplyResortHistory> {
  int isHeadManager = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchResortApplyHistoryData();
    });
  }

  Future<void> _fetchResortApplyHistoryData() async {
    await ref
        .read(applyResortHistoryProvider.notifier)
        .getResortBenefit(resortBenefitId: widget.id);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> onSubmit() async {
    loggerNoStack.w("버튼 클릭됨");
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
              await ref.read(applyResortHistoryProvider.notifier).patchResortBenefit(
                    resortBenefitId: widget.id,
                    context: context,
                  );
              loggerNoStack.i("리조트 이용 혜택 신청 취소 성공");

              // applyTopDesignerHistoryState.applyTopDesignerHistory = null;
            } catch (e) {
              loggerNoStack.e("리조트 이용 혜택 신청 취소 실패: $e");
            }
          },
          buttonTextSecond: "아니요",
          onPressSecond: () async {
            loggerNoStack.d("리조트 이용 혜택 정산 취소 아니요 버튼 클릭");
            loggerNoStack.d("리조트 이용 혜택 신청 취소 id: ${widget.id}");
            context.pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final applyResortHistorystate = ref.watch(applyResortHistoryProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "리조트 이용 혜택 신청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // 키보드 닫기
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(4.0),
                const InfoComp(
                  contents: "적용 대상 : 근속개월수 24개월 이상의 디자이너, 인턴, 매니저, 점주(가맹 계약자)",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "적용 브랜드 : 엘바이 휴이엠, 디아르떼 휴이엠, 로이드밤 근속 개월 수 합산",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "타브랜드에서 전환 시, 근속 일자는 포함되지 않습니다.",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "브랜드내 이직 시, 이직한 매장에서 최소 12개월 근속해야 신청이 가능합니다.",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "근속일자 신청 및 근속자료가 없는 경우, 퇴사자 및 1개월 이내 퇴사 예정자는 지급 대상에서 제외됩니다.",
                ),
                const Gap(9.0),
                if (applyResortHistorystate.applyResortHistory?.storeName != null) ...[
                  const Gap(9.0),
                  InfoComp(
                    contents: "자세한 내용은 테이블 확인 후 신청바랍니다.",
                    categoryId:
                        applyResortHistorystate.applyResortHistory!.storeName.contains('로이드밤')
                            ? "238"
                            : "216",
                    categoryName: "듀티 테이블",
                  ),
                ],
                const Gap(12.0),
                IntrinsicHeight(
                  child: OverflowBox(
                    maxWidth: MediaQuery.of(context).size.width,
                    child: Container(
                      height: 12.0,
                      color: backColor2,
                    ),
                  ),
                ),
                const Gap(17.0),
                Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  applyResortHistorystate.applyResortHistory?.storeName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("신청 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  applyResortHistorystate.applyResortHistory?.name ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  applyResortHistorystate.applyResortHistory?.memberPhoneNumber ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text(
                  "입사일",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Text(
                  applyResortHistorystate.applyResortHistory?.joinDate ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(25.0),
                Text(
                  "리조트 선택",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                const Gap(3.0),
                // 희망 방문자를 라디오버튼 두 개로 선택
                Row(
                  children: radios
                      .map(
                        (e) => RadioCustom(
                          disabled: true,
                          id: isHeadManager =
                              applyResortHistorystate.applyResortHistory?.resort == "HANWHA"
                                  ? 1
                                  : 2,
                          label: e.label,
                          onSelect: (int id) {
                            loggerNoStack.d("선택된 방문자: ${e.label}");
                            loggerNoStack.d("선택된 방문자 id: ${e.id}");
                          },
                          selected: e.id == isHeadManager,
                        ),
                      )
                      .toList(),
                ),

                const Gap(16.0),
                Text(
                  "숙소 및 객실 선택",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Text(
                  "${applyResortHistorystate.applyResortHistory?.accommodation} ${applyResortHistorystate.applyResortHistory?.roomType}" ??
                      "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text(
                  "이용자 정보",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Text(
                  applyResortHistorystate.applyResortHistory?.userName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text(
                  "인원",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                Text(
                  "${applyResortHistorystate.applyResortHistory?.numberOfPeople.toString()}명" ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                // 인원 선택 UI 추가 (수정된 부분)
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
  }
}
