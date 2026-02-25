import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/style/text_style.dart';

import '../../../member/view/signup/signup_second_info.dart';

// ValueNotifier<TimerCountState> timerNotifier = ValueNotifier<TimerCountState>(TimerCountState.IDLE);

class TimerDisplay extends ConsumerWidget {
  TimerDisplay({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final txtAuthError = ref.watch(txtAuthErrorProvider);

    if (timerState == TimerCountState.TIMEOVER) {
      Future.delayed(Duration.zero, () {
        ref.read(certificationErrorTypeProvider.notifier).state = CertificationErrorType.TIMEOVER;
        ref.read(txtAuthErrorProvider.notifier).state = TxtAuthError.TIME_OVER_TXT;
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
        return Container(); // 타이머를 숨기도록 수정
      case TimerCountState.START:
        return TimerCount();
      case TimerCountState.RESTART:
        return TimerCount(key: UniqueKey()); // 고유 키로 타이머 재생성하여 재시작
      case TimerCountState.TIMEOVER:
        return TimeOver();
      case TimerCountState.AUTH_COMPLETE:
        return Container();
      default:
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
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        if (ref.read(timerProvider) == TimerCountState.RESTART) {
          ref.read(timerProvider.notifier).state = TimerCountState.START;
          ref.read(isErrorTextAuthStateProvider.notifier).state = false;
          setState(() {
            minutes = 5;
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

    if (mounted) {
      if (timerState == TimerCountState.TIMEOVER) {
        ref.read(isErrorTextAuthStateProvider.notifier).state = true;
        _timer.cancel();
      }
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
