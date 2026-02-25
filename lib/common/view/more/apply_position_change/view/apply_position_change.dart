import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_photo_upload.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/components/popup/photo_select.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/permission_utils.dart';
import 'package:plandar/common/view/more/apply_position_change/provider/apply_position_change_provider.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/provider/apply_top_designer_provider.dart';

// 신청 타입 라디오 버튼 데이터
List<RadioModel> applicationTypes = [
  RadioModel(1, "탑 큐레이터"),
  RadioModel(2, "마스터 큐레이터"),
  RadioModel(3, "탑 마스터 큐레이터"),
];

class ApplyPositionChangeScreen extends ConsumerStatefulWidget {
  const ApplyPositionChangeScreen({super.key});

  @override
  ConsumerState<ApplyPositionChangeScreen> createState() => _ApplyPositionChangeScreenState();
}

class _ApplyPositionChangeScreenState extends ConsumerState<ApplyPositionChangeScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _isBottomSheetOpen = false;
  File? _selectedImage;
  String? selectedEnquiry;
  bool isButtonDisabled = true;
  int isHeadManager = 0;

  String? selectedPosition; // 가격표
  int? selectedApplicationType; // 신청 타입 (라디오 버튼 ID)
  String? promotionTargetMemberId; // 타겟멤버아이디
  bool longTermDesignerTitle = false; // 장기 위촉자 타이틀 신청

  String? storeName; // 지점명
  AsyncValue<List<DesignersResponse?>> designerList = const AsyncValue.loading(); // 디자이너 리스트

  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _updateButtonState();

    Future.delayed(Duration.zero, () {
      _fetchData();
    });
  }

  // Fetch data using getMyStoreName and getDesignerList methods
  Future<void> _fetchData() async {
    final storeName = await ref.read(applyTopDesignerProvider.notifier).getMyStoreName();
    setState(() {
      this.storeName = storeName;
    });

    final designerListResult = await ref.read(applyTopDesignerProvider.notifier).getDesignerList();
    setState(() {
      designerList = AsyncValue.data(designerListResult);
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      // 버튼 상태 업데이트 로직 (필요시 활성화)
      isButtonDisabled = selectedPosition == null ||
          selectedApplicationType == null ||
          promotionTargetMemberId == null ||
          _selectedImage == null;
    });
  }

  // 신청 타입별 서브타이틀 반환
  String _getApplicationTypeSubtitle(int id) {
    switch (id) {
      case 1: // 탑 큐레이터
        return "매출 7,000,000원 이상 / 월 3회 달성";
      case 2: // 마스터 큐레이터
        return "매출 9,000,000원 이상 / 월 3회 달성";
      case 3: // 탑 마스터 큐레이터
        return "매출 12,000,000원 이상 / 월 3회 달성";
      default:
        return "";
    }
  }

  // 이부분 추후에 모듈 합쳐야한다 통합코드로 변경 필요
  Future<void> cameraPermissionCheck() async {
    final isPermission = await PermissionUtils.permissionCameraCheck();
    if (!isPermission) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return PopupBasic(
            content: '카메라 권한을 허용해주세요.',
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
              Navigator.pop(context);
              AppSettings.openAppSettings(type: AppSettingsType.settings);
            },
          );
        },
      );
    }
  }

  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        setState(() {
          _selectedImage = File(photo.path);
          _updateButtonState();
        });
        // await _uploadImage(_selectedImage!); // 업로드 기능 추가 시 사용
      }
    } catch (e) {
      print('사진 촬영 에러: $e');
      cameraPermissionCheck();
      // 에러 처리 로직 추가
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _updateButtonState();
        });
        // await _uploadImage(_selectedImage!); // 업로드 기능 추가 시 사용
      }
    } catch (e) {
      print('갤러리 선택 에러: $e');
      // 에러 처리 로직 추가
    }
  }

  // 이미지 제거 메서드
  void _removeImage() {
    setState(() {
      _selectedImage = null;
      _updateButtonState();
    });
  }

  Future<void> _showPhotoSelectBottomSheet() async {
    setState(() {
      _isBottomSheetOpen = true;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      builder: (BuildContext context) {
        return PhotoSelectBottomSheet(
          title: '사진 등록방법 선택',
          onPress: (String value) async {
            Navigator.pop(context);
            setState(() {
              _isBottomSheetOpen = false;
            });
            if (value == "사진촬영") {
              await _takePhoto();
            } else if (value == "사진 불러오기") {
              await _pickFromGallery();
            }
          },
        );
      },
    ).whenComplete(() {
      setState(() {
        _isBottomSheetOpen = false;
      });
    });
  }

  Future<void> onSubmit() async {
    try {
      // 가격표 타입 매핑 (selectedPosition → priceTableType)
      final String? priceTableType = StaticData.priceTableTypeMap[selectedPosition!];

      // 신청 타입 ID를 priceType으로 매핑
      String? priceType;
      switch (selectedApplicationType) {
        case 1: // 탑 큐레이터
          priceType = "TOP_CURATOR";
          break;
        case 2: // 마스터 큐레이터
          priceType = "MASTER_CURATOR";
          break;
        case 3: // 탑 마스터 큐레이터
          priceType = "TOP_MASTER_CURATOR";
          break;
      }

      await ref.read(applyPositionChangeProvider.notifier).requestTopDesignerPromotion(
            context: context,
            promotionTargetMemberId: int.parse(promotionTargetMemberId!),
            priceTableType: priceTableType!,
            priceType: priceType!,
            imageFile: _selectedImage!.path,
            longTermDesignerTitle: longTermDesignerTitle,
          );
    } catch (e) {
      loggerNoStack.e("방문 요청 실패: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final positionChangeState = ref.watch(applyPositionChangeProvider);

    // 가격표 목록
    List<String> availablePositions = List.from(StaticData.enquiryPositionChange);

    return Stack(
      children: [
        Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "타이틀 신청",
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
                    const InfoComp(contents: "요금 인상은 성인 커트 요금만 해당됩니다."),
                    Gap(13.0),
                    const InfoComp(contents: "커트 가격 인상 시 매출 하락의 원인이 될 수 있으므로 심도 있게 고려하여 주시기 바랍니다."),
                    Gap(13.0),
                    const InfoComp(
                        contents: "요금 인상 시에는 반드시 본사 승인을 받아야 가능합니다. (문의사항 : 휴이엠 본사 010-5329-2524)"),
                    Gap(13.0),
                    const InfoComp(
                      contents: "기준 매출 자세한 내용 확인 후 신청바랍니다.",
                      categoryId: "1823",
                      categoryName: "듀티 테이블",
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
                    Text("지점명",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                    Gap(5.0),
                    storeName != null
                        ? Text(
                      storeName!,
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                    )
                        : const SizedBox.shrink(),
                    const Gap(22.0),

                    Text("승급 대상",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                    Gap(5.0),
                    InputSelect(
                      type: InputSelectType.contain,
                      selectList: designerList.when(
                        data: (data) {
                          // designers 리스트에서 name을 추출하여 InputSelectModel 리스트로 변환
                          return data.map((e) => InputSelectModel(e!.name)).toList();
                        },
                        loading: () => [],
                        error: (error, stack) => [],
                      ),
                      hintText: "승급 대상을 선택해주세요.",
                      value: selectedEnquiry,
                      onPress: (String value) {
                        setState(() {
                          selectedEnquiry = value;
                          _updateButtonState();

                          // 선택된 이름에 해당하는 디자이너를 찾아 promotionTargetMemberId를 출력
                          final selectedDesigner = designerList.when(
                            data: (data) {
                              // 선택된 이름과 일치하는 디자이너를 찾는다.
                              return data.firstWhere((e) => e?.name == value, orElse: () => null);
                            },
                            loading: () => null,
                            error: (error, stack) => null,
                          );

                          if (selectedDesigner != null) {
                            // 로그로 디자이너의 id를 출력
                            promotionTargetMemberId = "${selectedDesigner.promotionTargetMemberId}";
                            print(
                                "Selected Designer ID: ${selectedDesigner.promotionTargetMemberId}");
                          } else {
                            print("No designer selected or error occurred.");
                          }
                          _updateButtonState();
                        });
                      },
                    ),
                    Gap(22.0),

                    Text(
                      "프로필 사진 첨부",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white),
                    ),
                    const Gap(5.0),
                    ButtonPhotoUpload(
                      onTap: _selectedImage == null ? _showPhotoSelectBottomSheet : _removeImage,
                      onRemove: _selectedImage != null ? _removeImage : null,
                      image: _selectedImage != null ? FileImage(_selectedImage!) : null,
                    ),

                    const Gap(22.0),
                    Text("가격표", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                    Gap(5.0),
                    InputSelect(
                      type: InputSelectType.contain,
                      selectList: availablePositions.map((e) => InputSelectModel(e)).toList(),
                      hintText: "매장에서 적용 중인 가격 타입을 선택해주세요.",
                      value: selectedPosition,
                      onPress: (String value) {
                        setState(() {
                          selectedPosition = value;
                          _updateButtonState();
                        });
                      },
                    ),
                    const Gap(20.0),

                    // 장기 위촉자 타이틀 신청 체크박스
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          longTermDesignerTitle = !longTermDesignerTitle;
                        });
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder<ThemeMode>(
                            valueListenable: CustomThemeMode.themeMode,
                            builder: (context, mode, child) {
                              return Semantics(
                                label: "장기 위촉자 타이틀 신청 체크박스",
                                child: SvgPicture.asset(
                                  'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_l_${longTermDesignerTitle ? "active" : "inactive"}.svg',
                                ),
                              );
                            },
                          ),
                          const Gap(8.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Text(
                                    "장기 위촉자 타이틀 신청",
                                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey100),
                                  ),
                                ),
                                const Gap(4.0),
                                Text(
                                  "큐레이터 3년 위촉 시 → 탑 큐레이터",
                                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey400),
                                ),
                                const Gap(1.0),
                                Text(
                                  "큐레이터 5년 위촉 시 → 마스터 큐레이터",
                                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey400),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Gap(25.0),

                    // 신청 타입
                    Text("신청 타입", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5)),
                    const Gap(12.0),

                    // 라디오 버튼 리스트
                    ...applicationTypes.map(
                      (e) => Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedApplicationType = e.id;
                                _updateButtonState();
                              });
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // 라디오 버튼
                                ValueListenableBuilder<ThemeMode>(
                                  valueListenable: CustomThemeMode.themeMode,
                                  builder: (context, mode, child) {
                                    return Semantics(
                                      label: "라디오 버튼",
                                      child: SvgPicture.asset(
                                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/radio_${e.id == selectedApplicationType ? "active" : "inactive"}.svg',
                                      ),
                                    );
                                  },
                                ),
                                const Gap(8.0),
                                // 타이틀과 서브타이틀
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        e.label,
                                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey100),
                                      ),
                                      const Gap(1.0),
                                      Text(
                                        _getApplicationTypeSubtitle(e.id),
                                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey400),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (e.id != applicationTypes.last.id) const Gap(12.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
              child: ButtonContainer(
                title: "신청하기",
                onPress: () async {
                  if (!isButtonDisabled) {
                    onSubmit();
                  }
                },
                disabled: isButtonDisabled,
              ),
            ),
          ),
        ),

        // 로딩 오버레이 (Stack의 두 번째 자식)
        if (positionChangeState.isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.black54, // 반투명 배경
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }
}
