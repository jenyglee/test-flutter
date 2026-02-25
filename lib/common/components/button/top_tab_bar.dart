import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/notice/model/notice_category_model.dart';

class TopTabBar extends StatefulWidget {
  final List<TopTabBarModel> tabList;
  final void Function(int id) onPress;
  final int id;

  const TopTabBar({
    super.key,
    required this.tabList,
    required this.onPress,
    required this.id,
  });

  /// 이 컴포넌트가 어떤 높이로 렌더링되는지 외부에서 조회할 수 있는 helper
  static double preferredHeight(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(16);
    return textScale * 2 < 30 ? 30 : textScale * 2;
  }

  @override
  State<TopTabBar> createState() => _TopTabBarState();
}

class _TopTabBarState extends State<TopTabBar> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late int value;
  late double _fixedHeight;

  // 마지막 탭 클릭 시각 기록용
  DateTime? _lastTapTime;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.tabList.length, vsync: this); // 탭 수를 조정하세요.
    setState(() {
      value = widget.id;
    });
  }

  @override
  void didUpdateWidget(covariant TopTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    setState(() {
      value = widget.id;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 폰트 스케일에 따라 한 번만 높이 계산
    final textScale = MediaQuery.textScalerOf(context).scale(16);
    _fixedHeight = textScale * 2 < 30 ? 30 : textScale * 2;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Container(
          alignment: Alignment.topLeft,
          child: TabBar(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            controller: _tabController,
            tabs: widget.tabList.map((tab) {
              return Tab(
                height: _fixedHeight, // 한 번 계산된 값
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 18.0),
                  decoration: BoxDecoration(
                    color: value == tab.categoryId ? blue200 : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    tab.name,
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.button3, value == tab.categoryId ? Colors.white : grey300),
                  ),
                ),
              );
            }).toList(),
            onTap: (index) {
              final now = DateTime.now();
              if (_lastTapTime == null ||
                  now.difference(_lastTapTime!) >= Duration(milliseconds: 150)) {
                _lastTapTime = now;
                final selected = widget.tabList[index];
                widget.onPress(selected.categoryId);
              }
            },
            isScrollable: true,
            indicator: BoxDecoration(),
            indicatorPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            unselectedLabelColor: Colors.white,
            tabAlignment: TabAlignment.start,
            dividerHeight: 0,
            labelPadding: const EdgeInsets.symmetric(horizontal: 3.5, vertical: 5.0),
            labelColor: blue100,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
