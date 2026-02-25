import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/common/const/custom_theme.dart';

class PlandarTargetLoadingScreen extends StatefulWidget {
  final String level;
  final String month;
  final String year;
  const PlandarTargetLoadingScreen({
    Key? key,
    required this.level,
    required this.year,
    required this.month,
  }) : super(key: key);

  @override
  _PlandarTargetLoadingScreenState createState() => _PlandarTargetLoadingScreenState();
}

enum _Status { completed, pending }

class _Task {
  final String text;
  _Status status;
  _Task(this.text, this.status);
}

class _PlandarTargetLoadingScreenState extends State<PlandarTargetLoadingScreen> {
  late List<_Task> _tasks;
  final int _animationInterval = 1; // in seconds
  late String _month;

  @override
  void initState() {
    super.initState();
    _month = widget.month;
    loggerNoStack.f("월간 목표 매출 설정 화면 로딩 시작: ${widget.month}월");
    _tasks = [
      _Task('회원님의 정보를 분석하고 있어요.', _Status.completed),
      _Task('시술 매출을 분석하고 있어요.', _Status.pending),
      _Task('점판 매출을 분석하고 있어요.', _Status.pending),
      _Task('방문 고객수를 분석하고 있어요.', _Status.pending),
    ];

    for (int i = 1; i < _tasks.length; i++) {
      Future.delayed(Duration(seconds: i * _animationInterval), () {
        if (!mounted) return;
        setState(() => _tasks[i].status = _Status.completed);
      });
    }

    Future.delayed(
      Duration(seconds: _tasks.length * _animationInterval + 1),
      () {
        if (!mounted) return;
        context.pushNamed(
          plandarTargetResultRouteName,
          queryParameters: {
            'level': widget.level,
            'year': widget.year,
            'month': widget.month,
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, _) {
        return Scaffold(
          backgroundColor: black,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(80),
                  Text(
                    '회원님만을 위한\n${TextUtils().removeLeadingZero(_month)}월 맞춤 플랜을 구성중입니다.',
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, white),
                  ),
                  const Gap(67),
                  Center(
                    child: Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.only(top: 45.0, left: 24.0, right: 24.0, bottom: 15.0),
                      decoration: BoxDecoration(
                        color: backColor2,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/sand_timer.svg',
                            width: 48,
                            height: 48,
                          ),
                          const Gap(12),
                          Text(
                            '"잠시만 기다려주세요"',
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.head2,
                              grey300,
                            ),
                          ),
                          const Gap(50),
                          // task list
                          Column(
                            children: _tasks.map((task) {
                              final assetName = task.status == _Status.completed
                                  ? 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_on.svg'
                                  : 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_off.svg';
                              final textColor =
                                  task.status == _Status.completed ? grey100 : grey900;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 24.0),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      assetName,
                                      width: 20,
                                      height: 20,
                                    ),
                                    const Gap(12),
                                    Expanded(
                                      child: Text(
                                        task.text,
                                        style: PlandarTextStyles.getTextStyle(
                                          PlandarTextStyle.head2,
                                          textColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
