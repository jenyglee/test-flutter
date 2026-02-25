import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/contractor/model/contractor_category_model.dart';

class TopContractorTabBar extends StatefulWidget {
  final List<ContractorCategoryModel> tabList;
  final void Function(int id) onPress;
  final int id;

  const TopContractorTabBar({
    Key? key,
    required this.tabList,
    required this.onPress,
    required this.id,
  }) : super(key: key);

  @override
  State<TopContractorTabBar> createState() => _TopContractorTabBarState();
}

class _TopContractorTabBarState extends State<TopContractorTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late int value;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.tabList.length, vsync: this);
    value = widget.id;
  }

  @override
  void didUpdateWidget(covariant TopContractorTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    value = widget.id;
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      // 현재 테마를 복사하고 splashColor와 highlightColor를 투명하게 설정
      data: Theme.of(context).copyWith(
        tabBarTheme: const TabBarThemeData(
          overlayColor: WidgetStatePropertyAll<Color>(Colors.transparent),
        ),
      ),
      child: Container(
        alignment: Alignment.topLeft,
        child: TabBar(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          controller: _tabController,
          tabs: widget.tabList.map((tab) {
            final textScale = MediaQuery.textScalerOf(context).scale(16);

            return Tab(
              height: textScale * 2 < 30 ? 30 : textScale * 2,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 18.0),
                decoration: BoxDecoration(
                  color: value == tab.categoryId ? blue200 : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  tab.name,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.button3,
                    value == tab.categoryId ? Colors.white : grey300,
                  ),
                ),
              ),
            );
          }).toList(),
          onTap: (index) {
            final selectedTab = widget.tabList[index];
            setState(() {
              value = selectedTab.categoryId;
              _tabController.index = index;
            });
            widget.onPress.call(selectedTab.categoryId);
          },
          isScrollable: true,
          indicator: BoxDecoration(),
          indicatorPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          unselectedLabelColor: Colors.white,
          tabAlignment: TabAlignment.start,
          dividerHeight: 0,
          labelPadding: const EdgeInsets.symmetric(horizontal: 3.5, vertical: 5.0),
          labelColor: blue100,
          // Flutter 3.7 이상에서는 TabBar의 overlayColor를 직접 설정할 수 있습니다.
          // 아래 주석을 해제하여 overlayColor를 투명하게 설정할 수 있습니다.
          // overlayColor: MaterialStateProperty.all(Colors.transparent),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
