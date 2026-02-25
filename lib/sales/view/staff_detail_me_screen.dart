import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/plandar/template/plandar_template.dart';
import 'package:plandar/plandar/template/plandar_template_v2.dart';
import 'package:plandar/sales/provider/target_saved_provider.dart';
import 'package:plandar/common/layout/header.dart';

class StaffDetailMeScreen extends ConsumerStatefulWidget {
  final String staffId;
  final String role;
  final String userName;
  final String hasRequestResign;
  final String index;
  final String? memberStoreId;

  const StaffDetailMeScreen({
    super.key,
    required this.staffId,
    required this.role,
    required this.userName,
    required this.hasRequestResign,
    required this.index,
    this.memberStoreId,
  });

  @override
  ConsumerState<StaffDetailMeScreen> createState() => _StaffDetailMeScreen();
}

class _StaffDetailMeScreen extends ConsumerState<StaffDetailMeScreen> {
  final GlobalKey<PlandarTemplateV2State> plandarTemplateKey = GlobalKey<PlandarTemplateV2State>();

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(focusedDayProvider.notifier).state = now;
    });
  }

  @override
  Widget build(BuildContext context) {
    final targetSaved = ref.watch(targetSavedProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_target,
        onBack: () => context.pop(),
        isTarget: targetSaved,
        onTap: () async {
          loggerNoStack.i("타겟 클릭");

          /// 요기! 이미 선언된 전역 Provider에서 연도/월 값 읽음
          final year = ref.read(currentYearProvider);
          final month = ref.read(currentMonthProvider);

          loggerNoStack.i('타겟 클릭시 전달되는 year: $year, month: $month'); // <- 로그로 값 확인 가능

          final result = await context.pushNamed(
            plandarTargetRouteNameV2,
            queryParameters: {
              "year": year.toString(),
              "month": month.toString().padLeft(2, '0'),
            },
          );
          loggerNoStack.i("result 다시 페이지로 돌아왔다 : $result");

          final dateString = DateFormat('yyyy-MM').format(DateTime(year, month));
          loggerNoStack.i("pop date now");
          loggerNoStack.i(dateString);

          loggerNoStack.w("타겟 저장 후 다시 돌아옴");

          if (result == true) {
            plandarTemplateKey.currentState?.reloadData();
            setState(() {}); // 리빌드 필요시 유지, 필요없으면 생략 가능
          } else {
            return;
          }

          // setState/futureData 등은 필요 없으면 생략!
        },
      ),
      body: PlandarTemplateV2(
        key: plandarTemplateKey,
        staffId: widget.staffId,
        index: widget.index,
        role: widget.role,
        memberStatus: "ME",
      ),
    );
  }
}
