import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/terms/model/signup_terms_model.dart';
import 'package:plandar/terms/view/signup_terms_screen.dart'; // allCheckedProvider, checkboxStateManagerProvider, dataProvider 등 포함
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/popup/popup_wrap.dart';
import 'package:plandar/common/const/custom_theme.dart'; // CustomThemeMode.themeMode
import 'package:plandar/common/const/colors.dart';

import '../../../../common/style/text_style.dart';

class SignupTermsSection extends ConsumerWidget {
  const SignupTermsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allChecked = ref.watch(allCheckedProvider);
    final checkboxStateManager = ref.watch(checkboxStateManagerProvider);
    final AsyncValue<List<SignUpTermsModel>> dataProviderValue = ref.watch(dataProvider);

    if (dataProviderValue is AsyncLoading) {
      return const Center(child: LoadingRotate());
    } else if (dataProviderValue is AsyncError) {
      return Text('오류 발생: ${dataProviderValue.error}');
    } else if (dataProviderValue is AsyncData<List<SignUpTermsModel>>) {
      final List<SignUpTermsModel>? checkList = dataProviderValue.value;
      if (checkList == null) {
        return const LoadingRotate();
      }

      void toggleCheckAll(bool isChecked) {
        if (isChecked) {
          ref.read(allCheckedProvider.notifier).state = true;
          final termsIds = checkList.map((e) => e.termsId).toList();
          ref.read(checkboxStateManagerProvider.notifier).addAll(termsIds);
        } else {
          ref.read(allCheckedProvider.notifier).state = false;
          ref.read(checkboxStateManagerProvider.notifier).clear();
        }
      }

      void toggleCheck(bool isChecked, int id) {
        final manager = ref.read(checkboxStateManagerProvider.notifier);
        if (isChecked) {
          manager.add(id);
        } else {
          manager.remove(id);
        }
        ref.read(allCheckedProvider.notifier).state = manager.state.length == checkList.length;
      }

      bool allCheckRequire() {
        final mandatoryIds =
            checkList.where((item) => item.requireYn).map((item) => item.termsId).toList();
        return mandatoryIds.every((id) => checkboxStateManager.contains(id));
      }

      return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          // 다크모드/라이트모드에 따라 배경색 및 테두리 색상을 설정
          final containerColor = mode == ThemeMode.light ? Colors.white : black;
          final borderColor = mode == ThemeMode.light ? Colors.black12 : Colors.white30;
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 16.0),
            decoration: BoxDecoration(
              border: Border.all(color: borderColor, width: 1.0),
              borderRadius: BorderRadius.circular(5.0),
              color: containerColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: borderColor, width: 1.0),
                    ),
                  ),
                  child: CheckBoxRowItem(
                    label: "이용약관 전체 동의",
                    isChecked: allChecked,
                    isLarge: true,
                    onTap: (value) => toggleCheckAll(value),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, white),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                  child: Column(
                    children: checkList.map((e) {
                      bool isChecked = checkboxStateManager.contains(e.termsId);
                      return Column(
                        children: [
                          const Gap(10.0),
                          CheckBoxRowItem(
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white),
                            label: e.requireYn ? "[필수] ${e.title}" : "[선택] ${e.title}",
                            isChecked: isChecked,
                            isLarge: false,
                            isDetail: e.isDetail,
                            onTap: (value) => toggleCheck(value, e.termsId),
                            onArrowTap: e.isDetail
                                ? () {
                                    showDialog(
                                      barrierColor:
                                          Theme.of(context).colorScheme.surface.withOpacity(0),
                                      context: context,
                                      builder: (BuildContext context) {
                                        return PopupWrap(
                                          title: e.title,
                                          content: e.contents,
                                        );
                                      },
                                    );
                                  }
                                : null,
                          ),
                          const Gap(8.0),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          );
        },
      );
    } else {
      return const Text('데이터 없음');
    }
  }
}
