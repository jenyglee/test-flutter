import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // 아이콘이 SVG일 경우 사용
import 'package:gap/gap.dart';
import 'package:plandar/common/components/popup/popup_yes.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/view/more/common/componets/icon_text_button.dart';
import 'package:plandar/common/view/more/common/componets/wating_count_button.dart'; // CustomThemeMode가 정의된 파일

class DivideTitle extends StatelessWidget {
  final String content;
  final TextStyle? textStyle;
  final Color? bgColor;
  final bool isIconShow;
  final IconData? iconData;
  final Color? iconColor;
  final double? iconSize;
  final VoidCallback? onIconPressed; // 아이콘 클릭 시 호출될 콜백 함수
  final String? iconAssetPath;
  final bool? isSimpleApply;
  final String? applyWaitngCount;
  final VoidCallback? onTap;
  final String? iconBtnTitle;
  final String? iconAsset;

  const DivideTitle({
    Key? key,
    required this.content,
    this.textStyle,
    this.isIconShow = false,
    this.bgColor,
    this.iconData,
    this.iconColor,
    this.iconSize,
    this.onIconPressed,
    this.iconAssetPath,
    this.isSimpleApply = false,
    this.applyWaitngCount,
    this.iconBtnTitle,
    this.iconAsset,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode, // 테마 모드를 감지
      builder: (context, mode, child) {
        return Container(
          height: 46.0,
          width: MediaQuery.of(context).size.width,
          color: backColor2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                // 텍스트 표시
                Text(
                  content,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body3,
                    grey400, // 예시로 색상 변경
                  ),
                ),
                // 아이콘 표시를 위한 간격
                if (isIconShow) Gap(12.0),
                // isIconShow가 true일 때 아이콘 또는 아이콘 버튼 표시
                if (isIconShow)
                  Semantics(
                    label: "섹션 아이콘",
                    child: GestureDetector(
                      onTap: onIconPressed ??
                          () {
                            loggerNoStack.i("DivideTitle: Icon pressed");
                            showDialog(
                              context: context,
                              builder: (context) => PopupYes(
                                title: "Ultra reward",
                                content: "해당 정보는 ‘울트라팜 정산 신청' 정보를 기반으로 자동으로 저장되어 보여집니다. \n \n "
                                    "계좌 정보 변경 등 수정이 필요하실 경우, 새로운 정보로 재신청해주셔야하며 관리자 확인 후 정보 변경이 진행됩니다.",
                                actions: [
                                  ButtonYes(
                                    title: "확인",
                                    onPress: () {
                                      Navigator.of(context).pop(); // 다이얼로그 닫기
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                      child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_help.svg",
                      ),
                    ),
                  ),
                if (isSimpleApply == true) ...[
                  const Spacer(),
                  IconTextButton(
                    onTap: onTap ?? () {},
                    iconAsset: iconBtnTitle == '신청내역'
                        ? 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/apply_history.svg'
                        : iconBtnTitle == '본사문의'
                            ? 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/inquiry.svg'
                            : 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/default.svg',
                    semanticLabel: iconBtnTitle == '신청내역' ? '신청내역' : '본사문의',
                    iconBtnTitle: iconBtnTitle ?? '',
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
