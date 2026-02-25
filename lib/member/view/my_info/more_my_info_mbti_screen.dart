import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/provider/mbti_provider.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';

class MoreMyInfoMbtiScreen extends ConsumerStatefulWidget {
  final String mbti;

  const MoreMyInfoMbtiScreen({
    super.key,
    required this.mbti,
  });

  @override
  ConsumerState<MoreMyInfoMbtiScreen> createState() => _MoreMyInfoMbtiScreen();
}

class _MoreMyInfoMbtiScreen extends ConsumerState<MoreMyInfoMbtiScreen> {
  String currentMbti = "";
  String selectedMbti = "";

  @override
  void initState() {
    super.initState();
    this.currentMbti = widget.mbti;
    this.selectedMbti = widget.mbti;
  }

  @override
  Widget build(BuildContext context) {
    void onConfirm() async {
      try {
        await ref.read(memberRepositoryProvider).updateMyMbti(
              mbti: selectedMbti.toString() == "선택안함" ? "NONE" : selectedMbti.toString(),
            );

        context.pop("success");
      } on DioException catch (e) {
        print("MBTI 수정 에러 ${e.response!.data["message"]}");
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.cancel_center_title_save,
        title: "MBTI 수정하기",
        disabled: currentMbti == selectedMbti,
        onConfirm: onConfirm,
        onBack: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(37.0),
            InputSelect(
              type: InputSelectType.contain,
              hintText: "MBTI를 선택해주세요.",
              value: selectedMbti == "NONE" ? "선택안함" : selectedMbti,
              selectList: StaticData.mbtiList.map((e) => InputSelectModel(e)).toList(),
              onPress: (String value) {
                setState(() {
                  selectedMbti = value;
                });
              },
            ),
            Gap(9.0),
            Text(
              "MBTI를 선택해 주세요.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
            )
          ],
        ),
      ),
    );
  }
}
