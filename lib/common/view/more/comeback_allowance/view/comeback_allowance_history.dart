import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
import 'package:plandar/common/view/more/common/componets/apply_status.dart';
import 'package:plandar/common/view/more/comeback_allowance/provider/comeback_allowance_history_provider.dart';

class ComebackAllowanceHistory extends ConsumerStatefulWidget {
  final String id;
  final String status;

  const ComebackAllowanceHistory({
    super.key,
    required this.id,
    required this.status,
  });

  @override
  ConsumerState<ComebackAllowanceHistory> createState() => _ComebackAllowanceHistoryState();
}

class _ComebackAllowanceHistoryState extends ConsumerState<ComebackAllowanceHistory> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  Future<void> _fetchData() async {
    await ref.read(comebackAllowanceHistoryProvider.notifier).getComebackAllowanceHistory(
          comebackAllowanceId: widget.id,
        );
  }

  Future<void> onCancelSubmit() async {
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
              await ref.read(comebackAllowanceHistoryProvider.notifier).cancelComebackAllowance(
                    context: context,
                    comebackAllowanceId: widget.id,
                  );
              loggerNoStack.i("컴백 수당 신청 취소 성공");
            } catch (e) {
              loggerNoStack.e("컴백 수당 신청 취소 실패: $e");
            }
          },
          buttonTextSecond: "아니요",
          onPressSecond: () async {
            loggerNoStack.d("컴백 수당 신청 취소 아니요 버튼 클릭");
            context.pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final historyState = ref.watch(comebackAllowanceHistoryProvider);

    if (historyState.isLoading) {
      return Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "컴백수당 신청",
          onBack: () async {
            context.pop();
          },
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final history = historyState.comebackAllowanceHistory;

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "컴백수당 신청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(14.0),
              const InfoComp(contents: "수당 신청 확인 후 익월 20일에 지급됩니다. (3.3% 공제)"),
              const Gap(8.0),
              const InfoComp(contents: "컴백 페이 수당자는 이전 근속 기간을 본사 매뉴얼에 준하여, 인정됩니다."),
              const Gap(8.0),
              const InfoComp(contents: "수당 지급을 위해 수집한 정보는 지급 처리 목적에 한하여 사용되며, 그 외의 용도로는 사용되지 않습니다."),
              const Gap(13.0),
              IntrinsicHeight(
                child: OverflowBox(
                  maxWidth: MediaQuery.of(context).size.width,
                  child: Container(height: 12.0, color: backColor2),
                ),
              ),
              const Gap(17.0),
              Text("신청 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
              const Gap(5.0),
              Text(
                history?.applicantName ?? "",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
              ),
              const Gap(25.0),
              Text("연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
              const Gap(5.0),
              Text(
                history?.phoneNumber ?? "",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
              ),
              const Gap(25.0),
              Text("계좌번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
              const Gap(5.0),
              Text(
                history != null
                    ? "${history.bankName} ${history.accountHolder} ${history.accountNumber}"
                    : "",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
              ),
              const Gap(25.0),
              Text("서류 첨부", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
              const Gap(12.0),

              // 신분증 사본
              _buildDocumentRow(
                label: "신분증 사본",
                imageUrl: history?.idCardImageUrl,
              ),
              const Gap(12.0),

              // 통장 사본
              _buildDocumentRow(
                label: "통장 사본",
                imageUrl: history?.bankbookImageUrl,
              ),
              const Gap(12.0),

              // 문자 수신 확면
              _buildDocumentRow(
                label: "문자 수신 화면",
                imageUrl: history?.messageImageUrl,
              ),
              const Gap(25.0),
              ApplyStatusWidget(
                label: "신청 상태",
                status: widget.status,
                statusColor: StaticData.statusMap[widget.status] ?? Colors.grey,
                content: history?.rejectionReason ?? "",
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: widget.status == "승인 대기"
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
                child: ButtonContainer(
                  title: "신청 취소",
                  onPress: () async {
                    onCancelSubmit();
                  },
                  bgColor: grey400,
                  disabled: false,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildDocumentRow({
    required String label,
    required String? imageUrl,
  }) {
    final bool isActive = imageUrl != null && imageUrl.isNotEmpty;

    return Row(
      children: [
        SvgPicture.asset(
          'assets/icons/dark/check_${isActive ? "active" : "inactive"}.svg',
          semanticsLabel: "체크",
        ),
        const Gap(8.0),
        Expanded(
          child: Text(
            label,
            style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body4,
              isActive ? white : grey600,
            ),
          ),
        ),
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: grey800,
            border: Border.all(color: grey400, width: 0.5),
            borderRadius: BorderRadius.circular(6.0),
            image: isActive
                ? DecorationImage(
                    image: NetworkImage(imageUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: !isActive
              ? Icon(Icons.image, color: grey400, size: 24)
              : null,
        ),
      ],
    );
  }
}
