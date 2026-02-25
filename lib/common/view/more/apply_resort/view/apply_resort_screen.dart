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
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_resort/provider/apply_resort_provider.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_provider.dart';
import 'package:table_calendar/table_calendar.dart'; // 추가된 패키지

List<RadioModel> radios = [
  RadioModel(1, "한화 리조트"),
  RadioModel(2, "대명 리조트"),
];

class ApplyResortScreen extends ConsumerStatefulWidget {
  const ApplyResortScreen({super.key});

  @override
  ConsumerState<ApplyResortScreen> createState() => _ApplyResortScreenState();
}

class _ApplyResortScreenState extends ConsumerState<ApplyResortScreen> {
  StoreNameModel? userInfo; // 유저정보 모델
  String? selectedEnquiry;
  String selectedResortRoomType = "";
  String resortUserName = "";
  String phone = "";
  DateTime? date; // nullable로 변경하여 초기 선택 없음
  String formattedDate = "";
  String? selectedVisitor;

  bool isButtonDisabled = true; // 버튼 비활성화 상태 초기화
  int isHeadManager = 0;

  final TextEditingController _resortType = TextEditingController(); // 연락처 컨트롤러 추가
  final TextEditingController _nameController = TextEditingController(); // 이름 컨트롤러 추가
  final TextEditingController _contactController = TextEditingController(); // 이용자 연락처 컨트롤러 추가

  int numberOfPeople = 1; // 인원 수를 관리하는 상태 변수 (추가)

  // 연도 선택을 위한 변수
  int selectedYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _updateButtonState(); // 초기 버튼 상태 업데이트

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([_fetchUserData()]);
    });
  }

  Future<StoreNameModel?> _fetchUserData() async {
    final userInfo = await ref.read(applyUltraFarmProvider.notifier).getUserInfo();

    setState(() {
      this.userInfo = userInfo;
    });
    return null;
  }

  @override
  void dispose() {
    _resortType.dispose(); // 컨트롤러 해제
    _nameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  // 버튼 상태 업데이트 함수
  void _updateButtonState() {
    setState(() {
      isButtonDisabled = formattedDate.isEmpty ||
          selectedVisitor == null ||
          selectedEnquiry == null ||
          selectedResortRoomType.isEmpty ||
          resortUserName.isEmpty ||
          phone.isEmpty;
    });
  }

  Future<void> onSubmit() async {
    loggerNoStack.w("업데이트 버튼 상태");
    loggerNoStack.d("selectedEnquiry: $selectedEnquiry");
    loggerNoStack.d("selectedResortRoomType: $selectedResortRoomType");
    loggerNoStack.d("resortUserName: $resortUserName");
    loggerNoStack.d("phone: $phone");
    loggerNoStack.d("formattedDate: $formattedDate");
    loggerNoStack.d("selectedVisitor: $selectedVisitor");
    loggerNoStack.d("numberOfPeople: $numberOfPeople");

    // selectedVisitor 값을 코드로 매핑
    String resortCode;
    if (selectedVisitor == '한화 리조트') {
      resortCode = 'HANWHA';
    } else if (selectedVisitor == '대명 리조트') {
      resortCode = 'DAEMYUNG';
    } else {
      loggerNoStack.e("알 수 없는 리조트 선택: $selectedVisitor");
      // 알 수 없는 리조트일 경우 에러 처리
      showDialog(
        context: context,
        builder: (_) {
          return PopupBasic(
            title: "오류",
            content: "알 수 없는 리조트가 선택되었습니다.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
            },
          );
        },
      );
      return; // 함수 종료
    }

    try {
      // 방문 요청 API 호출
      await ref.read(applyResortProvider.notifier).applyResort(
            context: context,
            joinDate: formattedDate,
            resort: resortCode, // 매핑된 코드 전달
            accommodation: selectedEnquiry!,
            roomType: selectedResortRoomType,
            name: resortUserName,
            phoneNumber: phone,
            numberOfPeople: numberOfPeople,
          );

      // 성공 후 키보드 닫기
      FocusScope.of(context).unfocus();
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
      // 실패 팝업 표시
      showDialog(
        context: context,
        builder: (_) {
          return PopupBasic(
            title: "오류",
            content: "방문 요청에 실패했습니다. 다시 시도해주세요.",
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
            },
          );
        },
      );
    }
  }

  // 연도 선택을 위한 드롭다운 항목 생성
  List<DropdownMenuItem<int>> _buildYearDropdownItems() {
    // 2000년부터 현재 연도까지 리스트 생성
    List<DropdownMenuItem<int>> items = [];
    for (int year = 2000; year <= DateTime.now().year; year++) {
      items.add(DropdownMenuItem(
        value: year,
        child: Text('$year년'),
      ));
    }
    return items;
  }

  // 커스텀 날짜 선택기 다이얼로그 열기
  void _openDatePicker() {
    showDialog(
      context: context,
      builder: (context) {
        DateTime focusedDay = date ?? DateTime.now();
        int tempSelectedYear = selectedYear;

        return StatefulBuilder(
          builder: (context, setState) {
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
                child: Column(
                  mainAxisSize: MainAxisSize.min, // 다이얼로그 크기 조절
                  children: [
                    // 연도 선택 드롭다운
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '연도 선택: ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        DropdownButton<int>(
                          value: tempSelectedYear,
                          items: _buildYearDropdownItems(),
                          onChanged: (int? newYear) {
                            if (newYear != null) {
                              setState(() {
                                tempSelectedYear = newYear;
                                // 현재 월이 새로운 연도에 맞는지 확인
                                if (focusedDay.year != newYear) {
                                  focusedDay = DateTime(newYear, focusedDay.month, 1);
                                }
                              });
                            }
                          },
                          dropdownColor: Colors.white, // 드롭다운 메뉴의 배경색
                        ),
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white, // 배경색을 하얀색으로 설정
                        borderRadius: BorderRadius.circular(15.0), // 라운드 처리
                      ),
                      height: 400, // 높이 조절
                      child: TableCalendar(
                        locale: 'ko_KR',
                        firstDay: DateTime(2000, 1, 1),
                        lastDay: DateTime.now(),
                        focusedDay: focusedDay,
                        selectedDayPredicate: (day) => date != null && isSameDay(day, date),
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            date = selectedDay;
                            formattedDate = DateFormat('yyyy-MM-dd').format(selectedDay);
                            selectedYear = selectedDay.year; // 선택된 날짜의 연도로 업데이트
                            _updateButtonState(); // 버튼 상태 업데이트
                          });
                          Navigator.pop(context); // 다이얼로그 닫기
                        },
                        headerStyle: HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                          leftChevronVisible: true, // 이전 달로 이동하는 버튼 표시
                          rightChevronVisible: true, // 다음 달로 이동하는 버튼 표시
                        ),
                        calendarStyle: CalendarStyle(
                          // 비활성화된 날짜의 텍스트 스타일 설정
                          disabledTextStyle: TextStyle(color: Colors.grey),
                          // 선택된 날짜의 스타일 설정
                          selectedDecoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                        ),
                        availableGestures: AvailableGestures.horizontalSwipe,
                        onPageChanged: (newFocusedDay) {
                          setState(() {
                            focusedDay = newFocusedDay;
                            selectedYear = newFocusedDay.year;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).then((_) {
      _updateButtonState(); // 다이얼로그 닫힌 후 버튼 상태 업데이트
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "리조트 이용 혜택 신청",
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
                const Gap(4.0),
                const InfoComp(
                  contents: "적용 대상 : 근속개월수 24개월 이상의 디자이너, 인턴, 매니저, 점주(가맹 계약자)",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "적용 브랜드 : 엘바이 휴이엠, 디아르떼 휴이엠, 로이드밤 근속 개월 수 합산",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "타브랜드에서 전환 시, 근속 일자는 포함되지 않습니다.",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "브랜드내 이직 시, 이직한 매장에서 최소 12개월 근속해야 신청이 가능합니다.",
                ),
                const Gap(9.0),
                const InfoComp(
                  contents: "근속일자 신청 및 근속자료가 없는 경우, 퇴사자 및 1개월 이내 퇴사 예정자는 지급 대상에서 제외됩니다.",
                ),
                const Gap(9.0),
                if (userInfo != null) ...[
                  const Gap(9.0),
                  InfoComp(
                    contents: "자세한 내용은 테이블 확인 후 신청바랍니다.",
                    categoryId: userInfo!.storeName.contains('로이드밤') ? "238" : "216",
                    categoryName: "듀티 테이블",
                  ),
                ],
                const Gap(12.0),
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
                Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  userInfo?.storeName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(16.0),
                Text("신청 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  userInfo?.name ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                Gap(5.0),
                Text(
                  userInfo?.phoneNumber ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                Gap(16.0),
                Text(
                  "입사일",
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
                      maxLength: 10, // 글자 수 제한 조정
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
                Text(
                  "리조트 선택",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(3.0),
                // 희망 방문자를 라디오버튼 두 개로 선택
                Row(
                  children: radios
                      .map(
                        (e) => RadioCustom(
                          id: e.id,
                          label: e.label,
                          onSelect: (int id) {
                            loggerNoStack.d("선택된 방문자: ${e.label}");
                            loggerNoStack.d("선택된 방문자 id: ${e.id}");

                            setState(() {
                              isHeadManager = e.id;
                              selectedVisitor = e.label;
                              selectedEnquiry = null; // 리조트 변경 시 숙소 선택 초기화
                              _updateButtonState(); // 버튼 상태 업데이트
                            });
                          },
                          selected: e.id == isHeadManager,
                        ),
                      )
                      .toList(),
                ),
                const Gap(16.0),
                // 리조트 선택 후 보여질 위젯들
                if (isHeadManager != 0) ...[
                  Text(
                    "숙소 및 객실 선택",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                  ),
                  Gap(5.0),
                  InputSelect(
                    type: InputSelectType.contain,
                    selectList: isHeadManager == 2
                        ? StaticData.enquiryResortDaeMyeongList
                            .map((e) => InputSelectModel(e))
                            .toList()
                        : StaticData.enquiryResortHanwhaList
                            .map((e) => InputSelectModel(e))
                            .toList(),
                    hintText: "숙소를 선택해주세요.",
                    value: selectedEnquiry,
                    onPress: (String value) {
                      setState(() {
                        selectedEnquiry = value;
                        _updateButtonState(); // 버튼 상태 업데이트
                      });
                    },
                  ),
                  const Gap(6.0),
                  Input(
                    design: InputDesign.contain,
                    keyboardType: TextInputType.text, // 객실 타입은 텍스트 입력으로 변경
                    hintText: "객실 타입을 입력해 주세요.(예, 스위트 온돌)",
                    controller: _resortType, // 객실 타입 컨트롤러 사용
                    maxLength: 50, // 글자 수 제한 조정
                    onChange: (String value) {
                      setState(() {
                        selectedResortRoomType = value;
                        _updateButtonState(); // 버튼 상태 업데이트
                      });
                    },

                    onSubmitted: (value) {
                      FocusScope.of(context).unfocus(); // 키보드 닫기
                    },
                    value: _resortType.text,
                  ),
                ],
                const Gap(16.0),

                // 이용자 정보 입력
                Text(
                  "이용자 정보",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                ),
                Gap(5.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.name, // 이름 입력용 키보드
                  hintText: "이용하실분의 성함을 입력해주세요.",
                  controller: _nameController, // 이름 컨트롤러 할당
                  maxLength: 50, // 글자 수 제한 추가
                  onChange: (String value) {
                    setState(() {
                      resortUserName = value;
                      _updateButtonState(); // 버튼 상태 업데이트
                    });
                  },
                  textInputAction: TextInputAction.done, // 완료 버튼 설정
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus(); // 키보드 닫기
                  },
                  value: _nameController.text,
                ),
                const Gap(6.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.phone, // 전화번호 입력용 키보드
                  hintText: "이용하실분의 연락처를 입력해주세요.",
                  controller: _contactController, // 이용자 연락처 컨트롤러 할당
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
                  value: _contactController.text,
                ),
                Gap(22.0),
                // 인원 선택 UI 추가 (수정된 부분)
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "인원을 선택해주세요.",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                    ),
                    Spacer(), // 텍스트와 버튼을 양 끝으로 배치
                    Container(
                      height: 40.0,
                      decoration: BoxDecoration(
                        color: black,
                        border: Border.all(color: grey600, width: 0.5),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // - 버튼
                          GestureDetector(
                            onTap: () {
                              if (numberOfPeople > 1) {
                                setState(() {
                                  numberOfPeople--;
                                  _updateButtonState(); // 필요 시 버튼 상태 업데이트
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 0.0),
                              child: Icon(
                                Icons.remove,
                                size: 20.0,
                                color: numberOfPeople > 1 ? white : Colors.grey,
                              ),
                            ),
                          ),
                          // 구분선
                          Container(
                            height: double.infinity, // 최대 높이로 설정
                            width: 0.5,
                            color: grey600,
                          ),
                          // 인원 수 표시
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 26.0, vertical: 0.0),
                            child: Text(
                              '$numberOfPeople',
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body5,
                                white,
                              ),
                            ),
                          ),
                          // 구분선
                          Container(
                            height: double.infinity, // 최대 높이로 설정
                            width: 0.5,
                            color: grey600,
                          ),
                          // + 버튼
                          GestureDetector(
                            onTap: () {
                              if (numberOfPeople < 30) {
                                setState(() {
                                  numberOfPeople++;
                                  _updateButtonState(); // 필요 시 버튼 상태 업데이트
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 0.0),
                              child: Icon(
                                Icons.add,
                                size: 20.0,
                                color: numberOfPeople < 30 ? white : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
          child: ButtonContainer(
            title: "신청하기",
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
