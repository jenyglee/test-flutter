import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_position_change/provider/apply_position_change_history_provider.dart';
import 'package:plandar/common/view/more/common/componets/apply_status.dart';

class ApplyPositionChangeHistory2 extends ConsumerStatefulWidget {
  final String id;
  final String status;

  const ApplyPositionChangeHistory2({
    super.key,
    required this.id,
    required this.status,
  });

  @override
  ConsumerState<ApplyPositionChangeHistory2> createState() => _ApplyPositionChangeHistory2State();
}

class _ApplyPositionChangeHistory2State extends ConsumerState<ApplyPositionChangeHistory2> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  Future<void> _fetchData() async {
    await ref.read(applyPositionChangeHistoryProvider.notifier).getPositionPromotion(
          positionPromotionId: widget.id,
        );
  }

  @override
  void dispose() {
    super.dispose();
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
              await ref.read(applyPositionChangeHistoryProvider.notifier).patchPositionPromotion(
                    positionPromotionId: widget.id,
                    context: context,
                  );
              loggerNoStack.i("직책 승급 신청 취소 성공");
            } catch (e) {
              loggerNoStack.e("직책 승급 신청 취소 실패: $e");
            }
          },
          buttonTextSecond: "아니요",
          onPressSecond: () async {
            loggerNoStack.d("직책 승급 신청 취소 아니요 버튼 클릭");
            loggerNoStack.d("직책 승급 신청 취소 id: ${widget.id}");
            context.pop();
          },
        );
      },
    );
  }

  // priceTableType을 한글로 변환하는 헬퍼 메서드
  String _getPriceTableTypeLabel(String? priceTableType) {
    if (priceTableType == null) return "";
    const reverseMap = {
      "DETAIL_LIFT": "디테일리프트",
      "SIMPLER": "심플러",
      "CONSTEM": "콘스템",
    };
    return reverseMap[priceTableType] ?? priceTableType;
  }

  // priceType을 한글로 변환하는 헬퍼 메서드
  String _getPriceTypeLabel(String? priceType) {
    if (priceType == null) return "";
    const reverseMap = {
      "TOP_CURATOR": "탑 큐레이터",
      "MASTER_CURATOR": "마스터 큐레이터",
      "TOP_MASTER_CURATOR": "탑 마스터 큐레이터",
    };
    return reverseMap[priceType] ?? priceType;
  }

  // priceType별 매출 기준 반환
  String _getPriceTypeSubtitle(String? priceType) {
    if (priceType == null) return "";
    const subtitles = {
      "TOP_CURATOR": "매출 7,000,000원 이상 / 월 3회 달성",
      "MASTER_CURATOR": "매출 9,000,000원 이상 / 월 3회 달성",
      "TOP_MASTER_CURATOR": "매출 12,000,000원 이상 / 월 3회 달성",
    };
    return subtitles[priceType] ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final applyPositionChangeHistoryState = ref.watch(applyPositionChangeHistoryProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "휴이엠 타이틀 신청",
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
                Gap(14.0),
                const InfoComp(contents: "요금 인상은 성인 커트 요금만 해당됩니다."),
                Gap(13.0),
                const InfoComp(contents: "커트 가격 인상 시 매출 하락의 원인이 될 수 있으므로 심도 있게 고려하여 주시기 바랍니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "요금 인상 시에는 반드시 본사 승인을 받아야 가능합니다. (문의사항 : 휴이엠 본사 010-5329-2524)"),
                Gap(13.0),
                const InfoComp(
                  contents: "기준 매출 자세한 내용 확인 후 신청바랍니다.",
                  categoryId: "1823",
                  categoryName: "듀티 테이블",
                ),
                Gap(13.0),
                IntrinsicHeight(
                  child: OverflowBox(
                    maxWidth: MediaQuery.of(context).size.width,
                    child: Container(
                      height: 12.0,
                      color: backColor2,
                    ),
                  ),
                ),
                Gap(17.0),
                Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Text(
                  applyPositionChangeHistoryState.applyPositionChangeHistory?.storeName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(17.0),
                Text("승급 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Text(
                  applyPositionChangeHistoryState.applyPositionChangeHistory?.name ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(17.0),
                Text("프로필 사진 첨부", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                // 프로필 이미지 표시
                if (applyPositionChangeHistoryState.applyPositionChangeHistory?.profileImageUrl != null)
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      image: DecorationImage(
                        image: NetworkImage(
                          applyPositionChangeHistoryState.applyPositionChangeHistory!.profileImageUrl!,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                Gap(22.0),
                Text("가격표", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  _getPriceTableTypeLabel(
                    applyPositionChangeHistoryState.applyPositionChangeHistory?.priceTableType
                  ),
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(17.0),
                Text("장기 위촉자 타이틀 신청", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  applyPositionChangeHistoryState.applyPositionChangeHistory?.longTermDesignerTitle == true
                      ? "해당 있음"
                      : "해당 없음",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(22.0),
                Text("신청 타입", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getPriceTypeLabel(
                        applyPositionChangeHistoryState.applyPositionChangeHistory?.priceType
                      ),
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                    ),
                    Gap(2.0),
                    Text(
                      _getPriceTypeSubtitle(
                        applyPositionChangeHistoryState.applyPositionChangeHistory?.priceType
                      ),
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey400),
                    ),
                  ],
                ),
                const Gap(22.0),

                ApplyStatusWidget(
                  label: "신청 상태",
                  status: widget.status,
                  statusColor: StaticData.statusMap[widget.status] ?? Colors.grey,
                  content:
                      applyPositionChangeHistoryState.applyPositionChangeHistory?.refuseContents ??
                          '',
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: widget.status == "승인 대기"
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
                child: ButtonContainer(
                  title: "신청 취소",
                  onPress: () async {
                    onSubmit();
                  },
                  bgColor: grey400,
                ),
              ),
            )
          : null,
    );
  }
}
