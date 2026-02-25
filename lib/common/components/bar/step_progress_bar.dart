import 'package:flutter/material.dart';

import '../../const/colors.dart';

class StepProgressBar extends StatelessWidget {
  final int currentStep; // 현재 단계
  final int totalSteps; // 전체 단계 수

  const StepProgressBar({
    Key? key,
    required this.currentStep,
    required this.totalSteps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double targetFraction = currentStep / totalSteps;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: targetFraction),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return LinearProgressIndicator(
          value: value,
          backgroundColor: grey700,
          valueColor: AlwaysStoppedAnimation<Color>(blue100),
        );
      },
    );
  }
}
