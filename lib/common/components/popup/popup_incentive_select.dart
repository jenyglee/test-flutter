import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class PopupIncentiveSelect extends StatefulWidget {
  final int initialValue;
  final void Function(int selectedValue) onSaved;

  const PopupIncentiveSelect({
    Key? key,
    required this.initialValue,
    required this.onSaved,
  }) : super(key: key);

  @override
  State<PopupIncentiveSelect> createState() => _PopupIncentiveSelectState();
}

class _PopupIncentiveSelectState extends State<PopupIncentiveSelect> {
  late int selectedValue;
  late FixedExtentScrollController scrollController;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
    scrollController =
        FixedExtentScrollController(initialItem: widget.initialValue); // 0~100에서 50번째가 가운데
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, _) {
          final isLight = mode == ThemeMode.light;
          return Center(
            child: Container(
              width: 300,
              decoration: BoxDecoration(
                color: isLight ? Colors.white : grey800,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: Offset(0, 8),
                  )
                ],
              ),
              padding: const EdgeInsets.only(top: 22, bottom: 0, left: 0, right: 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "인센티브 설정",
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.head1,
                      white,
                    ),
                  ),
                  SizedBox(height: 30),
                  Container(
                    height: 170,
                    child: CupertinoPicker(
                      scrollController: scrollController,
                      itemExtent: 38,
                      diameterRatio: 1.2,
                      useMagnifier: true,
                      magnification: 1.1,
                      selectionOverlay: Container(
                        color: isLight ? Colors.grey.withOpacity(0.06) : grey700.withOpacity(0.10),
                      ),
                      onSelectedItemChanged: (int index) {
                        setState(() {
                          selectedValue = index; // 0~100%
                        });
                      },
                      children: List.generate(101, (index) {
                        int value = index;
                        return Center(
                          child: Text(
                            "$value %",
                            style: TextStyle(
                              fontSize: value == selectedValue ? 20 : 17,
                              fontWeight:
                                  value == selectedValue ? FontWeight.bold : FontWeight.normal,
                              color: value == selectedValue
                                  ? (isLight ? grey100 : white)
                                  : (isLight ? grey400 : grey600),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 30),
                  // Divider + IntrinsicHeight + Row + VerticalDivider로 버튼 나누기
                  Divider(
                    color: isLight ? Colors.grey[200] : grey600,
                    height: 0.5,
                    thickness: 1,
                  ),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(vertical: 15.5),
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
                        VerticalDivider(
                          color: isLight ? Colors.grey[200] : grey600,
                          width: 1.0,
                          thickness: 1,
                        ),
                        Expanded(
                          child: TextButton(
                            onPressed: () {
                              widget.onSaved(selectedValue);
                              Navigator.of(context).pop();
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(vertical: 15.5),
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
