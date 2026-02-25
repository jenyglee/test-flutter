import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/text_transformer.dart';

/// 재사용 가능한 Zimusa 정보 카드 위젯
class ZimusaInfoCard extends StatelessWidget {
  final String storeLabel;
  final String storeValue;
  final String idLabel;
  final String idValue;
  final void Function()? onPasswordTap;

  const ZimusaInfoCard({
    Key? key,
    this.storeLabel = 'Store',
    required this.storeValue,
    this.idLabel = 'Zimusa ID',
    required this.idValue,
    this.onPasswordTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backColor2,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Store 정보
          Row(
            children: [
              SizedBox(
                width: 60,
                child: Text(
                  storeLabel,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body9,
                    grey600,
                  ),
                ),
              ),
              const Gap(8),
              Text(
                storeValue,
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body5,
                  white,
                ),
              ),
            ],
          ),
          const Gap(20),
          // Zimusa ID 정보 (터치 시 복사)
          Row(
            children: [
              SizedBox(
                width: 60,
                child: Text(
                  idLabel,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body9,
                    grey600,
                  ),
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: () => TextTransformer.onCopy(context, idValue),
                child: Text(
                  idValue,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white).copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: white,
                    decorationThickness: 1,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          // 비밀번호 설정 버튼
          GestureDetector(
            onTap: onPasswordTap,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: grey300),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: Row(
                  children: [
                    ValueListenableBuilder<ThemeMode>(
                      valueListenable: CustomThemeMode.themeMode,
                      builder: (context, mode, child) {
                        final iconPath = mode == ThemeMode.light
                            ? 'assets/icons/light/zimusa_lock_big.svg'
                            : 'assets/icons/dark/zimusa_lock_big.svg';
                        return Semantics(
                          label: '자물쇠 아이콘',
                          child: SvgPicture.asset(
                            iconPath,
                            width: 40,
                            height: 36,
                          ),
                        );
                      },
                    ),
                    const Gap(20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '비밀번호 설정',
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body6,
                            grey300,
                          ),
                        ),
                        Text(
                          '지무사 전용 로그인 비밀번호 등록',
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body7,
                            grey300,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: grey400,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
