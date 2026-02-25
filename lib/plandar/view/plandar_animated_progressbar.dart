import 'dart:math';

import 'package:flutter/material.dart';
import 'package:plandar/common/logging/logger.dart';

import '../../common/const/colors.dart';

class PlandarAnimatedProgressBar extends StatefulWidget {
  final double percentage;
  final Color color;
  final Color? backgroundColor;

  const PlandarAnimatedProgressBar({
    Key? key,
    required this.percentage,
    required this.color,
    this.backgroundColor,
  }) : super(key: key);

  @override
  _PlandarAnimatedProgressBarState createState() => _PlandarAnimatedProgressBarState();
}

class _PlandarAnimatedProgressBarState extends State<PlandarAnimatedProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 700), // 애니메이션 시간 설정
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: widget.percentage,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant PlandarAnimatedProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.percentage != widget.percentage) {
      _controller.reset();
      _animation = Tween<double>(
        begin: 0.0,
        end: widget.percentage,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ));
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 배경색 컨테이너 (grey600)
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? grey900, // 배경색 설정
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: widget.backgroundColor ?? grey900, // 테두리 색상 설정
              ),
            ),
          ),
        ),
        // CustomPainter를 사용하여 애니메이션 적용
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return CustomPaint(
              painter: _ProgressBarPainter(_animation.value, widget.color),
              child: Container(
                height: 4,
                width: double.infinity,
              ),
            );
          },
        ),
      ],
    );
  }
}

// 여기서 페인트 컬러값을 설정해줘야할듯?
class _ProgressBarPainter extends CustomPainter {
  final double progress;
  final Color color;

  _ProgressBarPainter(this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4.0
      ..style = PaintingStyle.fill;

    // Draw progress line
    canvas.drawLine(Offset(0, 2), Offset(size.width * progress, 2), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// 커스텀 이슈 해결 필요
// class CustomSlowEndCurve extends Curve {
//   @override
//   double transform(double t) {
//     double result;
//     if (t < 0.7) {
//       result = Curves.easeOut.transform(t / 0.7).clamp(0.0, 1.0);
//     } else {
//       result = Curves.easeInOut.transform((t - 0.7) / 0.3).clamp(0.0, 1.0);
//     }
//     loggerNoStack.w('t: $t, result: $result'); // 디버깅을 위한 로그 출력
//     return result;
//   }
// }
