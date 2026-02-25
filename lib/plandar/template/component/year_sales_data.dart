import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';

class YearSalesData extends StatelessWidget {
  final Future<PlandarYearlySales?> yearPickerFuture;

  const YearSalesData({
    Key? key,
    required this.yearPickerFuture,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PlandarYearlySales?>(
      future: yearPickerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data == null) {
          return Center(child: Text("데이터가 없습니다."));
        } else {
          final yearlySalesInfo = snapshot.data!;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 17.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: indigoa800,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "연 매출 합계",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, Colors.white),
                    ),
                    Text(
                      "${NumberFormat('#,###').format(yearlySalesInfo.totalSales)}원",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, Colors.white),
                    ),
                  ],
                ),
                const Gap(9.0),
                Divider(color: Colors.white),
                const Gap(15.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "평균 매출",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, Colors.white),
                    ),
                    Text(
                      "${NumberFormat('#,###').format(yearlySalesInfo.averageSales)}원",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, Colors.white),
                    ),
                  ],
                ),
                const Gap(10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "평균 객단가",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, Colors.white),
                    ),
                    Text(
                      "${NumberFormat('#,###').format(yearlySalesInfo.averageCustomerTransaction)}원",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, Colors.white),
                    ),
                  ],
                ),
                const Gap(10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "평균 객수",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, Colors.white),
                    ),
                    Text(
                      "${NumberFormat('#,###').format(yearlySalesInfo.averageHeadker)}명",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
