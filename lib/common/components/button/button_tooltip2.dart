import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class ButtonTooltip2 extends StatefulWidget {
  final Widget buttonWidget;
  final Widget tooltipWidget;

  const ButtonTooltip2({
    super.key,
    required this.buttonWidget,
    required this.tooltipWidget,
  });

  @override
  State<ButtonTooltip2> createState() => _ButtonTooltipState();
}

class _ButtonTooltipState extends State<ButtonTooltip2> {
  OverlayEntry? _overlayEntry;
  bool show = false;

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _toggleOverlay(BuildContext context) {
    if (show) {
      _removeOverlay();
    } else {
      _showOverlay(context);
    }
    setState(() {
      show = !show;
    });
  }

  void _showOverlay(BuildContext context) {
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + 8, // 버튼 아래에 툴팁 표시
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.only(left: 12, right: 15, top: 14, bottom: 14),
            decoration: BoxDecoration(
              color: backColor2,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.yellow), // 별 모양 아이콘
                SizedBox(width: 8), // 아이콘과 텍스트 사이 간격
                Text(
                  '김준호 ESTJ', // 이름
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, Colors.white),
                ),
                SizedBox(width: 8), // 이름과 MBTI 간격
              ],
            ),
          ),
        ),
      ),
    );

    overlay?.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _toggleOverlay(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(25.0),
          border: Border.all(
            color: Colors.grey[300]!,
          ),
        ),
        child: widget.buttonWidget,
      ),
    );
  }
}
