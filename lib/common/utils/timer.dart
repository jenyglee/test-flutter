import 'dart:async';
import 'package:flutter/material.dart';

class ReusableTimer extends StatefulWidget {
  /// 초기 분 (default: 10)
  final int initialMinutes;

  /// 초기 초 (default: 0)
  final int initialSeconds;

  /// 타이머 종료 시 호출할 콜백
  final VoidCallback? onComplete;

  /// 타이머 텍스트 스타일
  final TextStyle? textStyle;

  const ReusableTimer({
    Key? key,
    this.initialMinutes = 10,
    this.initialSeconds = 0,
    this.onComplete,
    this.textStyle,
  }) : super(key: key);

  @override
  _ReusableTimerState createState() => _ReusableTimerState();
}

class _ReusableTimerState extends State<ReusableTimer> {
  late int _minutes;
  late int _seconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _minutes = widget.initialMinutes;
    _seconds = widget.initialSeconds;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_minutes == 0 && _seconds == 0) {
          _timer?.cancel();
          if (widget.onComplete != null) {
            widget.onComplete!();
          }
        } else if (_seconds == 0) {
          _minutes--;
          _seconds = 59;
        } else {
          _seconds--;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime() {
    final minuteStr = _minutes < 10 ? '0$_minutes' : '$_minutes';
    final secondStr = _seconds < 10 ? '0$_seconds' : '$_seconds';
    return '$minuteStr:$secondStr';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatTime(),
      style: widget.textStyle ?? const TextStyle(fontSize: 14, color: Colors.red),
    );
  }
}
