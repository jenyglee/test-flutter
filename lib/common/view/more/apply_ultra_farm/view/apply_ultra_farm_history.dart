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
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_history_provider.dart';
import 'package:plandar/common/view/more/common/componets/apply_status.dart';

class ApplyUltraFarmHistoryScreen extends ConsumerStatefulWidget {
  final String id;
  final String status;

  const ApplyUltraFarmHistoryScreen({
    required this.id,
    required this.status,
    super.key,
  });

  @override
  ConsumerState<ApplyUltraFarmHistoryScreen> createState() => _ApplyUltraFarmScreenState();
}

class _ApplyUltraFarmScreenState extends ConsumerState<ApplyUltraFarmHistoryScreen> {
  // 데이터 받기
  List<InputSelectModel> bankItems =
      StaticData.bankList.map((type) => InputSelectModel(type)).toList();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([_fetchData()]);
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<void> _fetchData() async {
    await ref.read(applyUltraFarmHistoryProvider.notifier).getUltraFarmAdjustment(
          ultraFarmAdjustmentId: widget.id,
        );
  }

  Future<void> onSubmit() async {
    try {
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
                await ref.read(applyUltraFarmHistoryProvider.notifier).patchUltraFarmAdjustment(
                      ultraFarmAdjustmentId: widget.id,
                      context: context,
                    );
                loggerNoStack.i("울트라팜 정산 신청 취소 성공");

                // applyTopDesignerHistoryState.applyTopDesignerHistory = null;
              } catch (e) {
                loggerNoStack.e("울트라팜 정산 신청 취소 실패: $e");
              }
            },
            buttonTextSecond: "아니요",
            onPressSecond: () async {
              loggerNoStack.d("울트라팜 정산 신청 취소 아니요 버튼 클릭");
              loggerNoStack.d("울트라팜 정산 신청 취소 id: ${widget.id}");
              context.pop();
            },
          );
        },
      );
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final ultraFarmHistory = ref.watch(applyUltraFarmHistoryProvider).applyUltraFarmHistoryDetail;
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "울트라팜 정산 신청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // 추가: 탭 시 포커스를 해제하여 키보드 숨기기
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(14.0),
                const InfoComp(contents: "신청서에 잘못된 정보를 입력할 경우, 정산 금액에 오류가 발생하거나 정산이 처리되지 않습니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "정산 계좌는 플랜더에 등록된 본인 정보와 동일해야 하며, 타인의 정보(명의)로는 정산 신청이 불가합니다."),
                Gap(13.0),
                const InfoComp(contents: "잘못된 정보 입력으로 인해 발생하는 모든 불이익은 당사에서는 책임을 지지 않습니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "정산은 익월 15일 진행되며, 소득세(3.3%) 제외 후 입금됩니다. (15일이 공휴일인 경우 익일 정산)"),
                Gap(13.0),
                const InfoComp(contents: "이전에 승인되었던 신청 정보 변경 시, 재신청이 필요하며 이전 정보에서 수정은 불가합니다."),
                Gap(13.0),
                const InfoComp(contents: "정보 미기재 또는 잘못된 정보를 입력하실 경우 승인이 거절될 수 있습니다."),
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
                Gap(5.0),
                Text(
                  ultraFarmHistory?.storeName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(16.0),
                Text("신청 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  ultraFarmHistory?.name ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  ultraFarmHistory?.phoneNumber ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("울트라팜 ID", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Text(
                  "울트라팜 아이디",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("주민등록번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Text(
                  "${ultraFarmHistory?.residentRegistrationFirstNumber}-${ultraFarmHistory?.residentRegistrationSecondNumber}" ??
                      "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("계좌 번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Text(
                  ultraFarmHistory?.accountNumber ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                ApplyStatusWidget(
                  label: "신청 상태",
                  status: widget.status,
                  statusColor: StaticData.statusMap[widget.status] ?? Colors.grey,
                  content: ultraFarmHistory?.refuseContents ?? '',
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
  }
}
