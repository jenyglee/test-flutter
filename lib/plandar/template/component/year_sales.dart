import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/store/view/bar_chart_sample/bar_chart.dart';
import 'package:plandar/store/view/bar_chart_sample/bar_hart_yearly.dart';

class YearSales extends StatefulWidget {
  final void Function() onPrev;
  final void Function() onNext;
  final Future<PlandarYearlySales?> yearPickerFuture;
  final int selectedYear;
  final bool isShowYearlySales;

  const YearSales({
    Key? key,
    required this.yearPickerFuture,
    required this.onPrev,
    required this.onNext,
    required this.selectedYear,
    required this.isShowYearlySales,
  }) : super(key: key);

  @override
  State<YearSales> createState() => YearSalesState();
}

class YearSalesState extends State<YearSales> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          decoration: ShapeDecoration(
            color: backColor2, // Replace with your color
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          padding: EdgeInsets.only(
            left: 14.0,
            right: 14.0,
            top: 16.0,
            bottom: 10.0,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: widget.onPrev,
                    child: Semantics(
                      label: "화살표",
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_left.svg",
                      ),
                    ),
                  ),
                  Gap(10.0),
                  Text(
                    "${widget.selectedYear}년",
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.head2,
                      white,
                    ), // Replace with your text style
                  ),
                  Gap(10.0),
                  GestureDetector(
                    onTap: widget.onNext,
                    child: Semantics(
                      label: "화살표",
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg",
                      ),
                    ),
                  ),
                ],
              ),

              // 차트 추가 예시
              if (widget.isShowYearlySales == true)
                FutureBuilder<PlandarYearlySales?>(
                  future: widget.yearPickerFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: Container());
                    }
                    if (!snapshot.hasData || snapshot.data == null) {
                      return Center(child: Text("연간 데이터가 없습니다."));
                    }
                    return SizedBox(
                      height: 300, // 또는 300, 320 등 원하는 사이즈
                      child: BarChartYearly(
                        mode: mode,
                        yearlySales: snapshot.data!,
                      ),
                    );
                  },
                ),
              Gap(15.0),
              SingleChildScrollView(
                child: Container(
                  height: 540.0,
                  child: FutureBuilder<PlandarYearlySales?>(
                    future: widget.yearPickerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: Container());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else {
                        PlandarYearlySales? yearlySalesInfo = snapshot.data;
                        if (yearlySalesInfo != null) {
                          return PageView.builder(
                            itemCount: 1,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10.0),
                                child: Column(
                                  children: [
                                    // Column Titles
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            "월",
                                            style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4,
                                              grey100,
                                            ),
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child: Text(
                                            "매출합계",
                                            style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4,
                                              grey100,
                                            ),
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "객수",
                                            style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4,
                                              grey100,
                                            ),
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            "객단가",
                                            style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4,
                                              grey100,
                                            ),
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Divider(
                                      color: grey700,
                                      thickness: 2.0,
                                    ),
                                    Gap(3.0),
                                    // Monthly Data
                                    Column(
                                      children:
                                          yearlySalesInfo.salesInfos.asMap().entries.map((entry) {
                                        return Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 3.0),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    flex: 2,
                                                    child: Center(
                                                      child: Text(
                                                        "${entry.value.month}월",
                                                        style: PlandarTextStyles.getTextStyle(
                                                          PlandarTextStyle.body9,
                                                          grey300,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                        "${NumberFormat('#,###').format(entry.value.totalSales)}원",
                                                        style: PlandarTextStyles.getTextStyle(
                                                          PlandarTextStyle.body9,
                                                          grey300,
                                                        ),
                                                        textAlign: TextAlign.end),
                                                  ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: Text(
                                                        "${NumberFormat('#,###').format(entry.value.headker)}명",
                                                        style: PlandarTextStyles.getTextStyle(
                                                          PlandarTextStyle.body9,
                                                          grey300,
                                                        ),
                                                        textAlign: TextAlign.end),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                        "${NumberFormat('#,###').format(entry.value.customerTransaction)}원",
                                                        style: PlandarTextStyles.getTextStyle(
                                                          PlandarTextStyle.body9,
                                                          grey300,
                                                        ),
                                                        textAlign: TextAlign.end),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Divider(
                                              color: grey700,
                                              thickness: 1.0,
                                            ),
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        } else {
                          return Container();
                        }
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
