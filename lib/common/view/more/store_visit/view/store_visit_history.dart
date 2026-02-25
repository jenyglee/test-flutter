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
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/common/componets/apply_status.dart';
import 'package:plandar/common/view/more/store_visit/provider/store_visit_history_provider.dart';

List<RadioModel> radios = [
  RadioModel(1, "본사 관리자"),
  RadioModel(2, "지사 관리자"),
];

class StoreVisitHistory extends ConsumerStatefulWidget {
  final String id;
  final String status;
  const StoreVisitHistory({
    super.key,
    required this.id,
    required this.status,
  });

  @override
  ConsumerState<StoreVisitHistory> createState() => _StoreVisitHistoryState();
}

class _StoreVisitHistoryState extends ConsumerState<StoreVisitHistory> {
  String? selectedEnquiry;
  String formattedDate = "";
  String? selectedVisitor;
  bool isButtonDisabled = true; // 버튼 비활성화 상태 초기화
  int isHeadManager = 0;

  @override
  void initState() {
    super.initState();
    // Fetch data after widget build using Future.delayed
    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<void> _fetchData() async {
    await ref.read(storeVisitHistoryProvider.notifier).getStoreVisitHistory(
          storeVisitId: widget.id,
        );
  }

  @override
  void dispose() {
    super.dispose();
  }

  // 방문 요청 처리 함수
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
              await ref.read(storeVisitHistoryProvider.notifier).patchStoreVisit(
                    context: context,
                    storeVisitId: widget.id,
                  );
              loggerNoStack.i("방문 요청 취소 성공");
            } catch (e) {
              loggerNoStack.e("방문 요청 취소 실패: $e");
            }
          },
          buttonTextSecond: "아니요",
          onPressSecond: () async {
            loggerNoStack.d("방문 요청 취소 아니요 버튼 클릭");
            loggerNoStack.d("방문 요청 취소 id: ${widget.id}");
            context.pop();
          },
        );
      },
    );
    return; // 함수 종료하여 이후 로직 실행 방지
  }

  @override
  Widget build(BuildContext context) {
    final storeVisitHistoryState = ref.watch(storeVisitHistoryProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "매장 방문 요청",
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
                const Gap(14.0),
                const InfoComp(
                  contents: "방문 요청은 최소 1주일 전에만 가능합니다.",
                ),
                const Gap(8.0),
                const InfoComp(
                  contents: "방문 희망 주, 전 주 목요일 17시까지 신청 가능합니다. (예) 4월 3주 차 예약 시, 4월 2주 차 목요일 17시",
                ),
                const Gap(8.0),
                const InfoComp(
                  contents: "지점 사전 안내는 매주 금요일 안내됩니다. 안내 당일 17시까지 확인되지않을 경우, 예약 취소됩니다.",
                ),
                const Gap(8.0),
                const InfoComp(
                  contents: "방문 일정은 확인 후 변동될 수 있습니다.\n(* 담당자 연락 후 조율)",
                ),
                const Gap(13.0),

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
                Text(
                  "희망 방문자",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                const Gap(3.0),
                // 희망 방문자를 라디오버튼 두 개로 선택
                Row(
                  children: radios
                      .map((e) => RadioCustom(
                            disabled: true,
                            id: isHeadManager =
                                storeVisitHistoryState.storeVisitHistoryHistory?.headManagerYn ==
                                        true
                                    ? 1
                                    : 2,
                            label: e.label,
                            onSelect: (int id) {
                              loggerNoStack.d("선택된 방문자: ${e.label}");
                              loggerNoStack.d("선택된 방문자 id: ${e.id}");
                            },
                            selected: e.id == isHeadManager,
                          ))
                      .toList(),
                ),

                // 희망 일정 입력
                const Gap(17.0),
                Text(
                  "희망 일정",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Text(
                  storeVisitHistoryState.storeVisitHistoryHistory?.preferredSchedule ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                ),
                const Gap(5.0),

                const Gap(25.0),

                // 문의 유형 선택
                Text(
                  "문의 유형",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Text(
                  StaticData.enquiryTypeReverseMap[
                          storeVisitHistoryState.storeVisitHistoryHistory?.inquiryType ?? ""] ??
                      "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                ),
                const Gap(25.0),

                // 연락처 입력
                Text(
                  "연락처",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                const Gap(5.0),
                Text(
                  storeVisitHistoryState.storeVisitHistoryHistory?.phoneNumber ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                ),
                const Gap(25.0),
                ApplyStatusWidget(
                  label: "신청 상태",
                  status: widget.status,
                  statusColor: StaticData.statusMap[widget.status] ?? Colors.grey,
                  content: storeVisitHistoryState.storeVisitHistoryHistory?.refuseContents ?? "",
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: widget.status == "방문 대기" // Condition to show the bottomNavigationBar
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
          : null, //
    );
  }
}
