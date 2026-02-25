import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/radio_custom_model.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/style/text_style.dart';

final dio = Dio();
final radioProvider = StateProvider<int?>((ref) => null); // 초기값을 null로 설정
final buttonEnabledProvider = StateProvider<bool>((ref) => false);

List<RadioModel> radios = [
  RadioModel(1, "남성"),
  RadioModel(2, "여성"),
  RadioModel(3, "기타"),
];

class MoreMyInfoGenderScreen extends ConsumerStatefulWidget {
  const MoreMyInfoGenderScreen({super.key});

  @override
  ConsumerState<MoreMyInfoGenderScreen> createState() => _MoreMyInfoGenderScreen();
}

class _MoreMyInfoGenderScreen extends ConsumerState<MoreMyInfoGenderScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() => ref.read(radioProvider.notifier).state = null); // 초기값을 남자로 설정
    Future.microtask(() => ref.read(buttonEnabledProvider.notifier).state = false);
  }

  @override
  Widget build(BuildContext context) {
    final genderSelected = ref.watch(radioProvider);
    final buttonEnabled = ref.watch(buttonEnabledProvider);

    Future<void> onConfirm() async {
      print("confirm 클릭됨");
      print("genderSelected : $genderSelected");
      String? selectedGender;
      switch (genderSelected) {
        case 1:
          selectedGender = 'MALE';
          break;
        case 2:
          selectedGender = 'FEMALE';
          break;
        case 3:
          selectedGender = 'ETC';
          break;
        default:
          selectedGender = null;
      }
      print("selectedLabel : $selectedGender");
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        final response = await repository.updateMyGender(gender: selectedGender ?? "");
        print("response.data : ${response.code}");
        if (response.code == "S200") {
          context.pop();
        }
      } on DioException catch (e) {
        print("성별 수정 에러 ${e.response!.data["message"]}");
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.cancel_center_title_save,
        title: "성별 수정하기",
        onConfirm: buttonEnabled ? onConfirm : null, // 저장 버튼 활성화 조건
        onBack: () {
          context.pop();
        },
        disabled: !buttonEnabled, // 저장 버튼 비활성화 여부
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(37.0),
            Row(
              children: radios
                  .map((e) => RadioCustom(
                        id: e.id,
                        label: e.label,
                        onSelect: (int id) {
                          ref.read(radioProvider.notifier).state = id;
                          ref.read(buttonEnabledProvider.notifier).state =
                              true; // 라디오 버튼 클릭 시 저장 버튼 활성화
                        },
                        selected: e.id == genderSelected,
                      ))
                  .toList(),
            ),
            Gap(13.0),
            Text(
              "성별을 선택해 주세요.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
            ),
          ],
        ),
      ),
    );
  }
}
