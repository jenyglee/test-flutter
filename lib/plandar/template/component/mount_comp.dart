import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/info/card_mount.dart';
import 'package:plandar/plandar/model/plandar_monthly_sales.dart';

class MountComp extends StatelessWidget {
  final PlandarMonthlySales salesInfo;

  const MountComp({
    super.key,
    required this.salesInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CardMount(
          title: "| 매출 합계",
          mount: NumberFormat('#,###').format(salesInfo.salesTotalAmount),
        ),
        CardMount(
          title: "| 평균 객단가",
          mount: NumberFormat('#,###').format(salesInfo.averagePurchaseValue),
        ),
      ],
    );
  }
}
