import 'dart:io';

import 'package:collection/collection.dart'; // firstWhereOrNull 사용을 위해 추가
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
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_resort/provider/apply_resort_provider.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_provider.dart';
import 'package:plandar/common/view/more/marketing_order/provider/marketing_order_provider.dart';

import '../../../../components/popup/popup_toast.dart' as Utils;
import '../../../../components/popup/popup_yesno.dart';
import '../model/marketing_order_request_model.dart';

class MarketingOrderWrite extends ConsumerStatefulWidget {
  const MarketingOrderWrite({super.key});

  @override
  ConsumerState<MarketingOrderWrite> createState() => _MarketingOrderWriteState();
}

class _MarketingOrderWriteState extends ConsumerState<MarketingOrderWrite> {
  StoreNameModel? userInfo; // 유저정보 모델
  String? selectedEnquiry;
  String selectedResortRoomType = "";
  String resortUserName = "";
  String phone = "";
  String title = "";
  DateTime? date; // nullable로 변경하여 초기 선택 없음
  String? selectedVisitor;
  bool _isSubmitted = false;

  bool isButtonDisabled = true; // 등록 버튼 활성화 여부
  String _textFormFieldValue = "";
  final FocusNode _titleFocusNode = FocusNode();

  final TextEditingController _contactController = TextEditingController(); // 연락처 컨트롤러
  final TextEditingController _title = TextEditingController(); // 제목 컨트롤러
  final TextEditingController _contents = TextEditingController(); // 상세내용 컨트롤러

  int numberOfPeople = 1; // 인원 수 상태 변수

  @override
  void initState() {
    super.initState();

    // API로 카테고리 데이터를 받아오기
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(marketingOrderNotifierProvider.notifier).fetchMarketingOrderCategories();
      final categories = ref.read(marketingOrderNotifierProvider).categories;
      loggerNoStack.d("카테고리 데이터: $categories");
    });

    // 사용자 데이터 호출
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([_fetchUserData()]);
    });
    _updateButtonState(); // 초기 등록 버튼 상태 업데이트
  }

  Future<StoreNameModel?> _fetchUserData() async {
    final userInfo = await ref.read(applyUltraFarmProvider.notifier).getUserInfo();
    setState(() {
      this.userInfo = userInfo;
      _contactController.text = userInfo?.phoneNumber ?? "";
      phone = userInfo.phoneNumber ?? ""; // phone 변수도 업데이트
    });
    return null;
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
    _titleFocusNode.dispose();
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

    // MarketingOrderRequestModel에 필요한 데이터 할당
    final marketingOrderRequest = MarketingOrderRequestModel(
      phoneNumber: phone,
      categoryId: selectedCategory.categoryId, // 이름이 아닌 선택한 카테고리의 id 값 전달
      title: title,
      contents: _contents.text,
      // 필요 시 추가 필드 설정
    );

    try {
      await ref
          .read(marketingOrderNotifierProvider.notifier)
          .createMarketingOrder(body: marketingOrderRequest);
      loggerNoStack.d("마케팅 오더 등록 성공");
      setState(() {
        _isSubmitted = true; // 제출 완료로 표시
      });

      // 등록 성공 후 이전 화면으로 이동 (결과 값 'success' 전달)
      context.pop('success');
    } catch (error) {
      loggerNoStack.e("마케팅 오더 등록 실패: $error");
      // Utils.showToast(context, "마케팅 오더 등록에 실패하였습니다, 다시 시도해주세요", PopupToastType.warning);
    }
  }

  @override
  Widget build(BuildContext context) {
    // provider에서 카테고리 데이터를 구독 (null이면 빈 리스트로 처리)
    final marketingOrderState = ref.watch(marketingOrderNotifierProvider);
    final categoryList = marketingOrderState.categories ?? [];
    // 선택된 카테고리 모델을 찾기
    final selectedCategory = categoryList.firstWhereOrNull(
      (cat) => cat.name == selectedEnquiry,
    );

    bool _isDialogOpen = false;

    return WillPopScope(
      onWillPop: () async {
        // 안드로이드에서만 다이얼로그를 띄우고, 입력값이 있는 경우에만 처리
        if (Platform.isAndroid &&
            !_isSubmitted &&
            (phone.isNotEmpty || title.isNotEmpty || _contents.text.isNotEmpty)) {
          // 다이얼로그를 띄우고, 결과(true: "예", false: "아니오")를 기다립니다.
          bool? shouldPop = await showDialog<bool>(
            context: context,
            builder: (BuildContext dialogContext) {
              return PopupYesNo(
                title: "작성중인 게시글이 있습니다.",
                content: "작성중인 내용이 저장되지 않습니다.\n작성을 취소하시겠습니까?",
                actions: [
                  ButtonYesOrNo(
                    title: "예",
                    onPress: () async {
                      Navigator.of(dialogContext).pop(true);
                    },
                  ),
                  ButtonYesOrNo(
                    title: "아니오",
                    onPress: () async {
                      Navigator.of(dialogContext).pop(false);
                    },
                  ),
                ],
              );
            },
          );
          // 다이얼로그 결과에 따라 pop 여부를 결정
          return shouldPop ?? false;
        } else {
          return true;
        }
      },
      child: Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "마케팅 오더 요청",
          onBack: () async {
            if (phone.isNotEmpty || title.isNotEmpty || _contents.text.isNotEmpty) {
              if (!_isDialogOpen) {
                _isDialogOpen = true;
                final parentContext = context;
                showDialog(
                  context: context,
                  useRootNavigator: true,
                  builder: (BuildContext dialogContext) {
                    return PopupYesNo(
                      title: "작성중인 게시글이 있습니다.",
                      content: "작성중인 내용이 저장되지 않습니다.\n작성을 취소하시겠습니까?",
                      actions: [
                        ButtonYesOrNo(
                          title: "예",
                          onPress: () async {
                            context.pop();
                            await Future.delayed(const Duration(milliseconds: 300)); // 300ms 딜레이
                            context.pop();
                          },
                        ),
                        ButtonYesOrNo(
                          title: "아니오",
                          onPress: () async {
                            Navigator.of(dialogContext, rootNavigator: true).pop();
                          },
                        ),
                      ],
                    );
                  },
                ).then((_) {
                  _isDialogOpen = false;
                });
              }
            } else {
              context.pop();
            }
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
                  Text("지점명", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                  const Gap(5.0),
                  Text(
                    userInfo?.storeName ?? "",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                  ),
                  const Gap(16.0),
                  Text("작성자", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                  const Gap(5.0),
                  Text(
                    "${userInfo?.name} (${userInfo?.stylistName})" ?? "",
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                  ),
                  const Gap(16.0),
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
                  // 요청 구분 (카테고리 선택) 위젯
                  Text("요청 구분", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                  const Gap(5.0),
                  InputSelect(
                    type: InputSelectType.contain,
                    selectList:
                        categoryList.map((category) => InputSelectModel(category.name)).toList(),
                    hintText: "필수 선택",
                    popUpTitle: "요청 구분을 선택해주세요.",
                    value: selectedEnquiry,
                    onPress: (String value) {
                      setState(() {
                        selectedEnquiry = value;
                        final currentSelectedCategory = categoryList.firstWhereOrNull(
                          (cat) => cat.name == value,
                        );
                        // 텍스트 필드에 기본 데이터가 없을 경우 선택된 카테고리의 contentsHint 값 할당
                        if (currentSelectedCategory != null) {
                          _contents.text = currentSelectedCategory.contentsHint ?? "";
                        }
                        _updateButtonState();
                      });
                      FocusScope.of(context).requestFocus(_titleFocusNode);
                    },
                  ),
                  const Gap(16.0),
                  // 제목 입력 필드 - 선택된 카테고리에 따라 힌트 변경
                  Text("제목", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                  Input(
                    focusNode: _titleFocusNode,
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
                  // 상세 내용 입력 필드 - 선택된 카테고리의 contentsHint 사용
                  Text("상세 내용", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                  const Gap(5.0),
                  Container(
                    height: 370,
                    child: TextFormField(
                      controller: _contents,
                      maxLines: null,
                      minLines: 16,
                      autocorrect: false,
                      onChanged: _updateTextFormFieldValue,
                      decoration: InputDecoration(
                        hintText: "상세 내용을 입력해주세요.",
                        hintMaxLines: 16,
                        hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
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
      ),
    );
  }
}
