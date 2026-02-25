import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/member/view/login/component/check_box_custom_in_login.dart';

class MarketingOrderBottomBar extends StatelessWidget {
  final bool isChecked;
  final ValueChanged<bool?> onCheckboxChanged;
  final VoidCallback onWritePress;

  const MarketingOrderBottomBar({
    Key? key,
    required this.isChecked,
    required this.onCheckboxChanged,
    required this.onWritePress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60, // 전체 높이를 60으로 고정
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: backColor2, // 배경색
        border: Border(
          top: BorderSide(
            color: grey600, // 원하는 border 색상
            width: 0.5, // border 두께
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Gap(5),
          // 왼쪽 영역을 Expanded로 감싸서 남은 공간만큼만 사용하도록 함
          Expanded(
            child: InkWell(
              onTap: () => onCheckboxChanged(!isChecked),
              child: Row(
                children: [
                  CheckBoxCustomInLogin(
                    label: "",
                    onCheck: onCheckboxChanged,
                    isChecked: isChecked,
                  ),
                  const SizedBox(width: 2),
                  // 텍스트에 Expanded와 overflow 설정을 적용해 공간 부족 시 말줄임 처리
                  Expanded(
                    child: Text(
                      '내가 작성한 글만보기',
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 오른쪽 영역: 글쓰기 버튼은 그대로 유지
          ElevatedButton(
            onPressed: onWritePress,
            style: ElevatedButton.styleFrom(
              backgroundColor: blue500,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Semantics(
                  label: "글쓰기",
                  child: SvgPicture.asset(
                    'assets/icons/${Theme.of(context).brightness == Brightness.light ? "light" : "dark"}/pencil.svg',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '글쓰기',
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
