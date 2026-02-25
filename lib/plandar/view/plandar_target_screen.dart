import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/info/description_price.dart';
import 'package:plandar/common/components/info/divide_title.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/monthly_target_sales_request.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';

class PalandarTargetScreen extends ConsumerStatefulWidget {
  final String year;
  final String month;
  final String targetSales;
  final String targetProductSales;
  final String targetHeadker;

  PalandarTargetScreen({
    required this.month,
    required this.year,
    required this.targetSales,
    required this.targetProductSales,
    required this.targetHeadker,
  });

  @override
  _PalandarTargetScreenState createState() => _PalandarTargetScreenState();
}

class _PalandarTargetScreenState extends ConsumerState<PalandarTargetScreen> {
  late TextEditingController siSulAmountController;
  late TextEditingController jumPanAmountController;
  late TextEditingController mokPyoAmountController;
  bool isSaveEnabled = false;

  final NumberFormat _numberFormat = NumberFormat('#,###');

  late String initialTargetSales;
  late String initialTargetProductSales;
  late String initialTargetHeadker;

  @override
  void initState() {
    super.initState();
    initialTargetSales = widget.targetSales;
    initialTargetProductSales = widget.targetProductSales;
    initialTargetHeadker = widget.targetHeadker;

    // 초기값이 0이면 빈 문자열("")을, 그렇지 않으면 포맷된 문자열을 넣음
    siSulAmountController = TextEditingController(text: _getInitialText(initialTargetSales));
    jumPanAmountController =
        TextEditingController(text: _getInitialText(initialTargetProductSales));
    mokPyoAmountController = TextEditingController(text: _getInitialText(initialTargetHeadker));
  }

  String _getInitialText(String value) {
    final intValue = int.tryParse(value.replaceAll(',', '')) ?? 0;
    if (intValue == 0) {
      return '';
    } else {
      return _numberFormat.format(intValue);
    }
  }

  bool _areAllValuesNonZero() {
    return (int.tryParse(siSulAmountController.text.replaceAll(',', '')) ?? 0) != 0 &&
        (int.tryParse(jumPanAmountController.text.replaceAll(',', '')) ?? 0) != 0 &&
        (int.tryParse(mokPyoAmountController.text.replaceAll(',', '')) ?? 0) != 0;
  }

  bool _isValueChanged() {
    return siSulAmountController.text != _getInitialText(initialTargetSales) ||
        jumPanAmountController.text != _getInitialText(initialTargetProductSales) ||
        mokPyoAmountController.text != _getInitialText(initialTargetHeadker);
  }

  void _updateSaveEnabled() {
    setState(() {
      isSaveEnabled = _areAllValuesNonZero() && _isValueChanged();
    });
  }

  @override
  void dispose() {
    siSulAmountController.dispose();
    jumPanAmountController.dispose();
    mokPyoAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editMode = true;

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_center_title_save,
        title: "월간 목표 매출 설정",
        onBack: () {
          context.pop(false); // 뒤로가기 시 false 전달
        },
        onSave: isSaveEnabled
            ? () async {
                loggerNoStack.i("저장 버튼 클릭");
                final siSulAmountInt = int.tryParse(siSulAmountController.text.replaceAll(',', ''));
                final jumPanAmountInt =
                    int.tryParse(jumPanAmountController.text.replaceAll(',', ''));
                final mokPyoAmountInt =
                    int.tryParse(mokPyoAmountController.text.replaceAll(',', ''));

                final requestBody = MonthlyTargetSalesRequest(
                  targetSales: siSulAmountInt ?? 0,
                  targetProductSales: jumPanAmountInt ?? 0,
                  targetHeadker: mokPyoAmountInt ?? 0,
                );
                loggerNoStack.i(
                  "시술금액: $siSulAmountInt, 점판금액: $jumPanAmountInt, 목표객수: $mokPyoAmountInt, 날짜: ${widget.year}-${widget.month}",
                );

                final dio = Dio();
                dio.interceptors.add(CustomInterceptor(storage: storage));
                final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

                try {
                  final response = await repository.patchMonthlyTargetSales(
                    date: '${widget.year}-${widget.month}',
                    body: requestBody,
                  );

                  if (response.code == "S200") {
                    loggerNoStack.i("월간 목표 매출 설정 성공");
                    context.pop(true); // 저장 성공 시 true 전달
                  } else {
                    context.pop(false); // 저장 실패 시 false 전달
                    loggerNoStack.e("월간 목표 매출 설정 실패");
                  }
                } on DioException catch (e) {
                  context.pop(false); // 에러 발생 시 false 전달
                  loggerNoStack.e("에러: ${e.response!.data["message"]}");
                }
              }
            : null,
        disabled: !isSaveEnabled,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(5.0),
            DivideTitle(
              content: "${widget.year}년 ${int.parse(widget.month).toString()}월",
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
              child: Column(
                children: [
                  // DescriptionPrice 내부의 _onChanged가 포맷팅과 컨트롤러 업데이트를 처리하므로,
                  // 별도의 컨트롤러 리스너 없이 onChange 콜백에서 상태를 업데이트합니다.
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: DescriptionPrice(
                      controller: siSulAmountController,
                      labelText: "월 시술 목표",
                      hintText: "목표 금액을 입력하세요.",
                      inputSize: 180,
                      amount: int.tryParse(widget.targetSales.replaceAll(',', '')) ?? 0,
                      editMode: editMode,
                      keyboardType: TextInputType.number,
                      onChange: (value) {
                        loggerNoStack.i("시술금액 변경: $value");
                        _updateSaveEnabled();
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 18.0),
                    child: DescriptionPrice(
                      controller: jumPanAmountController,
                      labelText: "월 점판 목표",
                      hintText: "목표 금액을 입력하세요.",
                      inputSize: 180,
                      amount: int.tryParse(widget.targetProductSales.replaceAll(',', '')) ?? 0,
                      editMode: editMode,
                      keyboardType: TextInputType.number,
                      onChange: (value) {
                        loggerNoStack.i("점판금액 변경: $value");
                        _updateSaveEnabled();
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 18.0),
                    child: DescriptionPrice(
                      controller: mokPyoAmountController,
                      labelText: "월 객수 목표",
                      hintText: "월 객수 목표를 입력하세요.",
                      inputSize: 180,
                      amount: int.tryParse(widget.targetHeadker.replaceAll(',', '')) ?? 0,
                      editMode: editMode,
                      keyboardType: TextInputType.number,
                      onChange: (value) {
                        loggerNoStack.i("목표객수 변경: $value");
                        _updateSaveEnabled();
                      },
                      isCountHuman: true,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
