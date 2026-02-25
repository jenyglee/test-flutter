import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/day_sales_item.dart';
import 'package:plandar/plandar/model/plandar_monthly_sales.dart';
import 'package:plandar/plandar/model/plandar_sales_date.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/provider/plandar_provider.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/plandar/template/component/headker_comp.dart';
import 'package:plandar/plandar/template/component/mount_comp.dart';
import 'package:plandar/plandar/template/component/popup_guide.dart';
import 'package:plandar/plandar/template/component/product_comp.dart';
import 'package:plandar/plandar/template/component/work_comp.dart';
import 'package:plandar/plandar/template/component/year_sales.dart';
import 'package:plandar/plandar/template/component/year_sales_data.dart';
import 'package:plandar/plandar/view/plandar_daily_detail_screen.dart';
import 'package:plandar/sales/provider/target_saved_provider.dart';
import 'package:plandar/sales/view/staff_detail_screen.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_svg/flutter_svg.dart';

final currentYearProvider = StateProvider<int>((ref) => DateTime.now().year);
final currentMonthProvider = StateProvider<int>((ref) => DateTime.now().month);
final loadingStateProvider = StateProvider<bool>((ref) => false);
final focusedDayProvider = StateProvider<DateTime>((ref) => DateTime.now());
final salesToggleProvider = StateProvider<int>((ref) => 0);

final originalTargetSalesProvider = StateProvider<int?>((ref) => 0);
final originalTargetProductSalesProvider = StateProvider<int?>((ref) => 0);
final originalTargetHeadkerProvider = StateProvider<int?>((ref) => 0);

var currentYear = DateTime.now().year;

List<ButtonToggleModel> buttonSalesToggle = [
  ButtonToggleModel(0, "월간"),
  ButtonToggleModel(1, "연간"),
];

final salesDateProvider = FutureProvider.family<PlandarSalesDate?, String>((ref, staffId) async {
  final date = ref.watch(focusedDayProvider.notifier).state;
  return await _loadData(date, staffId);
});

class PlandarTemplateNorobot extends ConsumerStatefulWidget {
  final String staffId;
  final String index;
  final String role;
  final String memberStatus;

  const PlandarTemplateNorobot({
    super.key,
    required this.staffId,
    required this.index,
    required this.role,
    required this.memberStatus,
  });

  @override
  PlandarTemplateNorobotState createState() => PlandarTemplateNorobotState();
}

class PlandarTemplateNorobotState extends ConsumerState<PlandarTemplateNorobot> {
  late PageController _pageController;
  late Future<PlandarYearlySales?> yearPickerFuture;
  final ValueNotifier<DateTime> _focusedDay = ValueNotifier(DateTime.now());
  final ValueNotifier<String> _headerText =
      ValueNotifier(DateFormat('yyyy년 M월', 'ko').format(DateTime.now()));
  DateTime selectedDay = DateTime.now();
  DateTime? focusedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    yearPickerFuture = getYearlySalesInfo(currentYear);

    // 첫 번째 프레임 렌더링 후에 API 호출 결과를 기다립니다.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // API 호출이 완료될 때까지 대기합니다.
      final salesDate = await ref.read(salesDateProvider(widget.staffId).future);

      // 데이터 갱신 등 추가 작업 실행
      _loadDataAndUpdate();
    });
  }

  void someFunction() async {
    loggerNoStack.f("PlandarTemplate function executed for staffId");

    // Ensure `yearPickerFuture` is loaded before using it
    final monthlySalesInfo = await salesDateProvider(widget.staffId);

    // Store the salesInfo in the providers
    // ref.read(originalTargetSalesProvider.notifier).state = monthlySalesInfo.originalTargetSales;
    // ref.read(originalTargetProductSalesProvider.notifier).state =
    //     monthlySalesInfo.originalTargetProductSales;
    // ref.read(originalTargetHeadkerProvider.notifier).state = monthlySalesInfo.originalTargetHeadker;

    final currentYear = ref.read(currentYearProvider);
    final currentMonth = ref.read(currentMonthProvider);
    final targetSales = ref.read(originalTargetSalesProvider.notifier).state ?? 0;
    final targetProductSales = ref.read(originalTargetProductSalesProvider.notifier).state ?? 0;
    final targetHeadker = ref.read(originalTargetHeadkerProvider.notifier).state ?? 0;

    loggerNoStack.f("값들의 나열");
    loggerNoStack.f(originalTargetSalesProvider);
    loggerNoStack.f(targetProductSales);
    loggerNoStack.f(targetHeadker);

    final result = await context.pushNamed(
      plandarTargetRouteName,
      pathParameters: {
        "year": currentYear.toString(),
        "month": currentMonth.toString().padLeft(2, '0'),
      },
      queryParameters: {
        "targetSales": targetSales.toString(),
        "targetProductSales": targetProductSales.toString(),
        "targetHeadker": targetHeadker.toString(),
      },
    );

    if (result == true) {
      // Reload the data after returning from the route
      loggerNoStack.f("이쪽으로 결과값이 오는건가?");
      _loadDataAndUpdate();
    }
  }

  void _loadDataAndUpdate() {
    loggerNoStack.f("이건 실행하나");
    // Refresh the relevant providers to fetch new data
    ref.invalidate(salesDateProvider(widget.staffId));
    ref.invalidate(salesInfoProvider(widget.staffId));
  }

  Future<PlandarYearlySales?> getYearlySalesInfo(int year) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getYearlySales(
        designerId: widget.staffId,
        year: year.toString(),
      );
      return response.data!;
    } on DioException catch (e) {
      loggerNoStack.w(e);
    }
    return null;
  }

  double getGraphPercent({required int baselineValue, required int currentValue}) {
    loggerNoStack.f("퍼센티지 값 :: 베이스라인 : $baselineValue, 현재값 : $currentValue");
    if (currentValue == 0) {
      return 0.0;
    }

    final percentage = currentValue / baselineValue;
    final roundedPercentage = (percentage > 1.0 ? 1.0 : percentage).toStringAsFixed(2);
    loggerNoStack.f("roundedPercentage : $roundedPercentage");
    return double.parse(roundedPercentage);
  }

  @override
  Widget build(BuildContext context) {
    final daysOfWeekHeightScale =
        MediaQuery.textScalerOf(context).scale(20); // '월 화 수 목 금 토 일' 부분 높이값 반응형

    ref.listen<AsyncValue<PlandarMonthlySales?>>(
      salesInfoProvider(widget.staffId),
      (previous, next) {
        next.whenData((salesInfo) {
          if (salesInfo != null) {
            // salesInfo 값이 업데이트될 때 StateProvider에 설정
            ref.read(originalTargetSalesProvider.notifier).state = salesInfo.originalTargetSales;
            ref.read(originalTargetHeadkerProvider.notifier).state =
                salesInfo.originalTargetHeadker;
            ref.read(originalTargetProductSalesProvider.notifier).state =
                salesInfo.originalTargetProductSales;
          }
        });
      },
    );
    final loadingState = ref.watch(loadingStateProvider);
    final salesDateAsyncValue = ref.watch(salesDateProvider(widget.staffId));
    final salesInfoAsyncValue = ref.watch(salesInfoProvider(widget.staffId)); // 추가된 라인
    final currentFocusedDay = ref.watch(focusedDayProvider);
    final salesToggleValue = ref.watch(salesToggleProvider);
    final selectedYear = ref.watch(currentYearProvider);

    loggerNoStack.i("현재 포커스데이 : $currentFocusedDay");
    ref.listen<DateTime>(
      focusedDayProvider,
      (previous, next) {
        if (previous != next) {
          ref.refresh(salesDateProvider(widget.staffId));
          ref.refresh(salesInfoProvider(widget.staffId));
        }
      },
    );

    return SafeArea(
      child: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.index != "0") SizedBox(height: 20),
                ValueListenableBuilder<DateTime>(
                  valueListenable: _focusedDay,
                  builder: (context, value, _) {
                    return _CalendarHeader(
                      focusedDay: _focusedDay,
                      headerText: _headerText,
                      clearButtonVisible: true,
                      onTodayButtonTap: () {
                        setState(() {
                          focusedDay = DateTime.now();
                          _focusedDay.value = DateTime.now();
                          _headerText.value = DateFormat('yyyy년 M월', 'ko').format(DateTime.now());
                        });
                        ref.read(focusedDayProvider.notifier).state = DateTime.now();
                      },
                      onClearButtonTap: () {
                        setState(
                          () {
                            focusedDay = null;
                          },
                        );
                      },
                      onLeftArrowTap: () {
                        _pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      },
                      onRightArrowTap: () {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      },
                      onTargetTap: () async {
                        loggerNoStack.i("타겟 클릭");
                      },
                      targetSaved: false,
                    );
                  },
                ),
                TableCalendar(
                  onPageChanged: (d) async {
                    ref.read(loadingStateProvider.notifier).state = true;
                    final month = d.month.toString().padLeft(2, '0');
                    loggerNoStack.f("현재 보고있는 달과 연도 ${d.year}-${month}");
                    ref.read(currentYearProvider.notifier).state = d.year;
                    ref.read(currentMonthProvider.notifier).state = d.month;
                    setState(() {
                      loggerNoStack.e("focus day :: $d");
                      _focusedDay.value = d;
                      focusedDay = d;
                      _headerText.value = DateFormat('yyyy년 M월', 'ko').format(d);
                    });
                    ref.read(focusedDayProvider.notifier).state = d;
                    ref.read(loadingStateProvider.notifier).state = false;
                  },
                  locale: "ko_KR",
                  headerVisible: false,
                  daysOfWeekStyle: buildDaysOfWeekStyle(),
                  daysOfWeekHeight: daysOfWeekHeightScale,
                  calendarStyle: buildCalendarStyle(),
                  onDaySelected: (DateTime selectedDay, DateTime focusedDay) async {
                    setState(() {
                      this.selectedDay = selectedDay;
                      this.focusedDay = focusedDay;
                    });
                    loggerNoStack.i("selectedDay : $selectedDay");
                    ref.read(focusedDayProvider.notifier).state = focusedDay;
                    // final specialEvent = await getSpecialEventForDate(selectedDay); // 선택한 날짜에 대한 특이사항 정보 가져오기

                    // Semantics를 사용해 접근성 향상
                    Semantics(
                      label: '선택한 날짜: ${DateFormat('yyyy년 M월 d일', 'ko').format(selectedDay)}',
                    );

                    // 날짜 선택시 여기서 핸들링 처리해줘야한다
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PlandarDailyDetailScreen(
                          focusedDay: focusedDay,
                          staffId: widget.staffId,
                          role: widget.memberStatus,
                        ),
                      ),
                    );

                    if (result == true) {
                      // Reload data if the result indicates changes were made
                      final dateString = DateFormat('yyyy-MM').format(focusedDay);
                      loggerNoStack.i("pop date now");
                      loggerNoStack.i(dateString);
                      setState(() {
                        _loadDataAndUpdate();
                      });

                      // setState(() {
                      //   futureData = getPlandarSalesInfo(date: dateString);
                      // });
                      // _loadAndCheckData(focusedDay);
                    }
                  },
                  selectedDayPredicate: (DateTime day) {
                    return false;
                  },
                  calendarFormat: CalendarFormat.month,
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, date, events) {
                      return _buildCalendarCell(context, date, salesDateAsyncValue);
                    },
                    todayBuilder: (context, date, events) {
                      return _buildCalendarCell(context, date, salesDateAsyncValue, isToday: true);
                    },
                    outsideBuilder: (context, date, events) {
                      return _buildCalendarCell(context, date, salesDateAsyncValue,
                          isOutside: true);
                    },
                  ),
                  firstDay: DateTime.utc(2010, 10, 16),
                  lastDay: DateTime.utc(2090, 3, 14),
                  onCalendarCreated: (controller) {
                    _pageController = controller;
                  },
                  focusedDay: focusedDay ?? DateTime.now(),
                ),
                salesDateAsyncValue.when(
                  data: (salesDate) {
                    loggerNoStack.w("targetSaved Value is : ${salesDate?.targetSaved}");

                    final days = salesDate?.dailyInfoList
                            .map(
                              (salesInfo) {
                                if (salesInfo.localDate != null) {
                                  return DaySalesItem(
                                    DateTime.parse(
                                      salesInfo.localDate,
                                    ), // localDate가 null이 아닌 경우만 처리
                                    salesInfo.dailySalesRecordType,
                                  );
                                }
                                return null;
                              },
                            )
                            .where((daySalesItem) => daySalesItem != null)
                            .cast<DaySalesItem>()
                            .toList() ??
                        [];
                    return _buildSalesDataList(days);
                  },
                  loading: () => Center(child: Container()),
                  error: (error, stack) {
                    loggerNoStack.w(error);
                    return Text('에러발생');
                  },
                ),
                salesInfoAsyncValue.when(
                  data: (salesInfo) {
                    return salesInfo == null
                        ? Container()
                        : ValueListenableBuilder<ThemeMode>(
                            valueListenable: CustomThemeMode.themeMode,
                            builder: (context, mode, _) {
                              return Column(
                                children: [
                                  Gap(28.0),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            const Gap(9.0),
                                            Text(
                                              '매출 리포트',
                                              style: PlandarTextStyles.getTextStyle(
                                                PlandarTextStyle.head2,
                                                grey300,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                final salesHelpContents = [
                                                  "뷰카프로 매출 데이터를 기반으로 전일까지의 매출을 확인할 수 있습니다.",
                                                  "이달 및 전달 매출은 전일까지의 합산된 금액으로 표시됩니다.\n(2024년 1월 15일 기준, 2024년 1월 1일부터 1월 14일까지 합산 금액)",
                                                  "매출 데이터가 없을 경우, 수기로 등록 및 수정하여 관리할 수 있습니다.\n(단, 불러온 매출 데이터는 수정할 수 없습니다.)",
                                                  "월 목표 금액 대비 현재 매출 현황을 확인할 수 있습니다.",
                                                  "목표 금액은 월 목표 금액을 일수로 나누어 전일까지의 합산된 금액으로 표시됩니다.\n(목표 금액 900만원÷30일=일 목표 금액 30만원)",
                                                ];
                                                showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return PopupGuide(
                                                        title: "매출 도움말",
                                                        contents: salesHelpContents,
                                                      );
                                                    });
                                              },
                                              child: Container(
                                                width: 22,
                                                height: 22,
                                                child: Semantics(
                                                  label: "정보 아이콘",
                                                  child: SvgPicture.asset(
                                                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg',
                                                    fit: BoxFit.none,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Semantics(
                                          label: salesToggleValue == 0 ? "월간이 선택됨" : "연간이 선택됨",
                                          child: ButtonToggle(
                                            type: ButtonToggleType.contain,
                                            size: ButtonToggleSize.small,
                                            tabList: buttonSalesToggle,
                                            onPress: (String value) {
                                              ref.read(salesToggleProvider.notifier).state =
                                                  buttonSalesToggle
                                                      .firstWhere(
                                                          (element) => element.value == value)
                                                      .index;
                                            },
                                            value: salesToggleValue == 0 ? "월간" : "연간",
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Gap(5.0),
                                  if (salesToggleValue == 0)
                                    Container(
                                      decoration: ShapeDecoration(
                                        color: backColor2,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      padding: EdgeInsets.only(
                                        left: 16.0,
                                        right: 16.0,
                                        top: 22.0,
                                        bottom: 22.0,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          WorkComp(
                                            current: salesInfo!.totalSales,
                                            goal: salesInfo.targetSales,
                                            distance: salesInfo.salesProfit,
                                            percent: salesInfo.salesProfitRatio,
                                            targetGraphPercent: getGraphPercent(
                                              baselineValue: salesInfo.originalTargetSales ?? 0,
                                              currentValue: salesInfo.targetSales,
                                            ),
                                            monthGraphPercent: getGraphPercent(
                                              baselineValue: salesInfo.originalTargetSales ?? 0,
                                              currentValue: salesInfo.totalSales,
                                            ),
                                          ),
                                          Gap(20.0),
                                          ProductComp(
                                            current: salesInfo.totalProductSales,
                                            goal: salesInfo.targetProductSales,
                                            distance: salesInfo.productProfit,
                                            percent: salesInfo.productProfitRatio,
                                            targetGraphPercent: getGraphPercent(
                                              baselineValue:
                                                  salesInfo.originalTargetProductSales ?? 0,
                                              currentValue: salesInfo.targetProductSales,
                                            ),
                                            monthGraphPercent: getGraphPercent(
                                              baselineValue:
                                                  salesInfo.originalTargetProductSales ?? 0,
                                              currentValue: salesInfo.totalProductSales,
                                            ),
                                          ),
                                          Gap(20.0),
                                          HeadkerComp(
                                            current: salesInfo.totalHeadker,
                                            goal: salesInfo.targetHeadker,
                                            distance: salesInfo.headkerProfit,
                                            percent: salesInfo.headkerProfitRatio,
                                            targetGraphPercent: getGraphPercent(
                                              baselineValue: salesInfo.originalTargetHeadker ?? 0,
                                              currentValue: salesInfo.targetHeadker,
                                            ),
                                            monthGraphPercent: getGraphPercent(
                                              baselineValue: salesInfo.originalTargetHeadker ?? 0,
                                              currentValue: salesInfo.totalHeadker,
                                            ),
                                          ),
                                          Gap(33.0),
                                          MountComp(
                                            salesInfo: salesInfo,
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (salesToggleValue == 1)
                                    YearSales(
                                      yearPickerFuture: yearPickerFuture,
                                      onPrev: onPrev,
                                      onNext: onNext,
                                      selectedYear: selectedYear,
                                      isShowYearlySales: false,
                                    ),
                                  const Gap(30.0),
                                  if (salesToggleValue == 1)
                                    YearSalesData(
                                      yearPickerFuture: yearPickerFuture,
                                    ),
                                  const Gap(30.0),
                                ],
                              );
                            });
                  },
                  loading: () => Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(blue100),
                    ),
                  ),
                  error: (error, stack) {
                    loggerNoStack.w(error);
                    return Text('에러발생');
                  },
                ),
              ],
            ),
            if (loadingState)
              Align(
                alignment: Alignment.center,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(blue100),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> fetchAndSetMonthSales(int year) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getYearlySales(
        designerId: widget.staffId,
        year: year.toString(),
      );
      setState(() {
        yearPickerFuture = Future.value(response.data);
      });
    } on DioException catch (e) {
      loggerNoStack.w(e);
    }
  }

  void onPrev() async {
    ref.read(currentYearProvider.notifier).state--;
    fetchAndSetMonthSales(ref.read(currentYearProvider.notifier).state);
  }

  void onNext() async {
    ref.read(currentYearProvider.notifier).state++;
    fetchAndSetMonthSales(ref.read(currentYearProvider.notifier).state);
  }

  Widget _buildCalendarCell(
      BuildContext context, DateTime date, AsyncValue<PlandarSalesDate?> salesDateAsyncValue,
      {bool isToday = false, bool isOutside = false}) {
    final circleScale = MediaQuery.textScalerOf(context).scale(26); // today 가로 세로 값 반응형

    return salesDateAsyncValue.when(
      data: (salesDate) {
        // Handle the case where salesDate can be null
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          ref.read(targetSavedProvider.notifier).state = salesDate?.targetSaved ?? false;
        });
        final days = salesDate?.dailyInfoList
                .map(
                  (salesInfo) {
                    if (salesInfo.localDate != null) {
                      return DaySalesItem(
                        DateTime.parse(salesInfo.localDate), // localDate가 null이 아닌 경우만 처리
                        salesInfo.dailySalesRecordType,
                      );
                    }
                    return null;
                  },
                )
                .where((daySalesItem) => daySalesItem != null)
                .cast<DaySalesItem>()
                .toList() ??
            [];

        bool hasSales = hasDayAmount(days, date);

        return Semantics(
          label: '${date.month}월 ${date.day}일',
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (isToday)
                  Container(
                    width: circleScale,
                    height: circleScale,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: pink300,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${date.day}',
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, Colors.white),
                    ),
                  )
                else if (isOutside)
                  Text(
                    '${date.day}',
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body4,
                      grey700,
                    ),
                  )
                else
                  Text(
                    '${date.day}',
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4),
                  ),
                if (hasSales)
                  Positioned(
                    bottom: 0,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: blue200,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
      loading: () => Center(),
      error: (error, stack) {
        loggerNoStack.w(error);
        return Text('에러발생');
      },
    );
  }

  Widget _buildSalesDataList(List<DaySalesItem> days) {
    return Container();
  }

  bool hasDayAmount(List<DaySalesItem> days, DateTime date) {
    for (DaySalesItem dayItem in days) {
      if (isSameDay(dayItem.day, date)) {
        return true;
      }
    }
    return false;
  }

  bool isSameDay(DateTime day1, DateTime day2) {
    return day1.year == day2.year && day1.month == day2.month && day1.day == day2.day;
  }

  CalendarStyle buildCalendarStyle() {
    return CalendarStyle(
      outsideTextStyle: TextStyle(
        fontSize: 12.0,
        color: grey700,
      ),
      selectedTextStyle: TextStyle(
        fontSize: 12.0,
        color: pink300,
      ),
      todayDecoration: BoxDecoration(
        color: pink300,
        shape: BoxShape.circle,
      ),
    );
  }

  DaysOfWeekStyle buildDaysOfWeekStyle() {
    return DaysOfWeekStyle(
      weekdayStyle: TextStyle(color: grey300, fontSize: 14),
      weekendStyle: TextStyle(color: pink300, fontSize: 14),
    );
  }
}

Future<PlandarSalesDate?> _loadData(DateTime date, String staffId) async {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  final response = await repository.getPlandarSalesInfo(
    date: DateFormat('yyyy-MM').format(date),
    designerId: staffId,
  );

  if (response.data != null) {
    try {
      loggerNoStack.i("값은 여기에 있다");
      loggerNoStack.i(response.data);
      return response.data;
    } catch (e) {
      loggerNoStack.e('Failed to parse data: $e');
      return null;
    }
  } else {
    return null;
  }
}

class _CalendarHeader extends StatelessWidget {
  final ValueNotifier<DateTime> focusedDay;
  final ValueNotifier<String> headerText;
  final VoidCallback onLeftArrowTap;
  final VoidCallback onRightArrowTap;
  final VoidCallback onTargetTap;
  final VoidCallback onTodayButtonTap;
  final VoidCallback onClearButtonTap;
  final bool clearButtonVisible;
  final bool targetSaved;

  const _CalendarHeader({
    Key? key,
    required this.focusedDay,
    required this.headerText,
    required this.onLeftArrowTap,
    required this.onRightArrowTap,
    required this.onTargetTap,
    required this.onTodayButtonTap,
    required this.onClearButtonTap,
    required this.clearButtonVisible,
    required this.targetSaved,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime>(
      valueListenable: focusedDay,
      builder: (context, value, _) {
        return ValueListenableBuilder<String>(
          valueListenable: headerText,
          builder: (context, header, _) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // Center the entire row
                children: [
                  IconButton(
                    icon: Icon(Icons.chevron_left),
                    onPressed: onLeftArrowTap,
                    color: white,
                  ),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center, // Center the text within the expanded space
                    children: [
                      Text(
                        header,
                        style: TextStyle(fontSize: 14.0, color: white),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(Icons.chevron_right),
                    onPressed: onRightArrowTap,
                    color: white,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
