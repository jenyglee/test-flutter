import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/common/enums/target_sales_level.dart';
import 'package:plandar/plandar/model/patch_monthly_target.dart';
import 'package:plandar/plandar/provider/plandar_provider.dart';

class PlandarTargetResultScreen extends ConsumerWidget {
  final String level;
  final String month;
  final String year;

  const PlandarTargetResultScreen({
    Key? key,
    required this.level,
    required this.year,
    required this.month,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 파라미터 생성 (level: "ONE"/"TWO"...)
    final int lvl = int.parse(level);
    final String lvlStr = lvl.toSalesLevelString;
    final String dateStr = '$year-${month.padLeft(2, '0')}';

    final params = PatchMonthlyTargetParams(
      targetSalesLevel: lvlStr,
      date: dateStr,
    );

    // provider 구독 및 notifier 선언
    final async = ref.watch(recommendMonthlyTargetProvider(params));
    final notifier = ref.read(recommendMonthlyTargetProvider(params).notifier);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: '월간 목표 매출 설정',
        onBack: () async {
          loggerNoStack.i("월간 목표 매출 설정 화면에서 뒤로가기");
          context.pop();
          context.pop();
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 24),
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, st) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('데이터 로딩 중 오류가 발생했습니다.'),
                  const Gap(12),
                  ElevatedButton(
                    onPressed: notifier.retry,
                    child: const Text('다시 시도'),
                  ),
                ],
              ),
            ),
            data: (apiResp) {
              final plan = apiResp.data;
              final avg = plan?.averageSalesLast3Months ?? 0;
              final monthT = plan?.monthlyTargetSales ?? 0;
              final dayT = plan?.dailyTargetSales ?? 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(30),
                  RichText(
                    text: TextSpan(
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head1,
                        white,
                      ),
                      children: [
                        const TextSpan(text: '회원님만을 위한\n맞춤 '),
                        TextSpan(
                          text: 'LEVEL$level',
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, green400),
                        ),
                        const TextSpan(text: ' 플랜입니다.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 75),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: backColor2,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/${CustomThemeMode.themeMode.value == ThemeMode.light ? 'light' : 'dark'}/level_$level.svg',
                          width: 80,
                          height: 80,
                        ),
                        const SizedBox(height: 16),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, grey300),
                            children: [
                              const TextSpan(text: '회원님의 직전 3개월 평균 매출은\n'),
                              TextSpan(
                                text: '${TextUtils().formatCurrency(avg)}원',
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, grey100),
                              ),
                              const TextSpan(text: ' 입니다.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildInfoRow('월 목표 매출', '${TextUtils().formatCurrency(monthT)}원'),
                        const SizedBox(height: 5),
                        _buildInfoRow('일 목표 매출', '${TextUtils().formatCurrency(dayT)}원'),
                      ],
                    ),
                  ),
                  const Spacer(),
                  ButtonContainer(
                      title: '저장',
                      onPress: () async {
                        loggerNoStack.i("월간 목표 매출 설정 완료");
                        try {
                          final params = PatchMonthlyTargetParams(
                            targetSalesLevel: lvlStr,
                            date: dateStr,
                          );
                          final notifier =
                              ref.read(patchMonthlyTargetSalesV2Provider(params).notifier);

                          final apiResponse = await notifier.patch(); // 명시적으로 patch 호출!

                          if (apiResponse != null && apiResponse.errors == null) {
                            // 성공!
                            loggerNoStack.f("월간 목표 매출 설정 성공: $apiResponse");
                            context.pop(true);
                            context.pop(true);
                            context.pop(true);
                            // TODO: context.go('/다음페이지') 등 원하는 동작
                          } else {
                            // 실패!
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(apiResponse?.message ?? '설정에 실패했습니다. 다시 시도해주세요.')),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('설정에 실패했습니다. 다시 시도해주세요.')),
                          );
                        }
                      }),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  static Widget _buildInfoRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            title,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, grey100),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, white),
          ),
        ),
      ],
    );
  }
}
