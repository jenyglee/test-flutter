import 'package:collection/collection.dart'; // firstWhereOrNull 사용을 위해 추가
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/marketing_order/provider/marketing_order_provider.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_request_model.dart';
import '../../../../components/popup/popup_toast.dart' as Utils;

class MarketingOrderEdit extends ConsumerStatefulWidget {
  final String editId;
  const MarketingOrderEdit({
    super.key,
    required this.editId,
  });

  @override
  ConsumerState<MarketingOrderEdit> createState() => _MarketingOrderEditState();
}

class _MarketingOrderEditState extends ConsumerState<MarketingOrderEdit> {
  // 수정용 상세 데이터는 provider의 edit 필드에 저장됩니다.
  String? selectedEnquiry;
  String phone = "";
  String title = "";
  String _textFormFieldValue = "";

  final TextEditingController _contactController = TextEditingController(); // 연락처 컨트롤러
  final TextEditingController _title = TextEditingController(); // 제목 컨트롤러
  final TextEditingController _contents = TextEditingController(); // 상세내용 컨트롤러

  bool isButtonDisabled = true; // 등록 버튼 활성화 여부

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("editId : ${widget.editId}");
    // 수정용 상세 조회와 카테고리 목록 조회 API 호출 후 입력 필드 초기화
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref
          .read(marketingOrderNotifierProvider.notifier)
          .fetchForUpdateMarketingOrder(marketingOrderId: int.parse(widget.editId));
      await ref.read(marketingOrderNotifierProvider.notifier).fetchMarketingOrderCategories();
      await _initializeFieldsIfNeeded();
    });
    _updateButtonState(); // 초기 등록 버튼 상태 업데이트
  }

  /// API에서 받아온 수정용 상세 데이터(detail)를 기반으로 입력 필드 초기값 세팅
  Future<void> _initializeFieldsIfNeeded() async {
    // 수정용 상세 데이터가 provider의 edit 필드에 저장되어 있다고 가정합니다.
    final detail = ref.read(marketingOrderNotifierProvider).edit;
    loggerNoStack.f("수정용 상세 데이터: $detail");
    if (detail != null) {
      if (_contactController.text.isEmpty) {
        _contactController.text = detail.phoneNumber;
        phone = detail.phoneNumber;
      }
      if (_title.text.isEmpty) {
        _title.text = detail.title;
        title = detail.title;
      }
      if (_contents.text.isEmpty) {
        _contents.text = detail.contents;
      }
      // 요청 구분(default 값)을 detail의 categoryName으로 설정 (아직 사용자가 선택하지 않았다면)
      if (selectedEnquiry == null) {
        selectedEnquiry = detail.categoryName;
      }
      setState(() {}); // UI 업데이트
    }
  }

  void _updateTextFormFieldValue(String value) {
    loggerNoStack.d("상세 내용: $value");
    setState(() {
      _textFormFieldValue = value;
      _updateButtonState();
    });
  }

  @override
  void dispose() {
    _contactController.dispose();
    _title.dispose();
    _contents.dispose();
    super.dispose();
  }

  // 등록 버튼 활성화 조건: 요청 구분, 연락처, 제목, 상세내용 모두 입력되어야 함.
  void _updateButtonState() {
    setState(() {
      loggerNoStack
          .d("연락처: $phone, 제목: $title, 상세내용: ${_contents.text}, selectedEnquiry: $selectedEnquiry");
      isButtonDisabled =
          selectedEnquiry == null || phone.isEmpty || title.isEmpty || _contents.text.isEmpty;
      loggerNoStack.d("버튼 활성화 여부: $isButtonDisabled");
    });
  }

  Future<void> onSubmit() async {
    if (isButtonDisabled) return; // 중복 호출 방지

    // provider에서 카테고리 데이터를 가져옵니다.
    final marketingOrderState = ref.read(marketingOrderNotifierProvider);
    final categoryList = marketingOrderState.categories ?? [];

    // 선택된 카테고리 모델을 찾습니다.
    final selectedCategory = categoryList.firstWhereOrNull(
      (cat) => cat.name == selectedEnquiry,
    );

    // 선택된 카테고리가 없으면 에러 처리
    if (selectedCategory == null) {
      Utils.showToast(context, "선택한 카테고리가 올바르지 않습니다.", PopupToastType.warning);
      return;
    }

    final marketingOrderRequest = MarketingOrderRequestModel(
      phoneNumber: phone,
      categoryId: selectedCategory.categoryId, // 카테고리 id 전달
      title: title,
      contents: _contents.text,
    );

    try {
      await ref.read(marketingOrderNotifierProvider.notifier).updateMarketingOrder(
            marketingOrderId: int.parse(widget.editId),
            body: marketingOrderRequest,
          );
      loggerNoStack.d("마케팅 수정 성공");
      context.pop('refresh');
    } catch (error) {
      loggerNoStack.e("마케팅 수정 등록 실패: $error");
      Utils.showToast(context, "마케팅 수정 등록에 실패하였습니다, 다시 시도해주세요", PopupToastType.warning);
    }
  }

  @override
  Widget build(BuildContext context) {
    // provider에서 카테고리 데이터를 구독 (null이면 빈 리스트로 처리)
    final marketingOrderState = ref.watch(marketingOrderNotifierProvider);
    final categoryList = marketingOrderState.categories ?? [];
    final selectedCategory = categoryList.firstWhereOrNull(
      (cat) => cat.name == selectedEnquiry,
    );

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "마케팅 오더 요청",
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
                const Gap(17.0),
                // 지점명 - 수정 화면에서는 API에서 받아온 detail.storeName 사용
                Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  marketingOrderState.edit?.storeName ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                // 작성자 - API에서 받아온 detail.writer 사용
                Text("작성자", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  marketingOrderState.edit?.writer ?? "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                // 연락받을 연락처 입력
                Text("연락받을 연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(3.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.phone,
                  hintText: "연락처를 입력해주세요.",
                  controller: _contactController,
                  maxLength: 11,
                  onChange: (String value) {
                    setState(() {
                      phone = value;
                      _updateButtonState();
                    });
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(11),
                  ],
                  textInputAction: TextInputAction.done,
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus();
                  },
                  value: _contactController.text,
                ),
                const Gap(16.0),
                // 요청 구분 선택
                Text("요청 구분", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                InputSelect(
                  type: InputSelectType.contain,
                  selectList:
                      categoryList.map((category) => InputSelectModel(category.name)).toList(),
                  hintText: "필수 선택",
                  popUpTitle: "요청 구분을 선택해주세요.",
                  value: selectedEnquiry, // _initializeFieldsIfNeeded()에서 detail.categoryName으로 세팅됨
                  onPress: (String value) {
                    setState(() {
                      selectedEnquiry = value;
                      _updateButtonState();
                    });
                  },
                ),

                const Gap(16.0),
                // 제목 입력
                Text("제목", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.text,
                  hintText: selectedCategory?.titleHint ?? "제목을 입력해주세요.",
                  controller: _title,
                  maxLength: 50,
                  onChange: (String value) {
                    setState(() {
                      title = value;
                      _updateButtonState();
                    });
                  },
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus();
                  },
                  value: _title.text,
                  showBuildCounting: true,
                  buildCounter: (BuildContext context,
                      {int? currentLength, int? maxLength, bool? isFocused}) {
                    return Transform.translate(
                      offset: const Offset(0, 15),
                      child: Text(
                        "$currentLength/$maxLength",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey600),
                      ),
                    );
                  },
                ),
                const Gap(16.0),
                // 상세 내용 입력
                Text("상세 내용", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                const Gap(5.0),
                SizedBox(
                  height: 250, // 고정 높이 유지
                  child: TextFormField(
                    controller: _contents,
                    keyboardType: TextInputType.multiline,
                    // 부모 Container에 꽉 차도록
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    autocorrect: false,
                    onChanged: _updateTextFormFieldValue,
                    decoration: InputDecoration(
                      hintText: selectedCategory?.contentsHint ?? "상세 내용을 입력해주세요.",
                      hintMaxLines: 8,
                      hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                    ),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white),
                    scrollPadding: const EdgeInsets.all(20.0),
                    cursorColor: white,
                    maxLength: 3000,
                    buildCounter: (BuildContext context,
                        {int? currentLength, int? maxLength, bool? isFocused}) {
                      return Transform.translate(
                        offset: const Offset(16, 0),
                        child: Text(
                          "$currentLength/$maxLength",
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey600),
                        ),
                      );
                    },
                  ),
                ),

                const Gap(22.0),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
          child: ButtonContainer(
            title: "등록하기",
            onPress: () async {
              isButtonDisabled ? null : onSubmit();
            },
            disabled: isButtonDisabled,
          ),
        ),
      ),
    );
  }
}
