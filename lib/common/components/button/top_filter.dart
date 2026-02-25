import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/model/top_filter_model.dart';
import 'package:plandar/common/style/text_style.dart';

class TopFilter extends StatelessWidget {
  final List<TopFilterModel> selectList;
  final String current;
  final void Function(String id) onPress;

  const TopFilter({
    super.key,
    required this.selectList,
    required this.current,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            // 모달 내부에 표시할 내용을 여기에 구현합니다.
            return ModalBottom(
              selectList: selectList,
              current: current,
              onPress: onPress,
            );
          },
        );
      },
      child: Row(
        children: [
          Text(
            "전체 보기",
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
          ),
          Gap(5.0),
          Semantics(
            label: "열기",
            child: SvgPicture.asset('assets/icons/dark/arrow_s_bottom.svg'),
          )
        ],
      ),
    );
  }
}

class ModalBottom extends StatelessWidget {
  final List<TopFilterModel> selectList;
  final String current;
  final void Function(String id) onPress;

  const ModalBottom({
    super.key,
    required this.selectList,
    required this.current,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      decoration: BoxDecoration(
        color: backColor2,
        borderRadius: BorderRadius.only(
          // 상단에 radius 적용
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "원하는 정보를 선택해 주세요.",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Semantics(
                  label: "닫기",
                  child: SvgPicture.asset("assets/icons/dark/close_l_active.svg"),
                ),
              )
            ],
          ),
          Container(
            width: double.infinity,
            height: 1.0,
            color: grey100,
          ),
          ScrollContainer(selectList: selectList, current: current, onPress: onPress)
        ],
      ),
    );
  }
}

class ScrollContainer extends StatelessWidget {
  final List<TopFilterModel> selectList;
  final String current;
  final void Function(String id) onPress;

  const ScrollContainer({
    super.key,
    required this.selectList,
    required this.current,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    List<TopFilterModel> itemsWithAll = [TopFilterModel("all", '전체보기')] + selectList;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: ListView.builder(
          itemCount: itemsWithAll.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.pop(context);
                onPress(itemsWithAll[index].id);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                alignment: Alignment.center,
                child: Text(
                  itemsWithAll[index].value,
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3,
                      itemsWithAll[index].id == current ? blue100 : Colors.white),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
