// bar_chart_sample.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/store/model/store_yearly_sales_model.dart';
import 'package:plandar/store/provider/store_yearly_sales_provider.dart'; // Provider 경로 수정

class BarChartSample extends ConsumerWidget {
  final ThemeMode mode;
  final int selectedYear;
  final int selectedMonth;
  final Function(int year, int month) onDateSelected;

  const BarChartSample({
    required this.mode,
    required this.onDateSelected,
    required this.selectedYear,
    required this.selectedMonth,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 선택된 연도를 Provider에 전달하여 데이터 가져오기
    final yearlySalesAsync = ref.watch(yearlySalesProvider(selectedYear));

    return yearlySalesAsync.when(
      data: (StoreYearlySalesModel? salesData) {
        if (salesData == null || salesData.salesInfos.isEmpty) {
          return Center(
            child: Text(
              '판매 데이터가 없습니다',
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, white),
            ),
          );
        }

        // totalSales를 10,000으로 나누어 yValues 생성
        final List<double> yValues = List.generate(12, (index) {
          // 해당 월의 데이터 찾기
          final monthData = salesData.salesInfos.firstWhere(
            (info) => info.month == index + 1,
            orElse: () => StoreYearlySalesInfo(month: index + 1, totalSales: 0),
          );
          return (monthData.totalSales / 10000).toDouble();
        });

        // maxY과 interval을 고정값으로 설정
        final double maxYValue = 9000; // 고정값
        final double intervalValue = 1500; // 고정값

        // 선택된 월의 인덱스 (0 기반)
        final int? touchedGroupIndex =
            (selectedMonth >= 1 && selectedMonth <= 12) ? selectedMonth - 1 : null;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 연도 선택 UI
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 좌측 화살표 버튼
                  IconButton(
                    icon: Semantics(
                      label: "이전 연도",
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_left.svg",
                      ),
                    ),
                    onPressed: selectedYear > 2002
                        ? () {
                            onDateSelected(selectedYear - 1, selectedMonth);
                          }
                        : null, // 비활성화
                  ),
                  // 연도 라벨
                  Text(
                    '$selectedYear년',
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, white),
                  ),
                  // 우측 화살표 버튼
                  IconButton(
                    icon: Semantics(
                      label: "다음 연도",
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg",
                      ),
                    ),
                    onPressed: selectedYear < DateTime.now().year
                        ? () {
                            onDateSelected(selectedYear + 1, selectedMonth);
                          }
                        : null, // 비활성화
                  ),
                ],
              ),
              const SizedBox(height: 16), // 간격 조절
              // 막대 차트
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: maxYValue, // 고정값
                    barTouchData: BarTouchData(
                      enabled: true, // 터치 이벤트 활성화
                      touchCallback: (event, response) {
                        if (response == null || response.spot == null) {
                          return;
                        }

                        // 터치된 월의 인덱스 (0 기반)
                        final touchedMonthIndex = response.spot!.touchedBarGroupIndex;

                        // 중복 터치 방지: 터치된 항목이 이미 선택된 항목과 같으면 로그 호출하지 않음
                        if (touchedGroupIndex == touchedMonthIndex) return;

                        // 터치된 월을 업데이트
                        onDateSelected(selectedYear, touchedMonthIndex + 1);

                        // 터치된 월의 인덱스를 통해 DateTime 객체 생성
                        final touchedDate = DateTime(selectedYear, touchedMonthIndex + 1);

                        // 로그 출력
                        loggerNoStack.i(
                            "Touched: ${touchedDate.year}-${touchedDate.month.toString().padLeft(2, '0')}");
                      },
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false, // 세로선 제거
                      horizontalInterval: intervalValue, // 고정값
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: grey800, // 배경 선 색상 변경
                          strokeWidth: 1,
                        );
                      },
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: false,
                        ),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: false,
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            final style = TextStyle(
                              color: white,
                              fontWeight: FontWeight.bold,
                              fontSize: 9, // 글자 크기 줄이기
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
                          interval: intervalValue, // 고정값
                          reservedSize: 40, // 레이블을 위한 공간 증가
                          getTitlesWidget: (double value, TitleMeta meta) {
                            final style = TextStyle(
                              color: white,
                              fontWeight: FontWeight.bold,
                              fontSize: 8, // y축 라벨의 글자 크기 유지
                            );
                            return Container(
                              margin: const EdgeInsets.only(right: 6.0),
                              alignment: Alignment.centerRight, // 텍스트를 오른쪽으로 정렬
                              child: Text(
                                NumberFormat('#,###').format(value.toInt()),
                                style: style,
                                textAlign: TextAlign.right, // 텍스트 내부 정렬
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(
                        color: grey800, // 경계선 색상 변경
                        width: 1,
                      ),
                    ),
                    barGroups: List.generate(12, (index) {
                      double yValue = (index < yValues.length) ? yValues[index] : 0;
                      bool isTouched = (touchedGroupIndex == index);

                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: yValue,
                            width: 10, // 막대 너비 줄이기
                            color: isTouched ? blue500 : grey600, // 터치된 경우 blue500, 아니면 grey600
                            borderRadius: BorderRadius.circular(4), // 막대의 모서리를 둥글게 설정 (옵션)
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
      },
      loading: () => Container(),
      error: (error, stack) => Center(
        child: Text(
          '에러 발생: ${error.toString()}',
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
