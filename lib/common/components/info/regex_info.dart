import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class RegexInfo extends StatefulWidget {
  final String pw;
  final String confirmPw;
  final void Function(bool) onGetResult;

  const RegexInfo({
    super.key,
    required this.pw,
    required this.confirmPw,
    required this.onGetResult,
  });

  @override
  State<RegexInfo> createState() => _RegexInfoState();
}

class _RegexInfoState extends State<RegexInfo> {
  bool _lastResult = false;

  bool get _checkFirst => widget.pw.length >= 8 && widget.pw.length <= 16;

  bool get _checkSecond {
    final hasUpper = RegExp(r'[A-Z]').hasMatch(widget.pw);
    final hasLower = RegExp(r'[a-z]').hasMatch(widget.pw);
    final hasDigit = RegExp(r'\d').hasMatch(widget.pw);
    final hasSpec = RegExp(r'[!@#\$&*~]').hasMatch(widget.pw);
    final met = [hasUpper, hasLower, hasDigit, hasSpec].where((e) => e).length;
    return met >= 2;
  }

  bool get _checkThird => widget.pw.isNotEmpty && widget.pw == widget.confirmPw;

  void _notifyIfChanged() {
    final result = _checkFirst && _checkSecond && _checkThird;
    if (result != _lastResult) {
      _lastResult = result;
      widget.onGetResult(result);
    }
  }

  @override
  void initState() {
    super.initState();
    // 최초 한 번만 호출
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifyIfChanged());
  }

  @override
  void didUpdateWidget(covariant RegexInfo oldWidget) {
    super.didUpdateWidget(oldWidget);
    // pw 혹은 confirmPw가 바뀔 때만 호출
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifyIfChanged());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/dark/check_${_checkFirst ? "active" : "inactive"}.svg',
              semanticsLabel: "체크",
            ),
            const Gap(6.0),
            Expanded(
              child: Text(
                "8자 이상~ 16자 이내 입력",
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body5,
                  _checkFirst ? grey300 : grey600,
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/dark/check_${_checkSecond ? "active" : "inactive"}.svg',
              semanticsLabel: "체크",
            ),
            const Gap(6.0),
            Expanded(
              child: Text(
                "대문자, 소문자, 숫자, 특수문자 중 2가지 이상 조합",
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body5,
                  _checkSecond ? grey300 : grey600,
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/dark/check_${_checkThird ? "active" : "inactive"}.svg',
              semanticsLabel: "체크",
            ),
            const Gap(6.0),
            Expanded(
              child: Text(
                "비밀번호 일치 확인",
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body5,
                  _checkThird ? grey300 : grey600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
