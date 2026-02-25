import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart'; // 컬러 파일
import 'package:plandar/common/style/text_style.dart'; // 텍스트 스타일 파일
import 'package:plandar/store/model/owner_list_model.dart';

class ButtonTooltip extends StatelessWidget {
  final ThemeMode mode; // ThemeMode 인자 추가
  final List<Owner> owners; // OwnerListModel 객체 리스트

  const ButtonTooltip({
    Key? key,
    required this.mode, // 인자로 받은 mode
    required this.owners, // 인자로 받은 OwnerListModel 리스트
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 시스템 글자 크기 스케일 값 가져오기
    final circleScale = MediaQuery.textScalerOf(context).scale(16);

    return PopupMenuButton<int>(
      color: backColor2,
      padding: EdgeInsets.zero,
      splashRadius: 0,
      onSelected: (value) {
        // 선택된 메뉴에 대한 동작 정의
      },
      offset: Offset(110, 10), // 팝업 메뉴가 버튼 아래에 위치하도록 조정
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      itemBuilder: (context) => [
        for (int i = 0; i < owners.length; i++) // OwnerListModel 리스트 반복
          PopupMenuItem<int>(
            enabled: false,
            padding: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
            value: i,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: backColor2,
                // 배열 길이와 위치에 따라 borderRadius 다르게 설정
              ),
              child: Row(
                children: [
                  Semantics(
                    label: "${owners[i].ownerStatus == "MAIN_OWNER" ? "본인 표시" : "왕관"}",
                    child: SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/${owners[i].ownerStatus == "MAIN_OWNER" ? "crown_gold" : "crown_silver"}.svg'),
                  ), // MAIN_OWNER는 금색, SUB_OWNER는 은색
                  Gap(3.0),
                  Text(
                    '${owners[i].name} ${owners[i].mbti}', // 리스트에서 owner 정보 출력
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body5,
                      white,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 4), // 패딩 적용
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(15.0), // 모서리 둥글게
          border: Border.all(
            color: Colors.grey[300]!, // 외곽선 색상 설정
          ),
        ),
        child: Row(
          children: [
            const Gap(4.0),
            Semantics(
              label: "사람들 아이콘",
              child: SvgPicture.asset(
                'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/group_default.svg',
              ),
            ),
            const Gap(4.0),
            Container(
              width: circleScale,
              height: circleScale,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: grey300,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Text(
                "${owners.length}", // 오너 리스트 길이 출력
                style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body6,
                  backColor2,
                ).copyWith(
                  fontWeight: FontWeight.w700,
                  height: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
