import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// 공용 timerProvider 정의 (초기값은 IDLE)
final timerProvider = StateProvider<TimerCountState>((ref) => TimerCountState.IDLE);

// 타이머의 상태를 나타내는 열거형
enum TimerCountState {
  START,
  RESTART,
  TIMEOVER,
  AUTH_COMPLETE,
  IDLE,
}
