import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/signup/component/email_with_certfication.dart';
import 'package:plandar/common/components/input/input.dart'; // InputDesign, InputType 등 포함
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';

enum InputWithInsideButtonType { normal, time }

class InputWithInsideButton extends ConsumerStatefulWidget {
  final InputWithInsideButtonType type;
  final InputDesign design; // 새 디자인 타입: line, contain, 등
  final String hintText;
  final String value;
  final String buttonText;
  final String? errorText;
  final String? completeText;
  final bool isError;
  final bool lineDisabled;
  final bool? completed;
  final bool? readOnly;
  final bool disabled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String value) onChange;
  final Future<void> Function() onPress;
  final bool? isTimerShow;
  final bool isLoading;
  final bool reverseDesign; // 버튼을 테두리 디자인으로 변경할 지 여부
  final bool? isEnableInputCertificationNumber;
  final TextInputAction? textInputAction;
  // onSubmitted은 선택사항
  final void Function(String value)? onSubmitted;
  final bool? isCertified;
  final ThemeMode? mode;

  const InputWithInsideButton({
    super.key,
    this.type = InputWithInsideButtonType.normal,
    this.design = InputDesign.line,
    required this.hintText,
    required this.value,
    required this.buttonText,
    this.errorText = "",
    this.completeText = "",
    this.isError = false,
    this.completed,
    this.disabled = false,
    this.lineDisabled = false,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.readOnly,
    this.isTimerShow,
    required this.onChange,
    required this.onPress,
    this.isLoading = false,
    this.reverseDesign = false,
    this.isEnableInputCertificationNumber = true,
    this.textInputAction,
    this.onSubmitted,
    this.isCertified,
    this.mode,
  });

  @override
  ConsumerState<InputWithInsideButton> createState() => _InputWithButtonState();
}

class _InputWithButtonState extends ConsumerState<InputWithInsideButton> {
  late TextEditingController controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant InputWithInsideButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      controller.text = widget.value;
    }
  }

  // 텍스트 길이 측정 (버튼 최소 사이즈 계산용)
  double _calculateTextWidth(String text, TextStyle style) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(minWidth: 0, maxWidth: double.infinity);
    return textPainter.size.width;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.design == InputDesign.contain) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildContainInput(), // contain 스타일에 타이머 포함
          if ((widget.completeText ?? "").isNotEmpty)
            _buildCompleteText()
          else if (widget.isError)
            _buildErrorText(),
        ],
      );
    } else {
      // 기존 line 스타일
      if (widget.type == InputWithInsideButtonType.normal) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNormalInput(),
            if (widget.isError) _buildErrorText(),
          ],
        );
      } else {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTimeInput(context),
            if ((widget.completeText ?? "").isNotEmpty)
              _buildCompleteText()
            else if (widget.isError)
              _buildErrorText(),
          ],
        );
      }
    }
  }

  Widget _buildNormalInput() {
    loggerNoStack.f('InputWithInsideButton _buildNormalInput');
    double buttonTextWidth = _calculateTextWidth(
      widget.buttonText,
      PlandarTextStyles.getTextStyle(PlandarTextStyle.body3, Colors.white),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TextFormField(
            readOnly: widget.readOnly ?? false,
            controller: controller,
            autocorrect: false,
            cursorColor: white,
            validator: widget.validator,
            inputFormatters: widget.inputFormatters,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, grey600),
              contentPadding: const EdgeInsets.only(bottom: 0.0),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: widget.isError ? pink300 : grey600,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: widget.isError ? pink300 : grey600),
              ),
            ),
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
            keyboardType: widget.keyboardType,
            onChanged: (value) {
              widget.onChange(value);
            },
            onFieldSubmitted: widget.onSubmitted,
            textInputAction: widget.textInputAction,
          ),
        ),
        const Gap(9.0),
        _button(buttonTextWidth: buttonTextWidth, reverseDesign: widget.reverseDesign),
      ],
    );
  }

  Widget _buildContainInput() {
    loggerNoStack.f('InputWithInsideButton _buildContainInput');
    loggerNoStack.f('widget.buttonText: ${widget.buttonText}');
    loggerNoStack.f('widget.type : ${widget.type}');
    double buttonTextWidth = _calculateTextWidth(
      widget.buttonText,
      PlandarTextStyles.getTextStyle(PlandarTextStyle.body3, Colors.white),
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        border: Border.all(
          width: 1,
          color: widget.isError ? pink300 : grey600,
        ),
      ),
      height: 48.0,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: widget.type == InputWithInsideButtonType.time
                ? Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          readOnly: widget.readOnly ?? false,
                          controller: controller,
                          autocorrect: false,
                          keyboardType: widget.keyboardType,
                          inputFormatters: widget.inputFormatters,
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
                          onChanged: (value) {
                            widget.onChange(value);
                          },
                          textInputAction: widget.textInputAction,
                        ),
                      ),
                      // 타이머 추가
                      Padding(
                        padding: const EdgeInsets.only(top: 0.0),
                        child: TimerDisplay(),
                      ),
                    ],
                  )
                : TextFormField(
                    readOnly: widget.readOnly ?? false,
                    controller: controller,
                    autocorrect: false,
                    keyboardType: widget.keyboardType,
                    inputFormatters: widget.inputFormatters,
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
                    onChanged: (value) {
                      widget.onChange(value);
                    },
                    textInputAction: widget.textInputAction,
                  ),
          ),
          const Gap(9.0),
          _button(buttonTextWidth: buttonTextWidth, reverseDesign: widget.reverseDesign),
        ],
      ),
    );
  }

  Widget _buildTimeInput(BuildContext context) {
    loggerNoStack.f('InputWithInsideButton _buildTimeInput');
    double buttonTextWidth = _calculateTextWidth(
      widget.buttonText,
      PlandarTextStyles.getTextStyle(PlandarTextStyle.body3, Colors.white),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    cursorColor: white,
                    autocorrect: false,
                    readOnly: widget.readOnly ?? false,
                    controller: controller,
                    validator: widget.validator,
                    keyboardType: widget.keyboardType,
                    enabled: widget.isEnableInputCertificationNumber,
                    inputFormatters: widget.inputFormatters,
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, grey600),
                      contentPadding: const EdgeInsets.only(bottom: -8.0),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: widget.isError ? pink300 : grey600,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: widget.isError ? pink300 : grey600,
                        ),
                      ),
                      disabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: widget.isError ? pink300 : grey600,
                        ),
                      ),
                    ),
                    style: TextStyle(
                      color: widget.readOnly ?? false ? grey600 : white,
                      fontSize: 16.0,
                    ),
                    onChanged: (value) {
                      widget.onChange(value);
                    },
                  ),
                ),
                if (widget.type == InputWithInsideButtonType.time)
                  Padding(
                    padding: const EdgeInsets.only(top: 14.0),
                    child: TimerDisplay(),
                  ),
              ],
            ),
          ),
        ),
        const Gap(9.0),
        _button(buttonTextWidth: buttonTextWidth, reverseDesign: widget.reverseDesign),
      ],
    );
  }

  Widget _buildErrorText() {
    return Column(
      children: [
        const Gap(5.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Semantics(
              label: "경고 아이콘",
              child: SvgPicture.asset(
                'assets/icons/${widget.mode == ThemeMode.light ? "light" : "dark"}/warning_point.svg',
                height: 12.0,
              ),
            ),
            const Gap(5.0),
            Text(
              widget.errorText!,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, pink300),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompleteText() {
    return Column(
      children: [
        const Gap(5.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Semantics(
              label: "경고 아이콘",
              child: SvgPicture.asset(
                'assets/icons/${widget.mode == ThemeMode.light ? "light" : "dark"}/prove_point.svg',
                height: 12.0,
              ),
            ),
            const Gap(5.0),
            Text(
              widget.completeText!,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, blue500),
            ),
          ],
        ),
      ],
    );
  }

  Widget _button({required double buttonTextWidth, required bool reverseDesign}) {
    return Container(
      height: 32.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          shape: RoundedRectangleBorder(
            borderRadius: reverseDesign ? BorderRadius.circular(24.0) : BorderRadius.circular(16),
          ),
          backgroundColor: widget.disabled
              ? grey600
              : widget.completed == true
                  ? indigoa800
                  : blue500,
          minimumSize: Size(buttonTextWidth + 20.0, 16.0),
          side: reverseDesign
              ? BorderSide(
                  color: widget.disabled
                      ? grey600
                      : (widget.isCertified == true
                          ? grey600
                          : widget.isCertified == true
                              ? grey600
                              : blue500),
                )
              : null,
        ).copyWith(
          backgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (widget.isCertified == true) {
              return Colors.transparent;
            }
            if (states.contains(MaterialState.disabled) && !reverseDesign) {
              return grey600;
            }
            if (widget.completed == true) {
              return indigoa800;
            }
            if (reverseDesign) {
              return Colors.transparent;
            } else {
              return blue500;
            }
          }),
        ),
        onPressed: (widget.disabled || (widget.isCertified ?? false)) ? null : widget.onPress,
        child: !widget.isLoading
            ? Text(
                widget.buttonText,
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body6,
                  widget.disabled && reverseDesign
                      ? grey600
                      : (widget.isCertified == true
                          ? grey600
                          : (reverseDesign ? blue500 : Colors.white)),
                ),
              )
            : _LoadingComp(width: 10, height: 10),
      ),
    );
  }

  Widget _LoadingComp({required double width, required double height}) {
    return SizedBox(
      width: width,
      height: height,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }
}

class TimerDisplay extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    loggerNoStack.f('TimerDisplay build');
    final timerState = ref.watch(timerProvider);
    final txtAuthError = ref.watch(txtAuthErrorProvider);
    loggerNoStack.w('TimerDisplay timerState: $timerState');
    // if (timerState == TimerCountState.TIMEOVER) {
    //   Future.delayed(Duration.zero, () {
    //     // TIMEOVER 상태일 때만 에러를 설정
    //     ref.read(certificationErrorTypeProvider.notifier).state = CertificationErrorType.TIMEOVER;
    //     ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.TIME_OVER_TXT;
    //     ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.TIME_OVER;
    //   });
    // } else if (timerState == TimerCountState.RESTART || timerState == TimerCountState.START) {
    //   Future.delayed(Duration.zero, () {
    //     // 타이머가 재시작되었으면 모든 에러를 클리어
    //     ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
    //     ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.IDLE;
    //   });
    // }
    //
    // if (timerState == TimerCountState.RESTART || timerState == TimerCountState.START) {
    //   Future.delayed(Duration.zero, () {
    //     if (txtAuthError == TxtAuthError.TIME_OVER_TXT) {
    //       ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
    //     }
    //   });
    // }

    if (timerState == TimerCountState.TIMEOVER) {
      Future.delayed(Duration.zero, () {
        ref.read(certificationErrorTypeProvider.notifier).state = CertificationErrorType.TIMEOVER;
        ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.TIME_OVER_TXT;
        ref.read(txtEmailSignupErrorProvider.notifier).state = TxtEmailSignupError.TIME_OVER;
      });
    }

    if (timerState == TimerCountState.RESTART || timerState == TimerCountState.START) {
      Future.delayed(Duration.zero, () {
        if (txtAuthError == TxtAuthError.TIME_OVER_TXT) {
          ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.IDLE;
        }
      });
    }

    switch (timerState) {
      case TimerCountState.IDLE:
        loggerNoStack.w('TimerDisplay========IDLE');
        return Container();
      case TimerCountState.START:
        loggerNoStack.w('TimerDisplay========START');
        return TimerCount();
      case TimerCountState.RESTART:
        loggerNoStack.w('TimerDisplay========RESTART');
        return TimerCount(key: UniqueKey());
      case TimerCountState.TIMEOVER:
        loggerNoStack.w('TimerDisplay========TIMEOVER');
        return TimeOver();
      case TimerCountState.AUTH_COMPLETE:
        loggerNoStack.w('TimerDisplay========AUTH_COMPLETE');
        return Container();
      default:
        loggerNoStack.w('TimerDisplay========default');
        return Container();
    }
  }
}

class TimerCount extends ConsumerStatefulWidget {
  TimerCount({Key? key}) : super(key: key);

  @override
  _TimerCountState createState() => _TimerCountState();

  final _TimerCountState _timerCountState = _TimerCountState();

  startTimer() => _timerCountState.startTimer();
}

class _TimerCountState extends ConsumerState<TimerCount> {
  int minutes = 10;
  int seconds = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    loggerNoStack.f('TimerCount startTimer');
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        if (ref.read(timerProvider) == TimerCountState.RESTART) {
          ref.read(timerProvider.notifier).state = TimerCountState.START;
          ref.read(isErrorTextAuthStateProvider.notifier).state = false;
          setState(() {
            minutes = 10;
            seconds = 0;
          });
        }
        setState(() {
          if (minutes == 0 && seconds == 0) {
            _timer.cancel();
            ref.read(timerProvider.notifier).state = TimerCountState.TIMEOVER;
            ref.read(isErrorTextAuthStateProvider.notifier).state = true;
          } else if (seconds == 0) {
            minutes--;
            seconds = 59;
          } else {
            seconds--;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timerState = ref.watch(timerProvider);
    if (mounted && timerState == TimerCountState.TIMEOVER) {
      ref.read(isErrorTextAuthStateProvider.notifier).state = true;
      _timer.cancel();
    }
    return Text(
      minutes == 0 && seconds == 0
          ? "00:00"
          : "${minutes >= 10 ? minutes : '0$minutes'}:${seconds.toString().padLeft(2, '0')}",
      style: TextStyle(color: pink300, fontSize: 14.0),
    );
  }
}

class TimeOver extends StatelessWidget {
  const TimeOver({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "00:00",
      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, pink300),
    );
  }
}
