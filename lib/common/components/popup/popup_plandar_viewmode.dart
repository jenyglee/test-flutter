import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class PopupPlandarViewMode extends StatefulWidget {
  final int initialValue; // 0: 스마트 플랜, 1: 커스텀 플랜
  final void Function(int selectedValue) onSaved;

  const PopupPlandarViewMode({
    Key? key,
    required this.initialValue,
    required this.onSaved,
  }) : super(key: key);

  @override
  State<PopupPlandarViewMode> createState() => _PopupPlandarViewModeState();
}

class _PopupPlandarViewModeState extends State<PopupPlandarViewMode> {
  late int selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF17D493);

    return Material(
      type: MaterialType.transparency,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, _) {
          final isLight = mode == ThemeMode.light;
          return Center(
            child: Container(
              width: 320,
              decoration: BoxDecoration(
                color: isLight ? Colors.white : grey800,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 제목
                  Padding(
                    padding: const EdgeInsets.only(top: 28.0, bottom: 10),
                    child: Text(
                      "원하는 모드를 선택하세요.",
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head1,
                        isLight ? grey900 : white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 14),
                  // 선택 영역
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    child: Column(
                      children: [
                        _ModeRadioTile(
                          label: "스마트 플랜",
                          description: "평균 매출을 분석해 월 목표 자동 설정",
                          selected: selectedValue == 0,
                          onTap: () => setState(() => selectedValue = 0),
                          selectedColor: green,
                          isLight: isLight,
                        ),
                        const SizedBox(height: 20),
                        _ModeRadioTile(
                          label: "커스텀 플랜",
                          description: "시술, 점판, 고객수에 대한 세분화 목표 수기 설정",
                          selected: selectedValue == 1,
                          onTap: () => setState(() => selectedValue = 1),
                          selectedColor: green,
                          isLight: isLight,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),
                  // 구분선 및 버튼 영역
                  Divider(
                    height: 0.5,
                    thickness: 0.5,
                  ),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        // 취소 버튼
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 15.5),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              alignment: Alignment.center,
                            ),
                            child: Text(
                              "취소",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body2,
                                blue100,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        // 세로선
                        VerticalDivider(
                          width: 1.0,
                          thickness: 0.5,
                        ),
                        // 저장 버튼
                        Expanded(
                          child: TextButton(
                            onPressed: () {
                              widget.onSaved(selectedValue);
                              Navigator.of(context).pop();
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 15.5),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              alignment: Alignment.center,
                            ),
                            child: Text(
                              "저장",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body2,
                                blue100,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// 라디오 스타일 선택용 위젯
class _ModeRadioTile extends StatelessWidget {
  final String label;
  final String description;
  final bool selected;
  final VoidCallback onTap;
  final Color selectedColor;
  final bool isLight;

  const _ModeRadioTile({
    required this.label,
    required this.description,
    required this.selected,
    required this.onTap,
    required this.selectedColor,
    required this.isLight,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2.0, right: 12),
            child: Semantics(
              label: selected ? "라디오박스 선택됨" : "라디오박스 선택 안됨",
              child: SvgPicture.asset(
                'assets/icons/${isLight ? "light" : "dark"}/radio_${selected ? "active" : "inactive"}.svg',
                width: 35,
                height: 35,
              ),
            ),
          ),
          // 텍스트
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.button1,
                    isLight ? grey900 : white,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body7,
                    isLight ? grey600 : grey300,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
