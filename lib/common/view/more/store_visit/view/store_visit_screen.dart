import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/holiday_utils.dart';
import 'package:plandar/common/view/more/store_visit/provider/store_visit_provider.dart';
import 'package:table_calendar/table_calendar.dart'; // 추가된 패키지

List<RadioModel> radios = [
  RadioModel(1, "본사 관리자"),
  RadioModel(2, "지사 관리자"),
];

class StoreVisitScreen extends ConsumerStatefulWidget {
  const StoreVisitScreen({super.key});

  @override
  ConsumerState<StoreVisitScreen> createState() => _StoreVisitScreenState();
}

class _StoreVisitScreenState extends ConsumerState<StoreVisitScreen> {
  String? selectedEnquiry;
  String phone = "";
  DateTime? date; // nullable로 변경하여 초기 선택 없음
  String formattedDate = "";
  String? selectedVisitor;

  bool isButtonDisabled = true; // 버튼 비활성화 상태 초기화
  int isHeadManager = 0;

  final TextEditingController _phoneController = TextEditingController(); // 컨트롤러 추가

  // 다음 주의 시작일과 종료일을 저장할 변수
  DateTime? nextWeekStart;
  DateTime? nextWeekEnd;

  // 현재 시간이 금주 목요일 오후 5시 이후인지 확인하는 함수
  bool _isAfterThisThursdayFivePM() {
    DateTime now = DateTime.now();

    // 현재 주의 목요일을 구함
    int currentWeekday = now.weekday; // 1: Monday, ..., 7: Sunday
    int daysToThursday = DateTime.thursday - currentWeekday;
    DateTime thisThursday = now.add(Duration(days: daysToThursday));

    // 목요일 오후 5시
    DateTime thisThursdayFivePM = DateTime(
      thisThursday.year,
      thisThursday.month,
      thisThursday.day,
      17, // 5 PM
      0,
      0,
    );

    return now.isAfter(thisThursdayFivePM);
  }

  // 다음 주의 시작일(월요일)과 종료일(일요일)을 계산하는 함수
  void _calculateNextWeekRange() {
    DateTime now = DateTime.now();
    DateTime startOfNextWeek = now.add(Duration(days: 8 - now.weekday)); // 다음 주 월요일
    DateTime endOfNextWeek = startOfNextWeek.add(Duration(days: 6)); // 다음 주 일요일

    nextWeekStart = DateTime(
      startOfNextWeek.year,
      startOfNextWeek.month,
      startOfNextWeek.day,
      0,
      0,
      0,
    );

    nextWeekEnd = DateTime(
      endOfNextWeek.year,
      endOfNextWeek.month,
      endOfNextWeek.day,
      23,
      59,
      59,
    );
  }

  @override
  void initState() {
    super.initState();
    _updateButtonState(); // 초기 버튼 상태 업데이트

    // 현재 시간이 금주 목요일 오후 5시 이후인지 확인
    if (_isAfterThisThursdayFivePM()) {
      _calculateNextWeekRange();
    }
  }

  @override
  void dispose() {
    _phoneController.dispose(); // 컨트롤러 해제
    super.dispose();
  }

  // 버튼 상태 업데이트 함수
  void _updateButtonState() {
    setState(() {
      isButtonDisabled =
          formattedDate.isEmpty || selectedEnquiry == null || phone.isEmpty || isHeadManager == 0;
    });
  }

  // 방문 요청 처리 함수
  Future<void> onSubmit() async {
    final now = DateTime.now();

    // 목요일 17:00 이후인지 확인
    if (now.weekday == DateTime.thursday &&
        date != null &&
        date!.weekday == DateTime.thursday &&
        now.hour >= 17) {
      // 팝업 표시
      showDialog(
        context: context,
        builder: (_) {
          return PopupBasic(
            title: "일정 마감 안내",
            content: "선택하신 날짜는 예약할 수 없습니다.\n다른 날짜를 선택해 주세요.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
            },
          );
        },
      );
      return; // 함수 종료하여 이후 로직 실행 방지
    }

    try {
      // 한글 문의 유형을 영어 코드로 변환
      final String? inquiryCode = StaticData.enquiryTypeMap[selectedEnquiry!];

      // 방문 요청 API 호출
      await ref.read(storeVisitRepositoryProvider.notifier).requestStoreVisit(
            preferredSchedule: formattedDate,
            inquiryType: inquiryCode!,
            phoneNumber: phone,
            headManagerNum: isHeadManager,
            context: context,
          );

      // 요청 성공 시 팝업 표시 (필요 시 주석 해제)
      /*
      showDialog(
        context: context,
        builder: (_) {
          return PopupBasic(
            title: "방문 요청 완료",
            content: "희망 일정 검토 후 확정 알림이 발송됩니다.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
            },
          );
        },
      );
      */

      // 성공 후 키보드 닫기
      FocusScope.of(context).unfocus();
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
    }
  }

  // 특정 날짜가 비활성화되어야 하는지 확인하는 함수
  bool isDisabled(DateTime day) {
    DateTime now = DateTime.now();

    // 이번 주의 월요일과 일요일을 구함
    DateTime startOfThisWeek = now.subtract(Duration(days: now.weekday - 1)); // Monday
    DateTime endOfThisWeek = startOfThisWeek.add(Duration(days: 6)); // Sunday

    // 이번 주 날짜 비활성화
    if (!day.isBefore(startOfThisWeek) && !day.isAfter(endOfThisWeek)) {
      return true;
    }

    // 금요일, 토요일, 일요일 비활성화
    if (day.weekday == DateTime.friday ||
        day.weekday == DateTime.saturday ||
        day.weekday == DateTime.sunday) {
      return true;
    }

    // 공휴일 비활성화
    for (var holiday in Holidays.holidays) {
      if (holiday.year == day.year && holiday.month == day.month && holiday.day == day.day) {
        return true;
      }
    }

    // 다음 주의 날짜 비활성화 조건
    if (_isAfterThisThursdayFivePM() && nextWeekStart != null && nextWeekEnd != null) {
      if (!day.isBefore(nextWeekStart!) && !day.isAfter(nextWeekEnd!)) {
        return true;
      }
    }

    return false;
  }

  // 다이얼로그 내에서 선택된 날짜를 처리하는 함수
  void _handleDateSelected(DateTime selectedDay) {
    if (isDisabled(selectedDay)) {
      // 비활성화된 날짜 클릭 시 처리
      showToast(context, "선택할 수 없는 날짜입니다.", PopupToastType.warning, 70);
    } else {
      setState(() {
        date = selectedDay;
        formattedDate = DateFormat('yyyy-MM-dd').format(date!);
        _updateButtonState(); // 버튼 상태 업데이트
      });
      Navigator.pop(context); // 다이얼로그 닫기
    }
  }

  // 커스텀 날짜 선택기 다이얼로그 열기
  void _openDatePicker() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Container(
            padding: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.white, // 배경색을 하얀색으로 설정
              borderRadius: BorderRadius.circular(15.0), // 라운드 처리
            ),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9, // 너비 조절 (필요 시)
              height: 400, // 높이 조절
              child: TableCalendar(
                locale: 'ko_KR',
                firstDay: DateTime.now(),
                lastDay: DateTime(2100),
                focusedDay: date ?? DateTime.now(),
                selectedDayPredicate: (day) => date != null && isSameDay(day, date),
                onDaySelected: (selectedDay, focusedDay) {
                  _handleDateSelected(selectedDay);
                },
                calendarStyle: CalendarStyle(
                  // 비활성화된 날짜의 텍스트 스타일 설정
                  disabledTextStyle: TextStyle(color: Colors.grey),
                  // 선택된 날짜의 스타일 설정
                  selectedDecoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
                enabledDayPredicate: (day) => !isDisabled(day), // 비활성화된 날짜는 선택 불가
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, focusedDay) {
                    if (isDisabled(day)) {
                      return Center(
                        child: Text(
                          '${day.day}',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }
                    return null;
                  },
                  disabledBuilder: (context, day, focusedDay) {
                    return Center(
                      child: Text(
                        '${day.day}',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "매장 방문 요청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // 키보드 닫기
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(14.0),
                const InfoComp(
                  contents: "방문 요청은 최소 1주일 전에만 가능합니다.",
                ),
                Gap(8.0),
                const InfoComp(
                  contents: "방문 희망 주, 전 주 목요일 17시까지 신청 가능합니다. (예) 4월 3주 차 예약 시, 4월 2주 차 목요일 17시",
                ),
                Gap(8.0),
                const InfoComp(
                  contents: "지점 사전 안내는 매주 금요일 안내됩니다. 안내 당일 17시까지 확인되지않을 경우, 예약 취소됩니다.",
                ),
                Gap(8.0),
                const InfoComp(
                  contents: "방문 일정은 확인 후 변동될 수 있습니다.\n(* 담당자 연락 후 조율)",
                ),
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
                Text(
                  "희망 방문자",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(3.0),
                // 희망 방문자를 라디오버튼 두 개로 선택
                Row(
                  children: radios
                      .map((e) => RadioCustom(
                            id: e.id,
                            label: e.label,
                            onSelect: (int id) {
                              loggerNoStack.d("선택된 방문자: ${e.label}");
                              loggerNoStack.d("선택된 방문자 id: ${e.id}");

                              setState(() {
                                isHeadManager = e.id;
                                selectedVisitor = e.label;
                                _updateButtonState(); // 버튼 상태 업데이트
                              });
                            },
                            selected: e.id == isHeadManager,
                          ))
                      .toList(),
                ),

                // 희망 일정 입력
                Gap(17.0),
                Text(
                  "희망 일정",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                GestureDetector(
                  onTap: _openDatePicker, // 커스텀 날짜 선택기 열기
                  child: AbsorbPointer(
                    child: Input(
                      design: InputDesign.contain,
                      type: InputType.calender,
                      hintText: "날짜 선택",
                      maxLength: 11, // 글자 수 제한 추가
                      // controller: _phoneController, // 잘못된 컨트롤러 사용 수정 또는 제거
                      onChange: (String value) {},
                      textInputAction: TextInputAction.done, // 완료 버튼 설정
                      onSubmitted: (value) {
                        FocusScope.of(context).unfocus(); // 키보드 닫기
                      },
                      value: formattedDate,
                    ),
                  ),
                ),
                Gap(25.0),

                // 문의 유형 선택
                Text(
                  "문의 유형",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                InputSelect(
                  type: InputSelectType.contain,
                  selectList: StaticData.enquiryList.map((e) => InputSelectModel(e)).toList(),
                  hintText: "문의 유형 선택",
                  value: selectedEnquiry,
                  onPress: (String value) {
                    setState(() {
                      selectedEnquiry = value;
                      _updateButtonState(); // 버튼 상태 업데이트
                    });
                  },
                ),
                Gap(25.0),

                // 연락처 입력
                Text(
                  "연락처",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.phone, // TextInputType.phone으로 설정
                  hintText: "휴대폰 번호를 입력해 주세요.",
                  controller: _phoneController, // 컨트롤러 전달
                  maxLength: 11, // 글자 수 제한 추가
                  onChange: (String value) {
                    setState(() {
                      phone = value;
                      _updateButtonState(); // 버튼 상태 업데이트
                    });
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  textInputAction: TextInputAction.done, // 완료 버튼 설정
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus(); // 키보드 닫기
                  },

                  value: phone,
                ),
                Gap(25.0),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
          child: ButtonContainer(
            title: "요청하기",
            onPress: () async {
              // 버튼 비활성화 상태일 때는 null로 설정
              isButtonDisabled ? null : onSubmit();
            }, // 버튼 비활성화 시 onPress null로 설정
            disabled: isButtonDisabled, // 버튼 비활성화 상태 전달
          ),
        ),
      ),
    );
  }
}
