import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:plandar/notice/view/home/home_screen.dart';
import 'package:plandar/common/layout/bottom_tab_bar.dart';
import 'package:plandar/common/layout/default_layout.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/notice/view/manual/manual_screen.dart';
import 'package:plandar/notice/view/ranking/view/ranking_screen.dart';
import 'package:plandar/splash/view/more/more_screen.dart';
import 'package:plandar/sales/view/staff_screen.dart';

import '../components/popup/popup_toast.dart';

// 있을수도 있고 없을수도 있게 해야하는데..
class RootTab extends StatefulWidget {
  final int initialIndex; // 기본 값 0으로 설정 가능
  const RootTab({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> with SingleTickerProviderStateMixin {
  late TabController controller;
  int index = 0;
  static DateTime? currentBackPressTime;

  @override
  void initState() {
    super.initState();
    // TabController 생성 시 widget.initialIndex를 사용
    controller = TabController(
      length: 5,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
    // state 변수도 초기값을 widget.initialIndex로 설정
    index = widget.initialIndex;

    // 컨트롤러 리스너를 통해 index 업데이트
    controller.addListener(() {
      if (mounted) {
        setState(() {
          index = controller.index;
        });
      }
    });
  }

  void tabListener() {
    setState(() {
      index = controller.index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // [홈, 스태프, 시스템, 더보기]
    final headerList = [
      Header(
        title: null,
        type: HeaderType.quickscroll_with_notification_search,
        value: "HOME",
      ),
      Header(
        title: null,
        type: HeaderType.select_with_qr,
      ),
      Header(
        title: null,
        type: HeaderType.quickscroll_with_notification_search,
        value: "TABLE",
      ),
      Header(
        title: null,
        type: HeaderType.only_sidebar,
      ),
      Header(
        title: null,
        type: HeaderType.only_setting,
      ),
    ];

    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        print("여기는 들어오냐");
        // iOS인 경우 여기서 Refresh가 작동되게끔 해야하는데 이부분을 고려해야한다.
        if (!didPop) {
          await onWillPop();
        }
      },
      child: DefaultLayout(
        appBar: headerList[index],
        child: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          controller: controller,
          children: [
            HomeScreen(),
            StaffScreen(),
            ManualScreen(),
            RankingScreen(),
            MoreScreen(),
          ],
        ),
        bottomNavigationBar: BottomTabBar(
            index: index,
            onTab: (int index) {
              controller.animateTo(index);
            }),
      ),
    );
  }

  Future<bool> onWillPop() async {
    DateTime currentTime = DateTime.now();

    //Statement 1 Or statement2
    if (currentBackPressTime == null ||
        currentTime.difference(currentBackPressTime!) > const Duration(milliseconds: 2000)) {
      currentBackPressTime = currentTime;

      showToast(context, "한 번 더 누르면 앱을 끌 수 있어요.", PopupToastType.normal, 70);

      return false;
    } else {
      SystemNavigator.pop();
      return true;
    }
  }
}
