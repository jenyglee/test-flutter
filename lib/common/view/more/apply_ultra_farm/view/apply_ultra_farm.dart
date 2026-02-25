import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/button_state.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/model/apply_ultra_farm_history.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_provider.dart';

class ApplyUltraFarmScreen extends ConsumerStatefulWidget {
  const ApplyUltraFarmScreen({super.key});

  @override
  ConsumerState<ApplyUltraFarmScreen> createState() => _ApplyUltraFarmScreenState();
}

class _ApplyUltraFarmScreenState extends ConsumerState<ApplyUltraFarmScreen> {
  String? selectedEnquiry;
  bool isButtonDisabled = true;
  bool inputBtnEnabled = false;
  bool isUltraFarmIdValid = false;
  Color buttonColor = grey600; // Default color
  int isHeadManager = 0;
  ButtonState btnState = ButtonState.inactive;

  String? ultraFarmId; // 타겟멤버아이디
  String? residentRegistrationFirstNumber; // 주민등록번호 앞자리
  String? residentRegistrationSecondNumber; // 주민등록번호 뒷자리
  String? bankName; // 은행명
  String? accountHolder; // 예금주명
  String? accountNumber; // 계좌번호

  // 데이터 받기
  List<InputSelectModel> bankItems =
      StaticData.bankList.map((type) => InputSelectModel(type)).toList();

  StoreNameModel? userInfo; // 유저정보 모델
  ApplyUltraFarmHistory? userUltraFarmHistoryInfo; // 울트라팜 신청내역 모델

  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();
  final TextEditingController _thirdController = TextEditingController();

  // FocusNode 정의
  final FocusNode _firstFocusNode = FocusNode();
  final FocusNode _secondFocusNode = FocusNode();
  final FocusNode _thirdFocusNode = FocusNode();

  @override
  void dispose() {
    // 컨트롤러와 포커스 노드 해제
    _firstController.dispose();
    _secondController.dispose();
    _thirdController.dispose();
    _firstFocusNode.dispose();
    _secondFocusNode.dispose();
    _thirdFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([_fetchUserData(), _getHistoryUltraFarm()]);
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<StoreNameModel?> _fetchUserData() async {
    final userInfo = await ref.read(applyUltraFarmProvider.notifier).getUserInfo();

    setState(() {
      this.userInfo = userInfo;
    });
    return null;
  }

  Future<ApplyUltraFarmHistory?> _getHistoryUltraFarm() async {
    final userUltraFarmHistoryInfo =
        await ref.read(applyUltraFarmProvider.notifier).getHistoryMyUltraFarm();

    setState(() {
      this.userUltraFarmHistoryInfo = userUltraFarmHistoryInfo;

      // isCompleted가 true인 경우 필드와 버튼 상태를 설정 (데이터 존재 여부)
      if (userUltraFarmHistoryInfo?.isCompleted == true) {
        ultraFarmId = userUltraFarmHistoryInfo!.ultraFarmId;
        residentRegistrationFirstNumber = userUltraFarmHistoryInfo.residentRegistrationFirstNumber;
        residentRegistrationSecondNumber =
            userUltraFarmHistoryInfo.residentRegistrationSecondNumber;
        bankName = userUltraFarmHistoryInfo.bankName;
        accountHolder = userUltraFarmHistoryInfo.accountHolder;
        accountNumber = userUltraFarmHistoryInfo.accountNumber;

        // 컨트롤러에 값 설정
        _firstController.text = residentRegistrationFirstNumber!;
        _secondController.text = residentRegistrationSecondNumber!;
        _thirdController.text = accountHolder!;
      }
    });

    // 필드가 채워졌다면 울트라팜 ID 검증을 자동으로 트리거
    if (userUltraFarmHistoryInfo?.isCompleted == true && ultraFarmId != null) {
      await _validateUltraFarmId(ultraFarmId!);
      _updateButtonState();
    }

    return null;
  }

  void _updateButtonState() {
    setState(() {
      // 주민등록번호 총 자릿수가 13자리인지 확인
      bool isRRNValid = (residentRegistrationFirstNumber != null &&
              residentRegistrationFirstNumber!.length == 6) &&
          (residentRegistrationSecondNumber != null &&
              residentRegistrationSecondNumber!.length == 7);

      isButtonDisabled = ultraFarmId == null ||
          !isRRNValid ||
          bankName == null ||
          accountHolder == null ||
          accountNumber == null ||
          btnState != ButtonState.complete;
    });
  }

  // 계정 확인쪽의 버튼 상태값은 Enum으로 판별해서 처리상태에 따른 결과값을 넘겨줘야한다
  // 또한 해당 로직은 통일된 로직이기 때문에, 추후 공통 모듈로 리팩토링 시킨다
  void _updateInputButtonState(String value) {
    loggerNoStack.f("계정 확인 버튼 상태: $btnState");

    setState(() {
      if (value == "complete") {
        btnState = ButtonState.complete;
      } else {
        if (value.isEmpty) {
          btnState = ButtonState.inactive;
        } else {
          btnState = ButtonState.active;
        }
      }
      // 버튼 상태가 변경되면 버튼 활성화 상태를 업데이트
      _updateButtonState();
    });
  }

  // 울트라팜 ID 검증 로직 분리
  Future<void> _validateUltraFarmId(String id) async {
    try {
      final code = await ref.read(applyUltraFarmProvider.notifier).getCheckUltraFarmId(id);

      if (code == "S200") {
        loggerNoStack.f("성공:::: $code");
        _updateInputButtonState("complete");
        setState(() {
          isUltraFarmIdValid = false;
        });
      }
    } on DioException catch (e) {
      // 에러 처리
      loggerNoStack.w(e.response);
      if (e.response != null) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
        if (errorResponse.code == "U002") {
          loggerNoStack.w("울트라팜 ID가 존재하지 않습니다.");
          setState(() {
            isUltraFarmIdValid = true;
          });
        } else {
          loggerNoStack.w("에러 발생: $e");
        }
      }
    }
  }

  Future<void> onSubmit() async {
    try {
      // Log all the values
      loggerNoStack.i("울트라팜 ID: $ultraFarmId");
      loggerNoStack.i("주민등록번호 앞자리: $residentRegistrationFirstNumber");
      loggerNoStack.i("주민등록번호 뒷자리: $residentRegistrationSecondNumber");
      loggerNoStack.i("은행명: $bankName");
      loggerNoStack.i("예금주명: $accountHolder");
      loggerNoStack.i("계좌번호: $accountNumber");

      // API 요청 시 선택된 디자이너 ID와 커트 가격 타입을 전달
      await ref.read(applyUltraFarmProvider.notifier).requestUltraFarmSettlement(
            context: context,
            ultraFarmId: ultraFarmId!,
            residentRegistrationFirstNumber: residentRegistrationFirstNumber!,
            residentRegistrationSecondNumber: residentRegistrationSecondNumber!,
            bankName: bankName!,
            accountHolder: accountHolder!,
            accountNumber: accountNumber!,
          );

      // TODO: Add your submission logic here
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "울트라팜 정산 신청",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus(); // 추가: 탭 시 포커스를 해제하여 키보드 숨기기
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(14.0),
                const InfoComp(contents: "신청서에 잘못된 정보를 입력할 경우, 정산 금액에 오류가 발생하거나 정산이 처리되지 않습니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "정산 계좌는 플랜더에 등록된 본인 정보와 동일해야 하며, 타인의 정보(명의)로는 정산 신청이 불가합니다."),
                Gap(13.0),
                const InfoComp(contents: "잘못된 정보 입력으로 인해 발생하는 모든 불이익은 당사에서는 책임을 지지 않습니다."),
                Gap(13.0),
                const InfoComp(
                    contents: "정산은 익월 15일 진행되며, 소득세(3.3%) 제외 후 입금됩니다. (15일이 공휴일인 경우 익일 정산)"),
                Gap(13.0),
                const InfoComp(contents: "이전에 승인되었던 신청 정보 변경 시, 재신청이 필요하며 이전 정보에서 수정은 불가합니다."),
                Gap(13.0),
                const InfoComp(contents: "정보 미기재 또는 잘못된 정보를 입력하실 경우 승인이 거절될 수 있습니다."),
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
                const Gap(22.0),
                Text("울트라팜 ID", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Input(
                  design: InputDesign.with_btn,
                  hintText: "울트라팜 ID를 입력해 주세요.",
                  keyboardType: TextInputType.name,
                  onChange: (String value) {
                    setState(() {
                      ultraFarmId = value.isEmpty ? null : value;
                      _updateButtonState();
                      _updateInputButtonState(value);
                      isUltraFarmIdValid = false;
                    });
                    value.isEmpty ? loggerNoStack.i("울트라팜 ID 없음") : loggerNoStack.i("울트라팜 ID: 있음");
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  ],
                  isError: isUltraFarmIdValid,
                  errorText: "울트라팜에 등록되지 않은 아이디입니다.",
                  successText: "사용가능한 아이디 입니다.",
                  value: ultraFarmId ?? '',
                  btnText: btnState == ButtonState.complete ? "검증 완료" : "계정 확인",
                  buttonState: btnState,
                  onInputBtnClicked: () async {
                    if (btnState != ButtonState.complete && btnState != ButtonState.inactive) {
                      loggerNoStack.f("${ultraFarmId} 계정 확인 버튼 클릭");
                      await _validateUltraFarmId(ultraFarmId!);
                    }
                  },
                ),
                Gap(16.0),
                Text("주민등록 번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Row(
                  children: [
                    Expanded(
                      child: Input(
                        design: InputDesign.contain,
                        hintText: "0000000",
                        maxLength: 6,
                        keyboardType: TextInputType.number,
                        onChange: (String value) {
                          if (value.length == 6) {
                            // 6자리를 모두 입력했을 때 두 번째 필드로 포커스 이동
                            FocusScope.of(context).requestFocus(_secondFocusNode);
                          }
                          setState(() {
                            residentRegistrationFirstNumber = value.isEmpty ? null : value;
                            _updateButtonState();
                          });
                        },
                        isError: false,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        value: residentRegistrationFirstNumber ?? '',
                        controller: _firstController,
                        focusNode: _firstFocusNode,
                      ),
                    ),
                    const Gap(8.0),
                    Text("-", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                    const Gap(8.0),
                    Expanded(
                      child: Input(
                        design: InputDesign.contain,
                        hintText: "0000000",
                        maxLength: 7,
                        keyboardType: TextInputType.number,
                        onChange: (String value) {
                          setState(() {
                            residentRegistrationSecondNumber = value.isEmpty ? null : value;
                            _updateButtonState();
                          });
                        },
                        isError: false,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        value: residentRegistrationSecondNumber ?? '',
                        controller: _secondController,
                        focusNode: _secondFocusNode,
                      ),
                    ),
                  ],
                ),
                const Gap(16.0),
                Text("계좌 번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                Row(
                  children: [
                    Expanded(
                      child: InputSelect(
                        type: InputSelectType.contain,
                        value: bankName,
                        hintText: "은행 선택",
                        selectList: bankItems,
                        onPress: (String value) {
                          loggerNoStack.i("은행 변경: $value");
                          setState(() {
                            bankName = value;
                            _updateButtonState();
                          });
                        },
                        isError: false,
                      ),
                    ),
                    Gap(8.0),
                    Expanded(
                      child: Input(
                        design: InputDesign.contain,
                        hintText: "예금주명",
                        keyboardType: TextInputType.name,
                        controller: _thirdController,
                        focusNode: _thirdFocusNode,
                        onChange: (String value) {
                          setState(() {
                            accountHolder = value.isEmpty ? null : value;
                            _updateButtonState();
                          });
                        },
                        isError: false,
                        value: accountHolder ?? '',
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'\s')),
                        ],
                        maxLength: 8,
                      ),
                    ),
                  ],
                ),
                Gap(6.0),
                Input(
                  design: InputDesign.contain,
                  hintText: "계좌번호를 입력해 주세요.(숫자만)",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  ],
                  onChange: (String value) {
                    setState(() {
                      accountNumber = value.isEmpty ? null : value;
                      _updateButtonState();
                    });
                  },
                  isError: false,
                  value: accountNumber ?? '',
                  maxLength: 15,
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
              if (!isButtonDisabled) {
                await onSubmit();
              }
            },
            disabled: isButtonDisabled,
          ),
        ),
      ),
    );
  }
}
