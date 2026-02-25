import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/divide_title.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/daily_target_sales.dart';
import 'package:plandar/plandar/model/daily_target_sales_request.dart';
import 'package:plandar/plandar/model/day_sales_item.dart';
import 'package:plandar/plandar/model/plandar_sales_date.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/components/info/description_price.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:table_calendar/table_calendar.dart';

final editModeProvider = StateProvider<bool>((ref) => false);
final showEditModeProvider = StateProvider<bool>((ref) => false);

class PlandarDailyDetailScreen extends ConsumerStatefulWidget {
  DateTime focusedDay;
  String staffId;
  String role;

  PlandarDailyDetailScreen({
    required this.focusedDay,
    required this.staffId,
    required this.role,
  });

  @override
  _PlandarDailyDetailScreenState createState() => _PlandarDailyDetailScreenState();
}

class _PlandarDailyDetailScreenState extends ConsumerState<PlandarDailyDetailScreen> {
  late PageController _pageController;
  late Future<PlandarDailySales?> dailyTargetSales;
  List<DayDetailSalesItem> days = [];
  late DateTime _focusedDay;
  DateTime? _selectedDay;

  String otherSales = "0";
  String cashSales = "0";
  String alternativeSales = "0";
  String productSales = "0";
  String headker = "0";
  String dailySalesRecordType = "";

  @override
  void initState() {
    super.initState();
    _focusedDay = widget.focusedDay;
    _selectedDay = widget.focusedDay;
    dailyTargetSales = getPlandarDailySales(date: DateFormat('yyyy-MM-dd').format(_focusedDay));
    _loadData(
      _focusedDay,
      widget.staffId,
    );
    Future.microtask(() {
      ref.read(editModeProvider.notifier).state = false;
      ref.read(showEditModeProvider.notifier).state = false;
    });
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
      final plandarSalesDate = response.data;
      // dailyInfoList 를 days 리스트에 변환하여 할당합니다.
      setState(() {
        days = plandarSalesDate!.dailyInfoList.map((info) {
          return DayDetailSalesItem(
            day: DateTime.parse(info.localDate),
            // dot를 표시하기 위해 0보다 큰 값을 넣어줍니다.
            amount: 1,
            dailySalesRecordType: info.dailySalesRecordType,
          );
        }).toList();
      });
      return plandarSalesDate;
    } else {
      return null;
    }
  }

  Future<PlandarDailySales?> getPlandarDailySales({
    required String date,
  }) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getDailySales(date: date, designerId: widget.staffId);
      if (response.data != null) {
        otherSales = response.data!.otherSales.toString();
        cashSales = response.data!.cashSales.toString();
        alternativeSales = response.data!.alternativeSales.toString();
        productSales = response.data!.productSales.toString();
        headker = response.data!.headker.toString();
        dailySalesRecordType = response.data!.dailySalesRecordType ?? "";
        switch (dailySalesRecordType) {
          case "AUTO":
            ref.read(showEditModeProvider.notifier).state = false;
            break;
          case "MANUAL":
            ref.read(showEditModeProvider.notifier).state = true;
            break;
          default:
            ref.read(showEditModeProvider.notifier).state = true;
        }
        return response.data;
      } else {
        return null;
      }
    } on DioException catch (e) {
      loggerNoStack.e("에러 : ${e.response!.data["message"]}");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final editMode = ref.watch(editModeProvider);
    final daysOfWeekHeightScale =
        MediaQuery.textScalerOf(context).scale(20); // '월 화 수 목 금 토 일' 부분 높이값 반응형
    final circleScale = MediaQuery.textScalerOf(context).scale(26); // today 가로 세로 값 반응형
    final rowHeightScale = MediaQuery.textScalerOf(context).scale(52); // today 가로 세로 값 반응형

    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (!didPop) {
          context.pop(true);
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: Header(
          type: widget.role == "ME"
              ? HeaderType.back_center_title_edit_and_save
              : HeaderType.back_with_center_title,
          title: "일 매출 상세보기",
          onBack: () {
            context.pop(true);
          },
          onBackPlandarDailyDetail: () {
            ref.read(editModeProvider.notifier).state = false;
            context.pop(true);
          },
          editMode: editMode,
          showEditMode: ref.watch(showEditModeProvider),
          onSave: () async {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                  content: "일 매출 입력을 완료하였습니다.",
                  buttonTextFirst: "확인",
                  onPressFirst: () async {
                    final requestBody = DailyTargetSales(
                      otherSales: int.tryParse(otherSales.replaceAll(',', '')) ?? 0,
                      cashSales: int.tryParse(cashSales.replaceAll(',', '')) ?? 0,
                      alternativeSales: int.tryParse(alternativeSales.replaceAll(',', '')) ?? 0,
                      productSales: int.tryParse(productSales.replaceAll(',', '')) ?? 0,
                      headker: int.tryParse(headker.replaceAll(',', '')) ?? 0,
                    );

                    final dio = Dio();
                    dio.interceptors.add(CustomInterceptor(storage: storage));
                    String formattedDate = DateFormat('yyyy-MM-dd').format(widget.focusedDay);

                    final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

                    try {
                      final response = await repository.patchDaiilySales(
                        date: formattedDate,
                        body: requestBody,
                      );

                      if (response.code == "S200") {
                        setState(() {
                          dailyTargetSales = getPlandarDailySales(date: formattedDate);
                        });
                      } else {
                        loggerNoStack.e("일간 목표 매출 설정 실패");
                      }
                    } on DioException catch (e) {
                      loggerNoStack.e("에러 : ${e.response!.data["message"]}");
                    }

                    Navigator.pop(context);
                    ref.read(editModeProvider.notifier).state = false;
                  },
                );
              },
            );
          },
          onEdit: () {
            ref.read(editModeProvider.notifier).state = true;
          },
        ),
        body: SafeArea(
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(20),
                  TableCalendar(
                    rowHeight: rowHeightScale < 52 ? 52 : rowHeightScale,
                    firstDay: DateTime.utc(2010, 10, 16),
                    lastDay: DateTime.utc(2030, 3, 14),
                    focusedDay: _focusedDay,
                    calendarFormat: CalendarFormat.week,
                    onCalendarCreated: (controller) {
                      _pageController = controller;
                    },
                    onDaySelected: (DateTime selectedDay, DateTime focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                        dailyTargetSales = getPlandarDailySales(
                            date: DateFormat('yyyy-MM-dd').format(selectedDay));
                      });
                    },
                    locale: "ko_KR",
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(color: grey700, fontSize: 14),
                      weekendStyle: TextStyle(color: grey700, fontSize: 14),
                      dowTextFormatter: (date, locale) {
                        return DateFormat.E(locale).format(date).substring(0, 1);
                      },
                    ),
                    calendarStyle: CalendarStyle(
                      defaultTextStyle: TextStyle(color: grey700, fontSize: 14),
                      outsideTextStyle: TextStyle(fontSize: 14.0, color: grey700),
                      selectedTextStyle: TextStyle(fontSize: 14.0, color: Colors.white),
                      todayTextStyle: TextStyle(fontSize: 14.0, color: grey700),
                      selectedDecoration: BoxDecoration(
                        color: pink300,
                        shape: BoxShape.circle,
                      ),
                      todayDecoration: BoxDecoration(
                        color: Colors.transparent,
                      ),
                    ),
                    selectedDayPredicate: (date) {
                      return isSameDay(_selectedDay, date);
                    },
                    headerVisible: false,
                    daysOfWeekHeight: daysOfWeekHeightScale,
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, date, events) {
                        bool hasSales = getDayAmount(days, date) != "0";
                        return Container(
                          margin: const EdgeInsets.all(4.0),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Container(
                                width: circleScale,
                                height: circleScale,
                                alignment: Alignment.center,
                                child: Text(
                                  '${date.day}',
                                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4),
                                ),
                              ),
                              Gap(10.0),
                              if (hasSales)
                                Icon(
                                  Icons.circle,
                                  size: 6.0,
                                  color: blue200,
                                ),
                            ],
                          ),
                        );
                      },
                      selectedBuilder: (context, date, events) {
                        bool hasSales = getDayAmount(days, date) != "0";
                        if (!isSameDay(date, _selectedDay)) {
                          return null; // Return null to use the default builder for this date
                        }
                        return Container(
                          margin: const EdgeInsets.all(4.0),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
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
                                  style: PlandarTextStyles.getTextStyle(
                                      PlandarTextStyle.body4, Colors.white),
                                ),
                              ),
                              Gap(10.0),
                              if (hasSales)
                                Icon(
                                  Icons.circle,
                                  size: 6.0,
                                  color: blue200,
                                ),
                            ],
                          ),
                        );
                      },
                      todayBuilder: (context, date, events) {
                        bool hasSales = getDayAmount(days, date) != "0";
                        return Container(
                          margin: const EdgeInsets.all(4.0),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Container(
                                width: circleScale,
                                height: circleScale,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSameDay(_selectedDay, date) ? pink300 : null,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${date.day}',
                                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4),
                                ),
                              ),
                              Gap(10.0),
                              if (hasSales)
                                Icon(
                                  Icons.circle,
                                  size: 6.0,
                                  color: green300,
                                ),
                            ],
                          ),
                        );
                      },
                      outsideBuilder: (context, date, events) {
                        return Container(
                          margin: const EdgeInsets.all(4.0),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                alignment: Alignment.center,
                                child: Text(
                                  '${date.day}',
                                  style: PlandarTextStyles.getTextStyle(
                                      PlandarTextStyle.body4, grey700),
                                ),
                              ),
                              Gap(2.0),
                              Icon(
                                Icons.circle,
                                size: 6.0,
                                color: Colors.transparent,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  DivideTitle(
                      content:
                          "${DateFormat('yyyy년 M월 d일 EEEE', 'ko_KR').format(_selectedDay ?? _focusedDay)}"),
                  FutureBuilder<PlandarDailySales?>(
                    future: dailyTargetSales,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        loggerNoStack.e(snapshot.error);
                        return Center(child: Text('에러 발생'));
                      } else if (!snapshot.hasData || snapshot.data == null) {
                        return Center(child: Text('데이터가 없습니다.'));
                      } else {
                        final dailySales = snapshot.data!;
                        final editMode = ref.read(editModeProvider);

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 17.0),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: DescriptionPrice(
                                  labelText: "카드/온라인/기타",
                                  amount: dailySales.otherSales,
                                  editMode: editMode,
                                  onChange: (value) {
                                    otherSales = value;
                                  },
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: DescriptionPrice(
                                  labelText: "현금/계좌",
                                  amount: dailySales.cashSales,
                                  editMode: editMode,
                                  onChange: (value) {
                                    cashSales = value;
                                  },
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: DescriptionPrice(
                                  labelText: "대체/매너",
                                  amount: dailySales.alternativeSales,
                                  editMode: editMode,
                                  onChange: (value) {
                                    alternativeSales = value;
                                  },
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              if (!editMode) // Add this condition to hide total sales in edit mode
                                Padding(
                                  padding: const EdgeInsets.only(top: 10.0, bottom: 20),
                                  child: DescriptionPrice(
                                    size: DescriptionPriceSize.extra,
                                    labelText: "총 매출",
                                    amount: dailySales.alternativeSales +
                                        dailySales.cashSales +
                                        dailySales.otherSales,
                                    editMode: editMode,
                                    onChange: (value) {
                                      alternativeSales = value;
                                    },
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                              if (editMode)
                                Gap(10), // Ensure consistent spacing when total sales is hidden
                              Padding(
                                padding: const EdgeInsets.only(top: 0.0),
                                child: DescriptionPrice(
                                  labelText: "점판",
                                  amount: dailySales.productSales,
                                  editMode: editMode,
                                  onChange: (value) {
                                    productSales = value;
                                  },
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: DescriptionPrice(
                                  labelText: "헤드커",
                                  amount: dailySales.headker,
                                  editMode: editMode,
                                  keyboardType: TextInputType.number,
                                  onChange: (value) {
                                    headker = value;
                                  },
                                  unit: "명",
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String getDayAmount(List<DayDetailSalesItem> days, DateTime date) {
    int displayAmount = 0;

    for (DayDetailSalesItem dayItem in days) {
      if (isSameDay(dayItem.day, date)) {
        displayAmount = dayItem.amount;
        break;
      }
    }

    String formattedAmount = NumberFormat('#,###').format(displayAmount);
    if (formattedAmount.length > 7) {
      formattedAmount = formattedAmount.substring(0, 7) + '..';
    }

    return formattedAmount;
  }
}
