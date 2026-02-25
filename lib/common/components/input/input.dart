import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/button_state.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';

enum InputDesign { line, contain, STORE_SEARCH, with_btn }

enum InputType { normal, password, calender }

class Input extends StatefulWidget {
  final InputDesign design;
  final InputType type;
  final String hintText;
  final String value;
  final bool isError;
  final bool? isHangle;
  final bool? isNoneGap;
  final String? errorText;
  final String? successText;
  final void Function(String value) onChange;
  final Function()? onTap;
  final VoidCallback? onInputBtnClicked;
  final bool enabled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;
  final void Function(String value)? onSubmitted;
  final FocusNode? focusNode;
  final int? maxLength;
  final Widget? suffixIcon;
  final bool? disableOnSubmitted;
  final bool? readOnly;
  final TextInputAction textInputAction;
  final String? btnText;
  final ButtonState? buttonState;
  final InputCounterWidgetBuilder? buildCounter;
  final bool? showBuildCounting;

  const Input({
    super.key,
    this.design = InputDesign.line,
    this.type = InputType.normal,
    this.controller,
    this.isHangle = false,
    this.isNoneGap = false,
    required this.hintText,
    required this.value,
    this.isError = false,
    this.errorText = "",
    this.successText = "",
    required this.onChange,
    this.enabled = true,
    this.keyboardType,
    this.inputFormatters,
    this.maxLength,
    this.suffixIcon,
    this.onSubmitted,
    this.focusNode,
    this.disableOnSubmitted,
    this.readOnly,
    this.onTap,
    this.textInputAction = TextInputAction.done,
    this.btnText,
    this.buttonState,
    this.onInputBtnClicked,
    this.buildCounter,
    this.showBuildCounting,
  });

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  late TextEditingController controller;
  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant Input oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value) {
      final int offset = controller.selection.baseOffset;
      controller.value = controller.value.copyWith(
        text: widget.value,
        selection: TextSelection.collapsed(offset: offset),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    loggerNoStack.i("Input build btnState :: ${widget.buttonState}");
    return ValueListenableBuilder(
      valueListenable: CustomThemeMode.themeMode,
      builder: (BuildContext context, ThemeMode mode, Widget? child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.design == InputDesign.line)
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50.0,
                      child: Semantics(
                        label: widget.hintText,
                        child: TextFormField(
                          autocorrect: false,
                          controller: controller,
                          obscureText: widget.type == InputType.password && hidePassword,
                          keyboardType: widget.keyboardType,
                          inputFormatters: widget.inputFormatters,
                          maxLength: widget.maxLength,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: widget.hintText,
                            counterText: '',
                            hintStyle: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body2,
                              grey600,
                            ),
                            contentPadding: EdgeInsets.only(bottom: -8.0),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: widget.isError == true ? pink300 : grey600,
                              ),
                            ),
                            disabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: widget.isError == true ? pink300 : grey600,
                              ),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: widget.isError == true ? pink300 : grey600,
                              ),
                            ),
                          ),
                          cursorColor: white,
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                          onChanged: (value) {
                            print(value);
                            setState(() {
                              if (widget.isHangle == true) {
                                loggerNoStack.i(value);
                                widget.controller!.text = value;
                              } else {
                                widget.onChange.call(value);
                              }
                            });
                          },
                          onFieldSubmitted: widget.onSubmitted,
                          focusNode: widget.focusNode,
                          enabled: widget.enabled,
                        ),
                      ),
                    ),
                  ),
                  if (widget.type == InputType.password)
                    Row(
                      children: [
                        Gap(11),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          child: hidePassword
                              ? Semantics(
                                  label: "비밀번호 숨김",
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_off.svg",
                                  ),
                                )
                              : Semantics(
                                  label: "비밀번호 노출",
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_on.svg",
                                  ),
                                ),
                        )
                      ],
                    ),
                  if (widget.type == InputType.calender)
                    Row(
                      children: [
                        Gap(11),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          child: hidePassword
                              ? Semantics(
                                  label: "비밀번호 숨김",
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_off.svg",
                                  ),
                                )
                              : Semantics(
                                  label: "비밀번호 노출",
                                  child: SvgPicture.asset(
                                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_on.svg",
                                  ),
                                ),
                        )
                      ],
                    ),
                ],
              ),
            if (widget.design == InputDesign.contain)
              GestureDetector(
                onTap: widget.onTap,
                child: AbsorbPointer(
                  absorbing: widget.onTap != null,
                  child: Container(
                    padding: EdgeInsets.only(left: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.0),
                        border: Border.all(
                            width: 1, color: widget.isError == true ? pink300 : grey600)),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 44.0,
                            child: Semantics(
                              label: widget.hintText,
                              child: TextFormField(
                                readOnly: widget.readOnly ?? false,
                                focusNode: widget.focusNode,
                                controller: controller,
                                autocorrect: false,
                                obscureText: widget.type == InputType.password && hidePassword,
                                keyboardType: widget.keyboardType,
                                inputFormatters: widget.inputFormatters,
                                maxLength: widget.maxLength,
                                decoration: InputDecoration(
                                  hintText: widget.hintText,
                                  border: InputBorder.none,
                                  counterText: '',
                                  hintStyle: PlandarTextStyles.getTextStyle(
                                      PlandarTextStyle.body5, grey600),
                                ),
                                cursorColor: white,
                                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                                onFieldSubmitted: widget.onSubmitted,
                                onChanged: (value) {
                                  print(value);
                                  setState(() {
                                    widget.onChange.call(value);
                                  });
                                },
                                textInputAction: widget.textInputAction,
                              ),
                            ),
                          ),
                        ),
                        if (widget.type == InputType.password)
                          Row(
                            children: [
                              Gap(12),
                              Padding(
                                padding: const EdgeInsets.only(right: 15.0),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      hidePassword = !hidePassword;
                                    });
                                  },
                                  child: hidePassword
                                      ? Semantics(
                                          label: "눈 꺼짐",
                                          child: SvgPicture.asset(
                                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_off.svg",
                                          ),
                                        )
                                      : Semantics(
                                          label: "눈 켜짐",
                                          child: SvgPicture.asset(
                                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/eye_on.svg",
                                          ),
                                        ),
                                ),
                              )
                            ],
                          ),
                        if (widget.type == InputType.calender) ...[
                          Semantics(
                            label: "캘린더",
                            child: SvgPicture.asset(
                              "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/calender_default.svg",
                            ),
                          ),
                          Gap(9.0),
                        ],
                        if (widget.suffixIcon != null) widget.suffixIcon!,
                      ],
                    ),
                  ),
                ),
              ),
            if (widget.showBuildCounting == true)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Builder(
                    builder: (context) {
                      final currentLength = controller.text.length;
                      final maxLength = widget.maxLength ?? 0;
                      return Text(
                        "$currentLength/$maxLength",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey600),
                      );
                    },
                  ),
                ],
              ),
            if (widget.design == InputDesign.with_btn)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  border: Border.all(
                    width: 1,
                    color: widget.isError ? pink300 : grey600,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        child: Semantics(
                          label: widget.hintText,
                          child: TextFormField(
                            controller: controller,
                            autocorrect: false,
                            obscureText: widget.type == InputType.password && hidePassword,
                            keyboardType: widget.keyboardType,
                            inputFormatters: widget.inputFormatters,
                            maxLength: widget.maxLength,
                            decoration: InputDecoration(
                              hintText: widget.hintText,
                              border: InputBorder.none,
                              counterText: '',
                              hintStyle: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body5,
                                grey600,
                              ),
                            ),
                            cursorColor: white,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                            onFieldSubmitted: widget.onSubmitted,
                            onChanged: (value) {
                              print(value);
                              setState(() {
                                widget.onChange.call(value);
                              });
                            },
                            focusNode: widget.focusNode,
                            textInputAction: widget.textInputAction,
                            readOnly: widget.readOnly ?? false,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 2), // 텍스트 필드와 버튼 사이의 여백
                    TextButton(
                      onPressed: widget.onInputBtnClicked, // 버튼 클릭 시 동작
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 28),
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
                        backgroundColor: getButtonColor(
                          widget.buttonState ?? ButtonState.inactive,
                        ), // 버튼 배경색
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                      ),
                      child: Text(
                        widget.btnText!,
                        style: PlandarTextStyles.getTextStyle(
                          PlandarTextStyle.body6,
                          Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            if (widget.design == InputDesign.STORE_SEARCH)
              Container(
                height: 50.0,
                child: Semantics(
                  label: widget.hintText,
                  child: GestureDetector(
                    onTap: widget.onTap,
                    child: AbsorbPointer(
                      child: TextFormField(
                        autocorrect: false,
                        controller: controller,
                        obscureText: widget.type == InputType.password ? true : false,
                        keyboardType: widget.keyboardType,
                        inputFormatters: widget.inputFormatters,
                        maxLength: widget.maxLength,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          counterText: '',
                          hintText: widget.hintText,
                          hintStyle: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body2,
                            grey600,
                          ),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: widget.isError == true ? pink300 : grey600,
                            ),
                          ),
                          disabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: widget.isError == true ? pink300 : grey600,
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: widget.isError == true ? pink300 : grey600,
                            ),
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              // 여기에 필요한 동작을 추가하세요.
                            },
                            child: Semantics(
                              label: "돋보기",
                              child: SvgPicture.asset(
                                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_active.svg"),
                            ),
                          ),
                        ),
                        cursorColor: white,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                        readOnly: true, // 입력을 막음
                        onChanged: (value) {
                          print(value);
                          setState(() {
                            if (widget.isHangle == true) {
                              loggerNoStack.i(value);
                              widget.controller!.text = value;
                            } else {
                              widget.onChange.call(value);
                            }
                          });
                        },
                        focusNode: widget.focusNode,
                        enabled: widget.enabled,
                      ),
                    ),
                  ),
                ),
              ),
            widget.isNoneGap == true
                ? Container()
                : Visibility(
                    visible: widget.isError,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, // 왼쪽 정렬
                      children: [
                        Gap(6.0),
                        Row(
                          children: [
                            // 아이콘 추가 (기본 Icon 위젯 사용)
                            Semantics(
                              label: "경고 메시지 아이콘",
                              child: SvgPicture.asset(
                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_failed.svg",
                              ),
                            ),
                            Gap(4.0), // 아이콘과 텍스트 사이 간격
                            Flexible(
                              // 텍스트가 길어질 경우 자동 줄바꿈
                              child: Text(
                                widget.errorText!,
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, pink300),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
            widget.buttonState == ButtonState.complete
                ? Container(
                    padding: EdgeInsets.only(top: 6.0),
                    child: Row(
                      children: [
                        // 아이콘 추가 (기본 Icon 위젯 사용)
                        Semantics(
                          label: "성공 메시지 아이콘",
                          child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_succeed.svg",
                          ),
                        ),
                        Gap(4.0), // 아이콘과 텍스트 사이 간격
                        Flexible(
                          // 텍스트가 길어질 경우 자동 줄바꿈
                          child: Text(
                            widget.successText!,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, blue500),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(),
          ],
        );
      },
    );
  }
}
