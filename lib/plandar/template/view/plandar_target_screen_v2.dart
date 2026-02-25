import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/plandar/model/patch_monthly_target.dart';
import 'package:plandar/common/enums/target_sales_level.dart';

class PalandarTargetScreenV2 extends ConsumerStatefulWidget {
  final String month;
  final String year;

  const PalandarTargetScreenV2({
    Key? key,
    required this.month,
    required this.year,
  }) : super(key: key);

  @override
  ConsumerState<PalandarTargetScreenV2> createState() => _PalandarTargetScreenV2State();
}

class _PalandarTargetScreenV2State extends ConsumerState<PalandarTargetScreenV2> {
  int? _selectedLevel;
  final List<int> _levels = [1, 2, 3, 4];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, _) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "월간 목표 매출 설정",
            onBack: () async => context.pop(),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  Text(
                    '${TextUtils().removeLeadingZero(widget.month)}월 목표 설정을 위해 \n난이도를 선택해 주세요.',
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.head1,
                      white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '회원님의 매출 정보를 바탕으로 만든 맞춤 플랜,\n하루하루 정해진 목표 금액을 달성해 보세요:)',
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body4,
                      grey300,
                    ),
                  ),
                  SizedBox(height: 70),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1,
                      children: _levels.map((level) => _buildLevelTile(level, mode)).toList(),
                    ),
                  ),
                  ButtonContainer(
                    title: '선택 완료',
                    onPress: () async {
                      loggerNoStack.f("Selected level: $_selectedLevel");
                      try {
                        // 1) 파라미터 준비
                        final levelString = _selectedLevel!.toSalesLevelString;
                        final dateString = '${widget.year}-${widget.month}';
                        loggerNoStack.w("current month : ${widget.month}");

                        final params = PatchMonthlyTargetParams(
                          targetSalesLevel: levelString, // "ONE","TWO",…
                          date: dateString,
                        );

                        // 3) 성공 시 네비게이션
                        await context.pushNamed(
                          plandarTargetLoadingRouteName,
                          queryParameters: {
                            'level': _selectedLevel.toString(),
                            'month': widget.month,
                            'year': widget.year,
                          },
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('설정에 실패했습니다. 다시 시도해주세요.')),
                        );
                      }
                    },
                    disabled: _selectedLevel == null,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLevelTile(int level, ThemeMode mode) {
    final isSelected = _selectedLevel == level;
    final iconPath = isSelected
        ? "assets/icons/${mode == ThemeMode.light ? 'light' : 'dark'}/level_$level.svg"
        : "assets/icons/${mode == ThemeMode.light ? 'light' : 'dark'}/level_unidentified_$level.svg";

    return GestureDetector(
      onTap: () => setState(() => _selectedLevel = level),
      child: Container(
        decoration: BoxDecoration(
          color: backColor2,
          border: isSelected ? Border.all(color: Colors.green, width: 2) : null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // 아이콘 영역: 항상 동일한 공간!
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 5.0),
              child: Container(
                width: 100, // 원하는 동일 크기
                height: 100,
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  iconPath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(bottom: 2.0),
              child: Text(
                'LEVEL $level',
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
