// bar_chart_sample.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/store/model/store_yearly_sales_model.dart';
import 'package:plandar/store/provider/store_yearly_sales_provider.dart'; // Provider 경로 수정

class BarChartYearly extends StatelessWidget {
  final ThemeMode mode;
  final PlandarYearlySales yearlySales; // 상위에서 직접 넘겨받음

  const BarChartYearly({
    required this.mode,
    required this.yearlySales,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (yearlySales.salesInfos.isEmpty) {
      return Center(
        child: Text(
          '판매 데이터가 없습니다',
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, white),
        ),
      );
    }

    final List<double> yValues = List.generate(12, (index) {
      final monthData = yearlySales.salesInfos.firstWhere(
        (info) => info.month == index + 1,
        orElse: () =>
            SalesInfo(month: index + 1, totalSales: 0, headker: 0, customerTransaction: 0),
      );
      return (monthData.totalSales / 10000).toDouble();
    });

    const double maxYValue = 1800;
    const double intervalValue = 300;

    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxYValue,
                barTouchData: BarTouchData(
                  enabled: false,
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: intervalValue,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: grey800,
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        final style = TextStyle(
                          color: white,
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                        );
                        switch (value.toInt()) {
                          case 0:
                            return Text('1월', style: style);
                          case 1:
                            return Text('2월', style: style);
                          case 2:
                            return Text('3월', style: style);
                          case 3:
                            return Text('4월', style: style);
                          case 4:
                            return Text('5월', style: style);
                          case 5:
                            return Text('6월', style: style);
                          case 6:
                            return Text('7월', style: style);
                          case 7:
                            return Text('8월', style: style);
                          case 8:
                            return Text('9월', style: style);
                          case 9:
                            return Text('10월', style: style);
                          case 10:
                            return Text('11월', style: style);
                          case 11:
                            return Text('12월', style: style);
                          default:
                            return Text('', style: style);
                        }
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: intervalValue,
                      reservedSize: 40,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        final style = TextStyle(
                          color: white,
                          fontWeight: FontWeight.bold,
                          fontSize: 8,
                        );
                        return Container(
                          margin: const EdgeInsets.only(right: 6.0),
                          alignment: Alignment.centerRight,
                          child: Text(
                            NumberFormat('#,###').format(value.toInt()),
                            style: style,
                            textAlign: TextAlign.right,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: grey800,
                    width: 1,
                  ),
                ),
                barGroups: List.generate(12, (index) {
                  double yValue = (index < yValues.length) ? yValues[index] : 0;
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: yValue,
                        width: 12,
                        borderRadius: BorderRadius.circular(4),
                        color: blue500,
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
