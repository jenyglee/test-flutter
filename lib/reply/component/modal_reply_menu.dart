import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/reply/model/modal_reply_menu_item_model.dart';

class ModalReplyMenu extends StatelessWidget {
  // 하단 모달 제목
  final String title;
  // 메뉴버튼 눌렀을 때 뜨는 하단 모달에 들어갈 버튼 리스트
  final List<ModalReplyMenuItemModel> selectList;

  const ModalReplyMenu({
    super.key,
    required this.title,
    required this.selectList,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.28,
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          decoration: BoxDecoration(
            color: backColor2,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _header(context: context, mode: mode),
              ScrollContainer(
                selectList: selectList,
              )
            ],
          ),
        );
      },
    );
  }

  Widget _header({required BuildContext context, required ThemeMode mode}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
            ),
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: SvgPicture.asset(
                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg",
              ),
            )
          ],
        ),
        Container(
          width: double.infinity,
          height: 1.0,
          color: grey100,
        )
      ],
    );
  }
}

class ScrollContainer extends StatelessWidget {
  final List<ModalReplyMenuItemModel> selectList;

  const ScrollContainer({
    super.key,
    required this.selectList,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: ListView.builder(
            itemCount: selectList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: selectList[index].onPress,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10.0),
                  alignment: Alignment.center,
                  child: Text(
                    selectList[index].value,
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.head3, selectList[index].color),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
