import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/components/popup/popup_incentive_select.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/utils/plandar_math.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/day_sales_item.dart';
import 'package:plandar/plandar/model/incentive_request.dart';
import 'package:plandar/plandar/model/plandar_sales_date.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/provider/plandar_provider.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/plandar/template/component/popup_guide.dart';
import 'package:plandar/plandar/template/component/year_sales.dart';
import 'package:plandar/plandar/template/component/year_sales_data.dart';
import 'package:plandar/plandar/view/plandar_daily_detail_screen.dart';
import 'package:plandar/sales/provider/target_saved_provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_svg/flutter_svg.dart';

final loadingStateProvider = StateProvider<bool>((ref) => false);
final salesToggleProvider = StateProvider<int>((ref) => 0);

final originalTargetSalesProvider = StateProvider<int?>((ref) => 0);
final originalTargetProductSalesProvider = StateProvider<int?>((ref) => 0);
final originalTargetHeadkerProvider = StateProvider<int?>((ref) => 0);

var currentYear = DateTime.now().year;

List<ButtonToggleModel> buttonSalesToggle = [
  ButtonToggleModel(0, "이달"),
  ButtonToggleModel(1, "월간"),
];

final salesDateProvider = FutureProvider.family<PlandarSalesDate?, String>((ref, staffId) async {
  final date = ref.watch(focusedDayProvider.notifier).state;
  return await _loadData(date, staffId);
});

class PlandarTemplateV2 extends ConsumerStatefulWidget {
  final String staffId;
  final String index;
  final String role;
  final String memberStatus;

  const PlandarTemplateV2({
    super.key,
    required this.staffId,
    required this.index,
    required this.role,
    required this.memberStatus,
  });

  @override
  PlandarTemplateV2State createState() => PlandarTemplateV2State();
}

class PlandarTemplateV2State extends ConsumerState<PlandarTemplateV2> {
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
    loggerNoStack.f("데이터가 이쪽으로 들어오는지 확인");
    loggerNoStack.w("PlandarTemplateV2 START");
    yearPickerFuture = getYearlySalesInfo(currentYear);

    // 첫 번째 프레임 렌더링 후에 API 호출 결과를 기다립니다.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // API 호출이 완료될 때까지 대기합니다.
      final salesDate = await ref.read(salesDateProvider(widget.staffId).future);

      // 데이터 갱신 등 추가 작업 실행
      _loadDataAndUpdate();
    });
  }

  void reloadData() {
    loggerNoStack.f("강제 invalidate로 API 호출 리프레시");
    ref.invalidate(salesDateProvider(widget.staffId));
    ref.invalidate(salesInfoProvider2(widget.staffId));
  }

  void someFunction() async {
    loggerNoStack.f("PlandarTemplate function executed for staffId");

    // Ensure `yearPickerFuture` is loaded before using it
    final monthlySalesInfo = await salesDateProvider(widget.staffId);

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
    ref.invalidate(salesInfoProvider2(widget.staffId));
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

    final loadingState = ref.watch(loadingStateProvider);
    final salesDateAsyncValue = ref.watch(salesDateProvider(widget.staffId));
    final salesInfoAsyncValue = ref.watch(salesInfoProvider2(widget.staffId));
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
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 10, bottom: 20),
              child: Column(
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
                        return _buildCalendarCell(context, date, salesDateAsyncValue,
                            isToday: true);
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
                      if (salesInfo == null) return Container();
                      loggerNoStack.w("salesInfo 데이터가 들어왔습니다. : $salesInfo");

                      // --- 변경된 MonthlySalesInfoV2 데이터 바인딩 ---
                      final info = salesInfo;
                      final monthLabel =
                          DateFormat('M월', 'ko').format(focusedDay ?? DateTime.now());
                      final monthlyTargetSales = info.monthlyTargetSales;
                      final nowMonthTargetSales = info.nowMonthTargetSales;
                      final targetToDay = info.nowMonthTargetSales; // n일까지의 목표 매출
                      final procedureSales = info.totalSales;
                      final totalSalesAmount = info.salesTotalAmount; // 이번달 누적 실적 (실제 값)

                      final averagePrice = info.averagePurchaseValue;
                      final customerCount = info.totalHeadker;
                      final storeSales = info.totalProductSales;
                      final storeCount = info.productSalesCount;
                      final shoppingRate =
                          (info.shoppingMallUsageRate * 100).toStringAsFixed(1); // 0.xx → xx.x% 표시
                      final incentiveRate = info.incentiveRate;
                      final expectedProfit = info.expectedProfit;
                      final int remainingToGoal = procedureSales - nowMonthTargetSales;

                      final double percent = averagePrice == 0
                          ? (totalSalesAmount / monthlyTargetSales) * 100
                          : (totalSalesAmount / monthlyTargetSales) * 100;
                      loggerNoStack.f("평균 가격이 0일때 : $percent");

                      double progress = PlandarMath().floorTo2ndDecimal(percent) * 0.01; // 0.48
                      loggerNoStack.f("totalSalesAmount : $totalSalesAmount");
                      loggerNoStack.f("진행률 계산 : $progress");

                      final Alignment bubbleAlignment = progress <= 0.33
                          ? Alignment.topLeft
                          : progress <= 0.66
                              ? Alignment.topCenter
                              : Alignment.topRight;

                      loggerNoStack.f("진행률 : $progress");

                      return ValueListenableBuilder<ThemeMode>(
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
                                          '이달 리포트',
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
                                      label: salesToggleValue == 0 ? "이달이 선택됨" : "월간이 선택됨",
                                      child: ButtonToggle(
                                        type: ButtonToggleType.contain,
                                        size: ButtonToggleSize.small,
                                        tabList: buttonSalesToggle,
                                        onPress: (String value) {
                                          ref.read(salesToggleProvider.notifier).state =
                                              buttonSalesToggle
                                                  .firstWhere((element) => element.value == value)
                                                  .index;
                                        },
                                        value: salesToggleValue == 0 ? "이달" : "월간",
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(5.0),
                              if (salesToggleValue == 0) ...[
                                // --- 1. PLAN 카드 ---
                                Container(
                                  decoration: BoxDecoration(
                                    color: backColor2,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "$monthLabel PLAN",
                                        style: PlandarTextStyles.getTextStyle(
                                            PlandarTextStyle.head2, white),
                                      ),
                                      SizedBox(height: 33),
                                      // Progress Bar + 말풍선
                                      Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(7),
                                            child: Container(
                                              height: 20,
                                              width: double.infinity,
                                              color: grey700,
                                              child: FractionallySizedBox(
                                                alignment: Alignment.centerLeft,
                                                widthFactor: progress, // 0~1
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: yellow500,
                                                    borderRadius: BorderRadius.circular(7),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          // 말풍선/툴팁
                                          Align(
                                            alignment: bubbleAlignment,
                                            child: Transform.translate(
                                              offset: const Offset(0, -36),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 12, vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: backColor1,
                                                      borderRadius: BorderRadius.circular(5),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black.withOpacity(0.06),
                                                          blurRadius: 8,
                                                        )
                                                      ],
                                                    ),
                                                    child: Text.rich(
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: NumberFormat('#,###')
                                                                .format(procedureSales),
                                                            style: PlandarTextStyles.getTextStyle(
                                                              PlandarTextStyle.head4,
                                                              amber600,
                                                            ),
                                                          ),
                                                          const WidgetSpan(
                                                              child: SizedBox(width: 8)),
                                                          TextSpan(
                                                            text: "원",
                                                            style: PlandarTextStyles.getTextStyle(
                                                                PlandarTextStyle.body11, grey300),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  CustomPaint(
                                                    size: const Size(18, 7),
                                                    painter: TrianglePainter(color: backColor1),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 32),
                                      // 목표 매출
                                      Row(
                                        children: [
                                          Text(
                                            "$monthLabel 목표 매출",
                                            style: PlandarTextStyles.getTextStyle(
                                                PlandarTextStyle.head5, white),
                                          ),
                                          Spacer(),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: NumberFormat('#,###')
                                                      .format(monthlyTargetSales),
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head2, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4),
                                      // n일까지의 목표 매출
                                      Row(
                                        children: [
                                          Text(
                                            "당일까지의 목표 매출",
                                            style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4,
                                              white,
                                            ),
                                          ),
                                          Spacer(),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: NumberFormat('#,###')
                                                      .format(nowMonthTargetSales),
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head2, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 6),
                                      // 일 목표 달성까지
                                      Row(
                                        children: [
                                          Spacer(),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "일 목표 달성까지",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body7, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: TextUtils()
                                                      .signedNumberFormat(remainingToGoal),
                                                  style: TextUtils()
                                                      .getAmountTextStyle(remainingToGoal),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body7, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const Gap(12),
                                // --- 2. 이달 시술/점판 매출 카드 ---
                                Container(
                                  decoration: BoxDecoration(
                                    color: backColor2,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // 시술 매출
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "이달 시술 매출",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.head2, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      NumberFormat('#,###').format(procedureSales),
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head2, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Gap(5.0),
                                      // 평균 객단가
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "평균 객단가",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.body9, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: NumberFormat('#,###').format(averagePrice),
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head5, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      // 고객수
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "고객수",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.body9, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "$customerCount",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head5, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "명",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Gap(10),
                                      // 이달 점판 매출
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "이달 점판 매출",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.head2, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: NumberFormat('#,###').format(storeSales),
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body2, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "원",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Gap(5.0),
                                      // 판매 건수
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "판매 건수",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.body9, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "$storeCount",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.head5, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "건",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Gap(16.0),
                                      // 쇼핑몰 이용 비율
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "쇼핑몰 이용 비율",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.head2, white),
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: shoppingRate,
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body2, white),
                                                ),
                                                const WidgetSpan(child: SizedBox(width: 8)),
                                                TextSpan(
                                                  text: "%",
                                                  style: PlandarTextStyles.getTextStyle(
                                                      PlandarTextStyle.body9, grey300),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const Gap(12),
                                // --- 3. 총 매출 카드 ---
                                if (widget.role == "오너") // OWNER만 보이는 카드
                                  Container(
                                    decoration: BoxDecoration(
                                      color: backColor2,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // 총 매출(시술+점판)
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "총 매출(시술+점판)",
                                              style: PlandarTextStyles.getTextStyle(
                                                  PlandarTextStyle.body2, white),
                                            ),
                                            Text.rich(
                                              TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: NumberFormat('#,###')
                                                        .format(totalSalesAmount),
                                                    style: PlandarTextStyles.getTextStyle(
                                                        PlandarTextStyle.head2, white),
                                                  ),
                                                  const WidgetSpan(child: SizedBox(width: 8)),
                                                  TextSpan(
                                                    text: "원",
                                                    style: PlandarTextStyles.getTextStyle(
                                                        PlandarTextStyle.body9, grey300),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Gap(16),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 4,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                color: grey700,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                            ),
                                            const Gap(10),
                                            Expanded(
                                              child: Column(
                                                children: [
                                                  // 인센티브 적용률
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "인센티브 적용률",
                                                        style: PlandarTextStyles.getTextStyle(
                                                          PlandarTextStyle.body9,
                                                          grey300,
                                                        ),
                                                      ),
                                                      const Gap(5),
                                                      GestureDetector(
                                                        onTap: () async {
                                                          // 1. 현재 선택된 월 구하기
                                                          final DateTime currentMonth =
                                                              focusedDay ?? DateTime.now();
                                                          final formattedDate =
                                                              DateFormat('yyyy-MM')
                                                                  .format(currentMonth);

                                                          // 2. 다이얼로그 띄우기
                                                          await showDialog(
                                                            context: context,
                                                            builder: (_) => Dialog(
                                                              backgroundColor: Colors.transparent,
                                                              insetPadding: EdgeInsets.symmetric(
                                                                  horizontal: 28, vertical: 32),
                                                              child: PopupIncentiveSelect(
                                                                initialValue: incentiveRate,
                                                                onSaved: (selectedValue) async {
                                                                  loggerNoStack.i(
                                                                      "인센티브 선택됨: $selectedValue");

                                                                  // 1) 서버에 post
                                                                  final notifier = ref.read(
                                                                    postIncentiveNotifierProvider(
                                                                      IncentiveRequest(
                                                                        rate: selectedValue,
                                                                      ),
                                                                    ).notifier,
                                                                  );
                                                                  final result =
                                                                      await notifier.post();

                                                                  if (result != null &&
                                                                      result.errors == null) {
                                                                    loggerNoStack.i(
                                                                        "인센티브 설정 성공, 데이터 재로드 시작");

                                                                    // 2) 최신 데이터 강제 리로드
                                                                    ref.invalidate(
                                                                        salesInfoProvider2(
                                                                            widget.staffId));
                                                                  } else {
                                                                    loggerNoStack.e("인센티브 설정 실패");
                                                                  }
                                                                },
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        child: Semantics(
                                                          label: "인센티브 편집 아이콘",
                                                          child: SvgPicture.asset(
                                                            'assets/icons/${Theme.of(context).brightness == Brightness.light ? "light" : "dark"}/pencil.svg',
                                                            width: 20,
                                                            height: 20,
                                                            colorFilter: ColorFilter.mode(
                                                              blue100,
                                                              BlendMode.srcIn,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Spacer(),
                                                      Text.rich(
                                                        TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: "$incentiveRate",
                                                              style: PlandarTextStyles.getTextStyle(
                                                                  PlandarTextStyle.head5, grey300),
                                                            ),
                                                            const WidgetSpan(
                                                                child: SizedBox(width: 8)),
                                                            TextSpan(
                                                              text: "%",
                                                              style: PlandarTextStyles.getTextStyle(
                                                                  PlandarTextStyle.body9, grey300),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const Gap(5),
                                                  // 예상 수익
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "예상 수익",
                                                        style: PlandarTextStyles.getTextStyle(
                                                            PlandarTextStyle.body9, grey300),
                                                      ),
                                                      Spacer(),
                                                      Text.rich(
                                                        TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: NumberFormat('#,###')
                                                                  .format(expectedProfit),
                                                              style: PlandarTextStyles.getTextStyle(
                                                                  PlandarTextStyle.head5, grey300),
                                                            ),
                                                            const WidgetSpan(
                                                                child: SizedBox(width: 8)),
                                                            TextSpan(
                                                              text: "원",
                                                              style: PlandarTextStyles.getTextStyle(
                                                                  PlandarTextStyle.body9, grey300),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Gap(12),
                                        Center(
                                          child: Text(
                                            "⚠ 예상 수익은 재료비, 본인 부담금 및 세금 공제 전 금액입니다.",
                                            style: PlandarTextStyles.getTextStyle(
                                                PlandarTextStyle.body7, grey300),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                              if (salesToggleValue == 1)
                                YearSales(
                                  yearPickerFuture: yearPickerFuture,
                                  onPrev: onPrev,
                                  onNext: onNext,
                                  selectedYear: selectedYear,
                                  isShowYearlySales: true,
                                ),
                              const Gap(30.0),
                              if (salesToggleValue == 1)
                                YearSalesData(
                                  yearPickerFuture: yearPickerFuture,
                                ),
                              const Gap(30.0),
                            ],
                          );
                        },
                      );
                    },
                    loading: () => Center(
                      child: Container(),
                    ),
                    error: (error, stack) {
                      loggerNoStack.w(error);
                      return Text('에러발생');
                    },
                  ),
                ],
              ),
            ),
            if (loadingState)
              Align(
                alignment: Alignment.center,
                child: Container(),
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

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    path.moveTo(0, 0); // 좌상단
    path.lineTo(size.width / 2, size.height); // 하단 중앙
    path.lineTo(size.width, 0); // 우상단
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
