import 'dart:math';
import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/rank_board.dart';
import 'package:plandar/common/components/info/rank_board_country.dart';
import 'package:plandar/common/components/info/ranking_data_preparing.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/notice/view/ranking/model/ranking_categories_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_model.dart';
import 'package:plandar/notice/view/ranking/model/ranking_popup_model.dart';
import 'package:plandar/notice/view/ranking/provider/ranking_provider.dart';

import 'ranking_summary.dart';

// 기존 카테고리 및 더미 데이터
final Random random = Random();

List<RankingCategoriesModel> categories = [
  RankingCategoriesModel(id: 1, name: "매출짱", code: "SALES"),
  RankingCategoriesModel(id: 2, name: "인기짱", code: "HEADKER"),
  RankingCategoriesModel(id: 3, name: "역사짱", code: "WORKING"),
  RankingCategoriesModel(id: 4, name: "지역짱", code: "COUNTRY"),
];

List<RankingModel> dummyList = List.generate(14, (index) {
  return RankingModel(
    order: "${index + 1}",
    gapOrder: random.nextInt(5) - 2, // -2에서 +2 사이의 값
    brandName: "branName${index + 1}",
    storeName: "storeName${index + 1}",
    nickname: "nickname${index + 1}",
    percent: "${random.nextInt(100)}%", // 0%에서 99% 사이
    amount: "\$${random.nextInt(1000)}", // $0에서 $999 사이
    // city: "city${random.nextInt(100)}", // city0에서 city99 사이
    // isDeadline: random.nextBool(),
  );
});

class RankingScreen extends ConsumerStatefulWidget {
  const RankingScreen({super.key});

  @override
  ConsumerState<RankingScreen> createState() => _RankingScreen();
}

class _RankingScreen extends ConsumerState<RankingScreen> {
  final ScrollController _scrollController = ScrollController();
  int selectedCategoryId = 1;
  bool _isInitialLoad = true; // 초기 로드 플래그

  // New state variables for year and month
  late int selectedYear;
  late int selectedMonth;

  // 새로운 변수: API 완료 후 표시할 연도/월
  late int displayedYear;
  late int displayedMonth;

  // 스크롤 이벤트 쓰로틀링
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 300),
    initialValue: null,
  );

  // 팝업이 이미 표시되었는지 여부를 추적
  bool _isPopupShown = false;

  // 로딩 상태 변수 추가
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();

    // 현재 날짜로 초기화
    final now = DateTime.now();
    selectedYear = now.year;
    selectedMonth = now.month;

    // 초기 표시 값은 선택된 값과 동일하게 설정
    displayedYear = selectedYear;
    displayedMonth = selectedMonth;

    // 스크롤 리스너 추가
    _scrollController.addListener(_onScroll);

    // 쓰로틀 리스너 설정
    _scrollThrottle.values.listen((_) {
      _loadMore();
    });

    // 페이지 진입 시 데이터 로드
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // 헬퍼 메서드: yearMonth 형식 변경
  String _formatYearMonth(int year, int month) {
    return "$year-${month.toString().padLeft(2, '0')}";
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      loggerNoStack.d('Scroll near bottom, notifying throttle');
      _scrollThrottle.notify(null); // Throttle을 통해 loadMore 호출
    }
  }

  void _loadMore() {
    loggerNoStack.d('로드하자');
    final rankingState = ref.read(rankingListProvider);
    if (rankingState.last == false && !rankingState.isLoading) {
      final type = _getTypeByCategoryId(selectedCategoryId);
      final yearMonth = _formatYearMonth(selectedYear, selectedMonth);

      ref.read(rankingListProvider.notifier).getRankingList(
            type: type,
            yearMonth: yearMonth,
            page: rankingState.currentPage + 1,
            isLoadMore: true,
          );
    } else {
      loggerNoStack.d('더 이상 로드할 데이터가 없거나 이미 로딩 중입니다.');
    }
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoadingData = true;
    });
    try {
      final type = _getTypeByCategoryId(selectedCategoryId);
      final yearMonth = _formatYearMonth(selectedYear, selectedMonth);

      await ref.read(rankingListProvider.notifier).getRankingStatus(
            type: type,
            yearMonth: yearMonth,
          );
      if (selectedCategoryId != 4 && selectedCategoryId != 3) {
        await ref.read(rankingListProvider.notifier).getDeadlinePopup(
              type: type,
            );
      }

      await ref.read(rankingListProvider.notifier).getRankingList(
            type: type,
            yearMonth: yearMonth,
            page: 0,
            isLoadMore: false,
          );

      if (selectedCategoryId != 4 && selectedCategoryId != 3) {
        await ref.read(rankingListProvider.notifier).getMyRanking(
              type: type,
              yearMonth: yearMonth,
            );
      }

      _checkAndShowPopup();

      setState(() {
        displayedYear = selectedYear;
        displayedMonth = selectedMonth;
      });
    } finally {
      setState(() {
        _isLoadingData = false;
      });
    }
  }

  void onCategoryChanged(int id) async {
    // 선택된 카테고리의 코드 로그 출력
    String code = categories.firstWhere((category) => category.id == id).code;
    loggerNoStack.d('Selected category code: $code');

    if (id == selectedCategoryId) return; // 동일 카테고리 선택 시 무시
    setState(() {
      selectedCategoryId = id;
      _isPopupShown = false; // 카테고리 변경 시 팝업 표시 가능하도록 초기화
    });

    // 선택된 카테고리에 대한 데이터 로드
    await _loadData();

    // 스크롤을 최상단으로 이동
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  // Methods to handle month navigation
  Future<void> _decrementMonth() async {
    setState(() {
      if (selectedMonth > 1) {
        selectedMonth -= 1;
      } else {
        selectedMonth = 12;
        selectedYear -= 1;
      }
      _isPopupShown = false; // 월 변경 시 팝업 표시 가능하도록 초기화
    });

    loggerNoStack.i("Selected Date: $selectedYear년 ${selectedMonth}월");

    // 데이터 로드
    await _loadData();
  }

  Future<void> _incrementMonth() async {
    setState(() {
      if (selectedMonth < 12) {
        selectedMonth += 1;
      } else {
        selectedMonth = 1;
        selectedYear += 1;
      }
      _isPopupShown = false; // 월 변경 시 팝업 표시 가능하도록 초기화
    });

    loggerNoStack.i("Selected Date: $selectedYear년 ${selectedMonth}월");

    // 데이터 로드
    await _loadData();
  }

  // 타입을 카테고리 ID로부터 결정하는 헬퍼 메서드
  String _getTypeByCategoryId(int categoryId) {
    return categories.firstWhere((category) => category.id == categoryId).code;
  }

  // 팝업 표시 여부 확인 및 표시
  void _checkAndShowPopup() {
    loggerNoStack.d("팝업 표시 여부 확인");
    final rankingState = ref.read(rankingListProvider);
    final popup = rankingState.deadlinePopup;

    if (popup?.isPopup == true) {
      loggerNoStack.d("팝업 표시 되는건가");
      _isPopupShown = true; // 팝업이 표시되었음을 표시
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (selectedCategoryId != 4) {
          _showDeadlinePopup(popup!);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;
    final rankingState = ref.watch(rankingListProvider);

    // errorCode 확인을 위한 로그 추가
    loggerNoStack.d('현재 errorCode: ${rankingState.errorCode}');
    rankingState.rankingStatus?.hasData == false
        ? loggerNoStack.d('hasData: false')
        : loggerNoStack.d('hasData: true');
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Fixed TopTabBar
                Container(
                  color: black,
                  child: TopTabBar(
                    tabList: categories.map((category) {
                      return TopTabBarModel(
                        categoryId: category.id,
                        name: category.name,
                      );
                    }).toList(),
                    onPress: onCategoryChanged,
                    id: selectedCategoryId,
                  ),
                ),

                // Fixed Month Navigation and Text
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 16.0),
                  child: Column(
                    children: [
                      if (selectedCategoryId != 3 &&
                          rankingState.errorCode != "C006" &&
                          !_isLoadingData)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // 좌측 화살표 버튼
                            IconButton(
                              icon: Semantics(
                                label: "이전 월",
                                child: SvgPicture.asset(
                                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_left.svg",
                                  color: (selectedYear > 2025 ||
                                          (selectedYear == 2025 && selectedMonth > 1))
                                      ? null
                                      : grey400, // 비활성화 시 회색
                                ),
                              ),
                              onPressed: (selectedYear > 2025 ||
                                      (selectedYear == 2025 && selectedMonth > 1))
                                  ? _decrementMonth
                                  : null, // 비활성화 조건
                            ),
                            const Gap(3.0),
                            // 선택된 연도와 월 표시
                            Text(
                              "$selectedYear년 ${selectedMonth}월",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.head2,
                                grey300,
                              ),
                            ),
                            const Gap(3.0),
                            // 우측 화살표 버튼
                            IconButton(
                              icon: Semantics(
                                label: "다음 월",
                                child: SvgPicture.asset(
                                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg",
                                  color: (selectedYear < currentYear) ||
                                          (selectedYear == currentYear &&
                                              selectedMonth < currentMonth)
                                      ? null
                                      : grey400,
                                ),
                              ),
                              onPressed: (selectedYear < currentYear) ||
                                      (selectedYear == currentYear && selectedMonth < currentMonth)
                                  ? _incrementMonth
                                  : null,
                            ),
                          ],
                        ),
                      const Gap(2.0),
                      if (rankingState.rankingStatus?.hasData ?? false)
                        Text(
                          getRankChangeText(selectedCategoryId),
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body10,
                            grey400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      if (selectedCategoryId != 4 && rankingState.myRanking?.isDeadline == false)
                        const Gap(15.0),
                    ],
                  ),
                ),

                // Conditional Main Content with Loading Overlay
                const Gap(15.0),
                Expanded(
                  child: Stack(
                    children: [
                      Builder(
                        builder: (context) {
                          if (rankingState.rankingStatus?.hasData == false) {
                            // 데이터가 없는 경우
                            return Center(
                              child: RankingDataPreparing(
                                value: "랭킹 데이터 준비중입니다.",
                              ),
                            );
                          } else if (rankingState.errorCode == "C006") {
                            // 접근 권한이 없는 경우
                            return Center(
                              child: TextNotAccess(
                                  message: "페이지에 대한 접근 권한이 없습니다.\n지점 연동 후 서비스 이용이 가능합니다."),
                            );
                          } else {
                            // 정상적으로 데이터가 있는 경우
                            return CustomScrollView(
                              controller: _scrollController,
                              slivers: [
                                // Ranking Summary (if applicable)
                                if (selectedCategoryId != 4 &&
                                    selectedCategoryId != 3 &&
                                    rankingState.myRanking?.isDeadline == true)
                                  SliverToBoxAdapter(
                                    child: RankingSummary(
                                      month: "$displayedMonth",
                                      description: "최종 순위입니다",
                                      message: "열정과 노력이 빛났던 한 달,\n다음 달에도 힘차게 도전해요! 화이팅 ✨",
                                      rankCount: rankingState.myRanking?.order ?? "0",
                                      upDownCount: rankingState.myRanking?.gapOrder ?? 0,
                                      brandName: rankingState.myRanking?.brandName ?? "",
                                      storeName: rankingState.myRanking?.storeName ?? "",
                                      nickname: rankingState.myRanking?.nickname ?? "",
                                      percent: rankingState.myRanking?.percent ?? "0",
                                      amount: rankingState.myRanking?.amount ?? "0",
                                      mode: mode,
                                      categoryId: selectedCategoryId,
                                    ),
                                  ),

                                // Combined Ranking List
                                _buildCombinedRankingList(
                                    rankingState.rankings, selectedCategoryId == 4),

                                // Loading Indicator (하단 로드 모어 인디케이터)
                                if (rankingState.isLoading && rankingState.rankings.isNotEmpty)
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Center(child: Container()),
                                    ),
                                  ),
                              ],
                            );
                          }
                        },
                      ),
                      // 로딩 중일 때 전체 영역에 로딩 인디케이터 오버레이 추가
                      if (_isLoadingData)
                        Positioned.fill(
                          child: Container(
                            color: mode == ThemeMode.light
                                ? Colors.white.withOpacity(0.7)
                                : Colors.black.withOpacity(0.7),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Fixed RankBoard (if applicable)
                if (rankingState.rankingStatus?.hasData == true) ...[
                  if ((selectedCategoryId != 4 && rankingState.myRanking?.isDeadline == false) ||
                      (selectedCategoryId == 3))
                    RankBoard(
                      type: RankBoardType.my,
                      rankCount: int.parse(rankingState.myRanking?.order ?? "0"),
                      upDownCount: rankingState.myRanking?.gapOrder ?? 0,
                      brandName: rankingState.myRanking?.brandName ?? "",
                      storeName: rankingState.myRanking?.storeName ?? "",
                      nickname: rankingState.myRanking?.nickname ?? "",
                      percent: rankingState.myRanking?.percent ?? "0",
                      amount: rankingState.myRanking?.amount ?? "0",
                      categoryId: selectedCategoryId,
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  // 디자인 템플릿과 계약 템플릿을 구분하여 랭킹 리스트를 빌드하는 메서드
  Widget _buildCombinedRankingList(List<RankingModel> contents, bool isCountry) {
    loggerNoStack.d("isCountry $isCountry");
    loggerNoStack.d("_buildCombinedRankingList : contents $contents");

    if (isCountry) {
      // Check if all items have the necessary data
      bool isDataComplete = contents.every((item) =>
          item.order.isNotEmpty &&
          item.brandName.isNotEmpty &&
          item.storeName.isNotEmpty &&
          item.nickname.isNotEmpty &&
          item.percent.isNotEmpty &&
          item.amount.isNotEmpty &&
          (item.city != null && item.city!.isNotEmpty));

      if (!isDataComplete) {
        // Data is not fully loaded; return an empty sliver to prevent flicker
        return SliverToBoxAdapter(child: Container());
      }

      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final item = contents[index];
              return Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: backColor2,
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    padding: const EdgeInsets.only(left: 6.0, right: 12.0, top: 10.0, bottom: 10.0),
                    child: RankBoardCountry(
                      key: ValueKey(item.order),
                      order: item.order,
                      brandName: item.brandName,
                      storeName: item.storeName,
                      nickname: item.nickname,
                      percent: item.percent,
                      amount: item.amount,
                      city: item.city ?? "",
                    ),
                  ),
                  Gap(6.0),
                ],
              );
            },
            childCount: contents.length,
          ),
        ),
      );
    } else {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final item = contents[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: RankBoard(
                  key: ValueKey(item.order),
                  type: RankBoardType.normal,
                  rankCount: int.parse(item.order),
                  upDownCount: item.gapOrder ?? 0,
                  brandName: item.brandName,
                  storeName: item.storeName,
                  nickname: item.nickname,
                  percent: item.percent,
                  amount: item.amount,
                  categoryId: selectedCategoryId,
                  // 기타 필요한 필드 추가
                ),
              );
            },
            childCount: contents.length,
          ),
        ),
      );
    }
  }

  void _showDeadlinePopup(RankingPopupModel popup) {
    if (selectedCategoryId != 4)
      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return PopupBasic(
            title: "${popup.ranking}",
            content: "축하합니다\n당신의 더 많은 성공과 성장을 응원합니다!",
            buttonTextFirst: "확인",
            onPressFirst: () {
              context.pop();
            },
          );
        },
      );
  }

  String getRankChangeText(int categoryId) {
    switch (categoryId) {
      case 2:
        return "매일 오전, 전일까지의 시술 누적 건수(제품, 회원권, 티켓 판매 제외 등)에 따라 순위가 변경됩니다.";
      case 3:
        return "매일 오전, 브랜드 계열사 최초 위촉일부터 현재까지의 누적일수에 따라 순위가 변경됩니다.";
      default:
        return "매일 오전, 전일까지의 실 결제 매출(카드, 현금, 통장, 네이버 등) 합산 금액에 따라 순위가 변경됩니다.";
    }
  }
}

// SliverPersistentHeaderDelegate 구현
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => max(maxHeight, minHeight);

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
