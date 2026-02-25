import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';

final inputProvider = StateProvider<String>((ref) => "");

class MoreMyInfoStylistScreen extends ConsumerStatefulWidget {
  final String stylistName;
  const MoreMyInfoStylistScreen({
    super.key,
    required this.stylistName,
  });

  @override
  ConsumerState<MoreMyInfoStylistScreen> createState() => _MoreMyInfoStylistScreen();
}

class _MoreMyInfoStylistScreen extends ConsumerState<MoreMyInfoStylistScreen> {
  late TextEditingController textController;
  String textContent = "";

  @override
  void initState() {
    super.initState();
    loggerNoStack.i("스타일리스트 이름 : ${widget.stylistName}");

    textController = TextEditingController(text: widget.stylistName);
    textContent = widget.stylistName; // Initialize textContent with the initial value

    textController.addListener(() {
      final updatedValue = textController.text.replaceAll(' ', '');
      setState(() {
        textContent = updatedValue;
      });
      loggerNoStack.i("textController.text : $updatedValue");
    });
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nicknameValue = ref.watch(inputProvider);

    void onConfirm() async {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        loggerNoStack.f("닉네임 수정 버튼 클릭 : $nicknameValue");
        final response = await repository.nickNameRegister({
          "nickname": textContent,
        });
        print("response.data : ${response.code}");
        if (response.code == "S200") {
          context.pop("success");
        }
      } on DioException catch (e) {
        print("닉네임 수정 에러 ${e.response!.data["message"]}");
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.cancel_center_title_save,
        title: "스타일리스트명 수정하기",
        onBack: () {
          loggerNoStack.i("클릭시 닉네임 값 : $nicknameValue");
          context.pop();
        },
        onConfirm: onConfirm,
        disabled: textContent.isEmpty || textContent == widget.stylistName,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(37.0),
            Input(
              value: textContent,
              design: InputDesign.contain,
              controller: textController,
              hintText: "스타일리스트명을 입력해 주세요.",
              inputFormatters: [
                LengthLimitingTextInputFormatter(30),
              ],
              onChange: (String value) {
                final updatedValue = value.replaceAll(' ', '');
                setState(() {
                  textContent = updatedValue;
                });
                loggerNoStack.i("여기 데이터가 입력되는걸로 보이는건가? : $updatedValue");
              },
            ),
            Gap(9.0),
            Text(
              "스타일리스트명을 입력해 주세요.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
            ),
          ],
        ),
      ),
    );
  }
}
