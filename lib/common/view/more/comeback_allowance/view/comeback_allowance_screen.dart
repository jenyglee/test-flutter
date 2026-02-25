import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/info_comp.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/components/popup/photo_select.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/permission_utils.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:plandar/common/view/more/apply_ultra_farm/provider/apply_ultra_farm_provider.dart';
import 'package:plandar/common/view/more/comeback_allowance/provider/comeback_allowance_provider.dart';

class ComebackAllowanceScreen extends ConsumerStatefulWidget {
  const ComebackAllowanceScreen({super.key});

  @override
  ConsumerState<ComebackAllowanceScreen> createState() => _ComebackAllowanceScreenState();
}

class _ComebackAllowanceScreenState extends ConsumerState<ComebackAllowanceScreen> {
  StoreNameModel? userInfo;
  String? selectedBankName;
  String phone = "";
  String accountNumber = "";

  final ImagePicker _picker = ImagePicker();
  File? _idCardImage;
  File? _bankbookImage;
  File? _smsImage;

  bool _idCardImageLoading = false;
  bool _bankbookImageLoading = false;
  bool _smsImageLoading = false;

  bool isButtonDisabled = true;
  bool _isBottomSheetOpen = false;

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _updateButtonState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.wait([_fetchUserData()]);
    });
  }

  Future<StoreNameModel?> _fetchUserData() async {
    final userInfo = await ref.read(applyUltraFarmProvider.notifier).getUserInfo();

    setState(() {
      this.userInfo = userInfo;
      _phoneController.text = userInfo?.phoneNumber ?? "";
      phone = userInfo?.phoneNumber ?? "";
    });
    return null;
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _accountNumberController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      isButtonDisabled = phone.isEmpty ||
          selectedBankName == null ||
          accountNumber.isEmpty ||
          _idCardImage == null ||
          _bankbookImage == null ||
          _smsImage == null;
    });
  }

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

  Future<void> _takePhoto(String imageType) async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        setState(() {
          if (imageType == 'idCard') {
            _idCardImageLoading = true;
          } else if (imageType == 'bankbook') {
            _bankbookImageLoading = true;
          } else if (imageType == 'sms') {
            _smsImageLoading = true;
          }
        });

        // 이미지 파일 로드
        final imageFile = File(photo.path);

        setState(() {
          if (imageType == 'idCard') {
            _idCardImage = imageFile;
            _idCardImageLoading = false;
          } else if (imageType == 'bankbook') {
            _bankbookImage = imageFile;
            _bankbookImageLoading = false;
          } else if (imageType == 'sms') {
            _smsImage = imageFile;
            _smsImageLoading = false;
          }
          _updateButtonState();
        });

        // build 완료 후 포커스 제거
        WidgetsBinding.instance.addPostFrameCallback((_) {
          FocusScope.of(context).unfocus();
        });
      }
    } catch (e) {
      loggerNoStack.e('사진 촬영 에러: $e');
      setState(() {
        if (imageType == 'idCard') {
          _idCardImageLoading = false;
        } else if (imageType == 'bankbook') {
          _bankbookImageLoading = false;
        } else if (imageType == 'sms') {
          _smsImageLoading = false;
        }
      });
      cameraPermissionCheck();
    }
  }

  Future<void> _pickFromGallery(String imageType) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          if (imageType == 'idCard') {
            _idCardImageLoading = true;
          } else if (imageType == 'bankbook') {
            _bankbookImageLoading = true;
          } else if (imageType == 'sms') {
            _smsImageLoading = true;
          }
        });

        // 이미지 파일 로드
        final imageFile = File(image.path);

        setState(() {
          if (imageType == 'idCard') {
            _idCardImage = imageFile;
            _idCardImageLoading = false;
          } else if (imageType == 'bankbook') {
            _bankbookImage = imageFile;
            _bankbookImageLoading = false;
          } else if (imageType == 'sms') {
            _smsImage = imageFile;
            _smsImageLoading = false;
          }
          _updateButtonState();
        });

        // build 완료 후 포커스 제거
        WidgetsBinding.instance.addPostFrameCallback((_) {
          FocusScope.of(context).unfocus();
        });
      }
    } catch (e) {
      loggerNoStack.e('갤러리 선택 에러: $e');
      setState(() {
        if (imageType == 'idCard') {
          _idCardImageLoading = false;
        } else if (imageType == 'bankbook') {
          _bankbookImageLoading = false;
        } else if (imageType == 'sms') {
          _smsImageLoading = false;
        }
      });
    }
  }

  Future<void> _showPhotoSelectBottomSheet(String imageType) async {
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
              await _takePhoto(imageType);
            } else if (value == "사진 불러오기") {
              await _pickFromGallery(imageType);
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
      await ref.read(comebackAllowanceRepositoryProvider.notifier).requestComebackAllowance(
            context: context,
            phoneNumber: phone,
            bankName: selectedBankName!,
            accountHolder: userInfo?.name ?? "",
            accountNumber: accountNumber,
            idCardImage: _idCardImage!,
            bankbookImage: _bankbookImage!,
            messageImage: _smsImage!,
          );

      FocusScope.of(context).unfocus();
    } catch (e) {
      loggerNoStack.e("컴백 수당 신청 실패: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final comebackAllowanceState = ref.watch(comebackAllowanceRepositoryProvider);

    return Stack(
      children: [
        Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "컴백수당 신청",
            onBack: () async {
              context.pop();
            },
          ),
          body: SafeArea(
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                const Gap(14.0),
                const InfoComp(contents: "수당 신청 확인 후 익월 20일에 지급됩니다. (3.3% 공제)"),
                const Gap(8.0),
                const InfoComp(
                  contents: "컴백 페이 수당자는 이전 근속 기간을 본사 매뉴얼에 준하여, 인정됩니다.",
                ),
                const Gap(8.0),
                const InfoComp(
                  contents: "수당 지급을 위해 수집한 정보는 지급 처리 목적에 한하여사용되며, 그 외의 용도로는 사용되지 않습니다.",
                ),
                const Gap(13.0),
                IntrinsicHeight(
                  child: OverflowBox(
                    maxWidth: MediaQuery.of(context).size.width,
                    child: Container(height: 12.0, color: backColor2),
                  ),
                ),
                const Gap(17.0),
                Text("신청 대상", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Text(
                  userInfo != null ? "${userInfo!.name} (${userInfo!.stylistName})" : "",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey400),
                ),
                const Gap(16.0),
                Text("연락처", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.phone,
                  hintText: "연락처를 입력해주세요.",
                  controller: _phoneController,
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
                  value: _phoneController.text,
                ),
                const Gap(16.0),
                Text("계좌 번호", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(5.0),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: InputSelect(
                        type: InputSelectType.contain,
                        selectList: StaticData.bankList.map((e) => InputSelectModel(e)).toList(),
                        hintText: "은행선택",
                        value: selectedBankName,
                        onPress: (String value) {
                          setState(() {
                            selectedBankName = value;
                            _updateButtonState();
                          });
                        },
                      ),
                    ),
                    const Gap(8.0),
                    Expanded(
                      flex: 1,
                      child: Input(
                        design: InputDesign.contain,
                        hintText: "예금주명",
                        value: userInfo?.name ?? "",
                        enabled: false,
                        onChange: (value) {},
                      ),
                    ),
                  ],
                ),
                const Gap(8.0),
                Input(
                  design: InputDesign.contain,
                  keyboardType: TextInputType.number,
                  hintText: "계좌번호를 입력해주세요.",
                  controller: _accountNumberController,
                  maxLength: 20,
                  onChange: (String value) {
                    setState(() {
                      accountNumber = value;
                      _updateButtonState();
                    });
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  textInputAction: TextInputAction.done,
                  onSubmitted: (value) {
                    FocusScope.of(context).unfocus();
                  },
                  value: _accountNumberController.text,
                ),
                const Gap(16.0),
                Text("서류 첨부", style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white)),
                const Gap(12.0),

                // 신분증 사본
                _buildDocumentUploadRow(
                  label: "신분증 사본",
                  image: _idCardImage,
                  onUploadPressed: () => _showPhotoSelectBottomSheet('idCard'),
                  isLoading: _idCardImageLoading,
                  imageType: 'idCard',
                ),
                const Gap(12.0),

                // 통장 사본
                _buildDocumentUploadRow(
                  label: "통장 사본",
                  image: _bankbookImage,
                  onUploadPressed: () => _showPhotoSelectBottomSheet('bankbook'),
                  isLoading: _bankbookImageLoading,
                  imageType: 'bankbook',
                ),
                const Gap(12.0),

                // 문자 수신 확인
                _buildDocumentUploadRow(
                  label: "문자 수신 화면",
                  image: _smsImage,
                  onUploadPressed: () => _showPhotoSelectBottomSheet('sms'),
                  isLoading: _smsImageLoading,
                  imageType: 'sms',
                ),
                    const Gap(25.0),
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

        // 로딩 오버레이
        if (comebackAllowanceState.isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDocumentUploadRow({
    required String label,
    required File? image,
    required VoidCallback onUploadPressed,
    required bool isLoading,
    required String imageType,
  }) {
    final bool isActive = image != null;

    return Row(
      children: [
        SvgPicture.asset(
          'assets/icons/dark/check_${isActive ? "active" : "inactive"}.svg',
          semanticsLabel: "체크",
          colorFilter: ColorFilter.mode(isActive ? blue500 : grey600, BlendMode.srcIn),
        ),
        const Gap(8.0),
        Expanded(
          child: Text(
            label,
            style: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body4,
              isActive ? white : grey600,
            ),
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            GestureDetector(
              onTap: isLoading
                  ? null
                  : image != null
                      ? () {
                          setState(() {
                            if (imageType == 'idCard') {
                              _idCardImage = null;
                            } else if (imageType == 'bankbook') {
                              _bankbookImage = null;
                            } else if (imageType == 'sms') {
                              _smsImage = null;
                            }
                            _updateButtonState();
                          });
                          // build 완료 후 포커스 제거
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            FocusScope.of(context).unfocus();
                          });
                        }
                      : onUploadPressed,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(color: grey600, width: 0.5),
                  borderRadius: BorderRadius.circular(6.0),
                  image: image != null && !isLoading
                      ? DecorationImage(
                          image: FileImage(image),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: isLoading
                    ? const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      )
                    : image == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/icons/dark/file_attach_photo.svg',
                                width: 20,
                                height: 20,
                                colorFilter: ColorFilter.mode(grey600, BlendMode.srcIn),
                              ),
                              const Gap(3.0),
                              Text(
                                '파일 첨부',
                                style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.body7,
                                  grey600,
                                ),
                              ),
                            ],
                          )
                        : null,
              ),
            ),
            if (image != null && !isLoading)
              Positioned(
                top: -8,
                right: -8,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      if (imageType == 'idCard') {
                        _idCardImage = null;
                      } else if (imageType == 'bankbook') {
                        _bankbookImage = null;
                      } else if (imageType == 'sms') {
                        _smsImage = null;
                      }
                      _updateButtonState();
                    });
                    // build 완료 후 포커스 제거
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).unfocus();
                    });
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    color: Colors.transparent,
                    alignment: Alignment.topRight,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: pink300,
                        shape: BoxShape.circle,
                        border: Border.all(color: pink300, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
