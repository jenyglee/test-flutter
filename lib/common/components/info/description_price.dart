import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/info/percent_label.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

enum DescriptionPriceType { normal, percent }

enum DescriptionPriceSize { small, large, extra }

class DescriptionPrice extends StatefulWidget {
  final DescriptionPriceType type;
  final String labelText;
  final int amount;
  final DescriptionPriceSize size;
  final int? percentValue;
  final String unit;
  final String countHuman;
  final bool isCountHuman;
  final bool editMode;
  final TextInputType? keyboardType;
  final void Function(String value)? onChange;
  final TextEditingController? controller;
  final String? hintText;
  final double? inputSize;

  const DescriptionPrice({
    super.key,
    this.type = DescriptionPriceType.normal,
    required this.labelText,
    this.amount = 0,
    this.size = DescriptionPriceSize.small,
    this.percentValue,
    this.unit = "원",
    this.countHuman = "명",
    this.isCountHuman = false,
    this.editMode = false,
    this.keyboardType,
    this.onChange,
    this.controller,
    this.hintText,
    this.inputSize,
  }) : assert(
          type == DescriptionPriceType.normal ? percentValue == null : percentValue != null,
          "type = normal일 때 -> percentValue = null / type = percent일 때 -> percentValue = not null",
        );

  @override
  State<DescriptionPrice> createState() => _DescriptionPriceState();
}

class _DescriptionPriceState extends State<DescriptionPrice> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        TextEditingController(text: "${NumberFormat('#,###').format(widget.amount)}");
  }

  @override
  void didUpdateWidget(covariant DescriptionPrice oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.amount != oldWidget.amount) {
      _controller.text = "${NumberFormat('#,###').format(widget.amount)}";
    }
  }

  String _formatNumber(String s) {
    if (s.isEmpty) return '';
    // 모든 숫자 이외의 문자를 제거
    s = s.replaceAll(RegExp(r'[^\d]'), '');
    // 숫자 형식 적용
    final formatter = NumberFormat('#,###');
    return formatter.format(int.parse(s));
  }

  int _getDigitCount(String s) {
    // 문자열에서 숫자만 남김
    return s.replaceAll(RegExp(r'\D'), '').length;
  }

  int _getNewCursorOffset(String formatted, int digitCountBeforeCursor) {
    int count = 0;
    for (int i = 0; i < formatted.length; i++) {
      if (RegExp(r'\d').hasMatch(formatted[i])) {
        count++;
        if (count >= digitCountBeforeCursor) {
          return i + 1;
        }
      }
    }
    return formatted.length;
  }

  void _onChanged(String value) {
    final oldText = _controller.text;
    final oldSelection = _controller.selection;

    // 입력 전 커서 이전 숫자 개수를 구함
    final digitCountBeforeCursor = _getDigitCount(oldText.substring(0, oldSelection.baseOffset));

    final formattedValue = _formatNumber(value);

    // 새 포맷된 문자열에서 해당 숫자 개수에 해당하는 위치를 찾음
    int newOffset = _getNewCursorOffset(formattedValue, digitCountBeforeCursor);

    _controller.value = TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: newOffset),
    );

    if (widget.onChange != null) {
      widget.onChange!(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.labelText,
              style: PlandarTextStyles.getTextStyle(
                  widget.size == DescriptionPriceSize.extra
                      ? PlandarTextStyle.head2
                      : PlandarTextStyle.body9,
                  grey300),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (widget.editMode == false)
                  Column(
                    children: [
                      Text(
                        NumberFormat('#,###').format(widget.amount),
                        style: PlandarTextStyles.getTextStyle(
                          widget.size == DescriptionPriceSize.extra
                              ? PlandarTextStyle.head1
                              : widget.size == DescriptionPriceSize.large
                                  ? PlandarTextStyle.head3
                                  : PlandarTextStyle.body4,
                        ).copyWith(
                          height: 0.0,
                        ),
                      ),
                    ],
                  ),
                if (widget.editMode == true)
                  Container(
                    height: 44.0,
                    width: widget.inputSize ?? 120,
                    child: TextField(
                      controller: _controller,
                      keyboardType: widget.keyboardType,
                      textAlign: TextAlign.end,
                      autocorrect: false,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        hintText: widget.hintText,
                        hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
                        contentPadding: EdgeInsets.only(bottom: 13.0, right: 12.0),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: grey600)),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: grey600)),
                      ),
                      cursorColor: white,
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                      onChanged: _onChanged,
                    ),
                  ),
                Gap(5.0),
                Text(
                  widget.isCountHuman == false ? widget.unit : widget.countHuman,
                  style: PlandarTextStyles.getTextStyle(
                          widget.size == DescriptionPriceSize.extra
                              ? PlandarTextStyle.head2
                              : PlandarTextStyle.body9,
                          grey300)
                      .copyWith(
                    height: widget.editMode ? 3.0 : null,
                  ),
                ),
                if (widget.type == DescriptionPriceType.percent)
                  PercentLabel(value: widget.percentValue),
              ],
            ),
          ],
        ),
        if (widget.editMode == false)
          Column(
            children: [
              Gap(8.0),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 1,
                      color: grey700,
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
