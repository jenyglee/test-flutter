import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/input/input.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/sales/repository/staff_detail_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/network/api_router.dart';

final selectedBankProvider = StateProvider<String?>((ref) => null);
final accountProvider = StateProvider<String>((ref) => "");
final nameProvider = StateProvider<String>((ref) => "");

final btnSaveProvider = Provider<bool>((ref) {
  final bankValue = ref.watch(selectedBankProvider);
  final accountValue = ref.watch(accountProvider);
  final nameValue = ref.watch(nameProvider);
  return bankValue != null &&
      bankValue.isNotEmpty &&
      accountValue.isNotEmpty &&
      nameValue.isNotEmpty;
});

class StaffDetailAccountScreen extends ConsumerStatefulWidget {
  final String staffId;

  const StaffDetailAccountScreen({super.key, required this.staffId});

  @override
  _StaffDetailAccountScreen createState() => _StaffDetailAccountScreen();
}

class _StaffDetailAccountScreen extends ConsumerState<StaffDetailAccountScreen> {
  TextEditingController userNameTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    userNameTextController.addListener(() {
      final updatedValue = userNameTextController.text.replaceAll(' ', '');
      ref.read(nameProvider.notifier).state = updatedValue;
      loggerNoStack.i("textController.text : $updatedValue");
    });

    Future.microtask(() {
      ref.read(selectedBankProvider.notifier).state = null;
      ref.read(accountProvider.notifier).state = "";
      ref.read(nameProvider.notifier).state = "";
    });
  }

  @override
  void dispose() {
    userNameTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bankValue = ref.watch(selectedBankProvider);
    final accountValue = ref.watch(accountProvider);
    final nameValue = ref.watch(nameProvider);
    final bool isSaveEnabled = ref.watch(btnSaveProvider);
    List<InputSelectModel> bankItems =
        StaticData.bankList.map((type) => InputSelectModel(type)).toList();

    return Scaffold(
      appBar: Header(
        type: HeaderType.cancel_center_title_save,
        title: "계좌 등록하기",
        onConfirm: isSaveEnabled
            ? () async {
                loggerNoStack.i("저장 버튼 클릭");
                loggerNoStack.i(
                  "은행 : $bankValue, 계좌번호 : $accountValue, 입금자명 : $nameValue, 스태프아이디 : ${widget.staffId}",
                );
                final dio = Dio();
                dio.interceptors.add(CustomInterceptor(storage: storage));
                final repository =
                    StaffSalesDetailRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

                try {
                  final resp = await repository.designerAccountRegister(
                    int.parse(widget.staffId),
                    bankValue!,
                    accountValue,
                    nameValue,
                  );
                  if (resp.code == "S200") {
                    loggerNoStack.i("응답 성공!!!");
                    print(resp.data);
                    context.pop('success');
                  }
                } on DioException catch (e) {
                  print("응답 에러 : ${e.response!.data["message"]}");
                }
              }
            : null,
        disabled: !isSaveEnabled,
        onBack: () async {
          loggerNoStack.w("취소 버튼 클릭");
          ref.read(selectedBankProvider.notifier).state = null;
          ref.read(accountProvider.notifier).state = "";
          ref.read(nameProvider.notifier).state = "";
          loggerNoStack.i(
              "bankValue : $bankValue, accountValue : $accountValue, textUserNameContent : ${userNameTextController.text}");
          Navigator.pop(context);
        },
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Gap(37.0),
            InputSelect(
              type: InputSelectType.contain,
              value: bankValue,
              hintText: "은행을 선택해 주세요.",
              selectList: bankItems,
              onPress: (String value) {
                loggerNoStack.i("은행 변경 : $value");
                ref.read(selectedBankProvider.notifier).state = value;
              },
              isError: false,
            ),
            Gap(8.0),
            Input(
              design: InputDesign.contain,
              hintText: "계좌번호를 입력해 주세요.",
              value: accountValue,
              keyboardType: TextInputType.number,
              onChange: (String value) {
                ref.read(accountProvider.notifier).state = value;
              },
              isError: false,
            ),
            Gap(8.0),
            Input(
              controller: userNameTextController,
              design: InputDesign.contain,
              hintText: "입금자명을 입력해 주세요.",
              value: nameValue,
              onChange: (String value) {
                ref.read(nameProvider.notifier).state = value;
              },
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(
                    r'[a-z|A-Z|0-9|ㄱ-ㅎ|ㅏ-ㅣ|가-힣|ᆞ|ᆢ|ㆍ|ᆢ|ᄀᆞ|ᄂᆞ|ᄃᆞ|ᄅᆞ|ᄆᆞ|ᄇᆞ|ᄉᆞ|ᄋᆞ|ᄌᆞ|ᄎᆞ|ᄏᆞ|ᄐᆞ|ᄑᆞ|ᄒᆞ]'))
              ],
              isError: false,
              errorText: "계좌 정보를 다시 한번 확인해 주세요.",
              isHangle: true,
            ),
            Gap(8.0),
          ],
        ),
      ),
    );
  }
}
