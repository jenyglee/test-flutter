import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';

enum InputSelectType { line, contain }

enum InputSelectDesign { line, contain, STORE_SEARCH, with_btn }

class InputSelect extends StatefulWidget {
  final InputSelectType type;
  final String hintText;
  final String? popUpTitle;
  final String? value;
  final bool isError;
  final String? errorText;
  final List<InputSelectModel> selectList;
  final void Function(String value) onPress;
  final bool? isSecondTrue;
  final Color? hintTextColor;

  const InputSelect({
    super.key,
    this.type = InputSelectType.line,
    required this.hintText,
    this.popUpTitle,
    this.value,
    this.isError = false,
    this.errorText = "",
    required this.selectList,
    required this.onPress,
    this.isSecondTrue,
    this.hintTextColor,
  });

  @override
  State<InputSelect> createState() => _InputSelectState();
}

class _InputSelectState extends State<InputSelect> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.type == InputSelectType.line)
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      // 모달 내부에 표시할 내용을 여기에 구현합니다.
                      return ModalBottom(
                        title: widget.hintText,
                        selectList: widget.selectList,
                        onPress: widget.onPress,
                        select: widget.value ?? "",
                      );
                    },
                  );
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 44.0,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                  width: 1.0, color: widget.isError == true ? pink300 : grey600),
                            ),
                          ),
                          padding: EdgeInsets.only(bottom: 8.0),
                          child: Text(
                            widget.value?.length == 0 ? widget.hintText : widget.value!,
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body2,
                              widget.value?.length == 0 ? grey600 : white,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        child: Semantics(
                          label: "열기",
                          child: SvgPicture.asset(
                              'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_bottom_44.svg'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (widget.type == InputSelectType.contain)
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      // 모달 내부에 표시할 내용을 여기에 구현합니다.
                      String modalTitle =
                          (widget.popUpTitle != null && widget.popUpTitle!.isNotEmpty)
                              ? widget.popUpTitle!
                              : widget.hintText;
                      return ModalBottom(
                        title: modalTitle,
                        selectList: widget.selectList,
                        onPress: widget.onPress,
                        select: widget.value ?? "",
                      );
                    },
                  );
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 44.0,
                  decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.0,
                        color: widget.isError == true ? pink300 : grey600,
                      ),
                      borderRadius: BorderRadius.circular(5.0)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.only(left: 17.0),
                          child: Text(
                            widget.value?.isNotEmpty == true ? widget.value! : widget.hintText,
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body5,
                              widget.value?.isNotEmpty == true
                                  ? white
                                  : (widget.hintTextColor ?? grey600),
                            ),
                          ),
                        ),
                      ),
                      Semantics(
                        label: "화살표",
                        child: SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_bottom_44.svg'),
                      ),
                    ],
                  ),
                ),
              ),
            Visibility(
              visible: widget.isError,
              child: Padding(
                padding: EdgeInsets.only(top: widget.type == InputSelectType.contain ? 8.0 : 0),
                child: Text(
                  widget.errorText!,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, pink300),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}

class ModalBottom extends StatelessWidget {
  final String title;
  final List<InputSelectModel> selectList;
  final void Function(String value) onPress;
  final String select;

  const ModalBottom({
    super.key,
    required this.title,
    required this.selectList,
    required this.onPress,
    required this.select,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          height: 500,
          decoration: BoxDecoration(
            color: backColor2,
            borderRadius: BorderRadius.only(
              // 상단에 radius 적용
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Semantics(
                        label: "엑스",
                        child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg"),
                      ))
                ],
              ),
              Container(
                width: double.infinity,
                height: 1.0,
                color: grey100,
              ),
              ScrollContainer(selectList: selectList, onPress: onPress, select: select)
            ],
          ),
        );
      },
    );
  }
}

class ScrollContainer extends StatelessWidget {
  final List<InputSelectModel> selectList;
  final void Function(String value) onPress;
  final String select;

  const ScrollContainer({
    super.key,
    required this.selectList,
    required this.onPress,
    required this.select,
  });

  @override
  Widget build(BuildContext context) {
    print("selectList : ${selectList[0]}");
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: ListView.builder(
          itemCount: selectList.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.pop(context);
                onPress(selectList[index].value);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Center(
                  // Center to align container in the center
                  child: _buildTextWithLineBreaks(selectList[index].value),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextWithLineBreaks(String text) {
    // \n으로 텍스트를 나눕니다
    List<String> lines = text.split("\n");

    // 각 줄을 Column으로 배치하여 수직 중 앙 정렬
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: lines.map((line) {
        // 두 번째 줄인지 확인하고 스타일 변경
        bool isSecondLine = lines.indexOf(line) == 1;

        return Text(
          line,
          textAlign: TextAlign.center, // 각 줄을 중앙 정렬
          style: PlandarTextStyles.getTextStyle(
            isSecondLine
                ? PlandarTextStyle.body6
                : PlandarTextStyle.head3, // 두 번째 줄에 대해 더 작은 스타일 적용
            selectList.contains(line) ? blue500 : white,
          ),
        );
      }).toList(),
    );
  }
}
