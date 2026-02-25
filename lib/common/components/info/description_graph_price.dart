import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/info/percent_label.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/plandar/view/plandar_animated_progressbar.dart';

enum DescriptionGraphPriceType { normal, percent }

enum DescriptionGraphPriceSize { small, large, extra }

class DescriptionGraphPrice extends StatefulWidget {
  final DescriptionGraphPriceType type;
  final String labelText;
  final int amount;
  final DescriptionGraphPriceSize size;
  final int? percentValue;
  final String unit;
  final String countHuman;
  final bool isCountHuman;
  final bool editMode;
  final TextInputType? keyboardType;
  final void Function(String value)? onChange;
  final TextEditingController? controller;
  final double percentage;
  final Color? color;

  const DescriptionGraphPrice({
    super.key,
    this.type = DescriptionGraphPriceType.normal,
    required this.labelText,
    this.amount = 0,
    this.size = DescriptionGraphPriceSize.small,
    this.percentValue,
    this.unit = "원",
    this.countHuman = "명",
    this.isCountHuman = false,
    this.editMode = false,
    this.keyboardType,
    this.onChange,
    this.controller,
    this.percentage = 0.0,
    this.color,
  }) : assert(
          type == DescriptionGraphPriceType.normal ? percentValue == null : percentValue != null,
          "type = normal일 때 -> percentValue = null / type = percent일 때 -> percentValue = not null",
        );

  @override
  State<DescriptionGraphPrice> createState() => _DescriptionPriceState();
}

class _DescriptionPriceState extends State<DescriptionGraphPrice> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        TextEditingController(text: "${NumberFormat('#,###').format(widget.amount)}");
  }

  @override
  void didUpdateWidget(covariant DescriptionGraphPrice oldWidget) {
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

  void _onChanged(String value) {
    final formattedValue = _formatNumber(value);
    _controller.value = TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: formattedValue.length),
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
                widget.size == DescriptionGraphPriceSize.extra
                    ? PlandarTextStyle.head2
                    : PlandarTextStyle.body9,
                grey300,
              ),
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
                          widget.size == DescriptionGraphPriceSize.extra
                              ? PlandarTextStyle.head1
                              : widget.size == DescriptionGraphPriceSize.large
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
                    width: 120,
                    child: TextField(
                      controller: _controller,
                      keyboardType: widget.keyboardType,
                      autocorrect: false,
                      textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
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
                          widget.size == DescriptionGraphPriceSize.extra
                              ? PlandarTextStyle.head2
                              : PlandarTextStyle.body9,
                          grey300)
                      .copyWith(
                    height: widget.editMode ? 3.0 : null,
                  ),
                ),
                if (widget.type == DescriptionGraphPriceType.percent)
                  PercentLabel(value: widget.percentValue),
              ],
            ),
          ],
        ),
        Gap(8.0),
        PlandarAnimatedProgressBar(percentage: widget.percentage, color: widget.color ?? grey400),
      ],
    );
  }
}
