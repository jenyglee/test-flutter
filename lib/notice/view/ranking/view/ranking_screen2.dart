// import 'dart:math';
//
// import 'package:debounce_throttle/debounce_throttle.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:gap/gap.dart';
// import 'package:plandar/common/components/button/top_tab_bar.dart';
// import 'package:plandar/common/components/info/rank_board.dart';
// import 'package:plandar/common/components/info/rank_board_country.dart';
// import 'package:plandar/common/const/colors.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:plandar/common/const/custom_theme.dart';
// import 'package:plandar/common/model/top_tab_bar_model.dart';
// import 'package:plandar/common/style/text_style.dart';
// import 'package:plandar/common/logging/logger.dart';
// import 'package:plandar/notice/view/ranking/model/ranking_categories_model.dart';
// import 'package:plandar/notice/view/ranking/model/ranking_model.dart';
//
// final Random random = Random();
//
// List<RankingCategoriesModel> categories = [
//   RankingCategoriesModel(id: 1, name: "매출짱", code: "SALES"),
//   RankingCategoriesModel(id: 2, name: "인기짱", code: "HEADKER"),
//   RankingCategoriesModel(id: 3, name: "역사짱", code: "WORKING"),
//   RankingCategoriesModel(id: 4, name: "쇼핑짱", code: "SHOPPING"),
//   RankingCategoriesModel(id: 5, name: "전국 오대짱", code: "COUNTRY"),
// ];
//
// List<RankingModel> dummyList = List.generate(14, (index) {
//   return RankingModel(
//     order: "${index + 1}",
//     gapOrder: random.nextInt(5) - 2, // -2에서 +2 사이의 값
//     branName: "branName${index + 1}",
//     storeName: "storeName${index + 1}",
//     nickname: "nickname${index + 1}",
//     percent: "${random.nextInt(100)}%", // 0%에서 99% 사이
//     amount: "\$${random.nextInt(1000)}", // $0에서 $999 사이
//     city: "city${random.nextInt(100)}", // city0에서 city99 사이
//     isDeadline: random.nextBool(),
//   );
// });
//
// class RankingScreen extends ConsumerStatefulWidget {
//   const RankingScreen({super.key});
//
//   @override
//   ConsumerState<RankingScreen> createState() => _RankingScreen();
// }
//
// class _RankingScreen extends ConsumerState<RankingScreen> {
//   final ScrollController _scrollController = ScrollController();
//   int selectedCategoryId = 1;
//   bool _isInitialLoad = true; // 초기 로드 플래그
//
// // 스크롤 이벤트 쓰로틀링
//   final Throttle<void> _scrollThrottle = Throttle<void>(
//     Duration(milliseconds: 300),
//     initialValue: null,
//   );
//
//   @override
//   void initState() {
//     super.initState();
//
// // 스크롤 리스너 추가
//     _scrollController.addListener(_onScroll);
//
// // 쓰로틀 리스너 설정
//     _scrollThrottle.values.listen((_) {
//       _loadMore();
//     });
//   }
//
//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _onScroll() {
//     if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
//       loggerNoStack.d('Scroll near bottom, notifying throttle');
//       _scrollThrottle.notify(null); // Throttle을 통해 loadMore 호출
//     }
//   }
//
//   void _loadMore() {
//     loggerNoStack.d('로드하자');
// // ✨임시 주석✨
// // final archiveState = ref.read(archiveListProvider);
// // if (!archiveState.last && !archiveState.isLoading) {
// //   ref.read(archiveListProvider.notifier).fetchArchiveList(
// //         categoryId: selectedCategoryId,
// //         isLoadMore: true,
// //       );
// // } else {
// //   loggerNoStack.d('더 이상 로드할 데이터가 없거나 이미 로딩 중입니다.');
// // }
//   }
//
//   void onCategoryChanged(int id) {
// // 선택된 카테고리의 코드 로그 출력
//     String code = categories.firstWhere((category) => category.id == id).code;
//     loggerNoStack.d('Selected category code: $code');
//
//     if (id == selectedCategoryId) return; // 동일 카테고리 선택 시 무시
//     setState(() {
//       selectedCategoryId = id;
//     });
//
// // 선택된 카테고리에 대한 아카이브 목록 초기화 및 첫 페이지 가져오기
// // ✨임시 주석✨
// // ref.read(archiveListProvider.notifier).refreshArchiveList(
// //       categoryId: selectedCategoryId,
// //     );
//
// // 스크롤을 최상단으로 이동
//     if (_scrollController.hasClients) {
//       _scrollController.jumpTo(0);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
// // ✨임시 주석✨
// // final archiveState = ref.watch(archiveListProvider);
// //
// // // 초기 로드 시 첫 번째 카테고리 설정
// // if (_isInitialLoad &&
// //     categoriesState is AsyncData<List<ArchiveCategoriesModel>> &&
// //     categoriesState.value.isNotEmpty) {
// //   WidgetsBinding.instance.addPostFrameCallback((_) {
// //     setState(() {
// //       selectedCategoryId = categoriesState.value.first.archiveCategoryId;
// //       _isInitialLoad = false;
// //     });
// //     // 첫 번째 카테고리에 대한 아카이브 목록 가져오기
// //     ref.read(archiveListProvider.notifier).fetchArchiveList(
// //       categoryId: selectedCategoryId,
// //       isLoadMore: false,
// //     );
// //     loggerNoStack.d('Initial category set: $selectedCategoryId');
// //   });
// // }
// //
// // // 선택된 카테고리의 thumbnailExposureYn 값 가져오기
// // bool isDesign = false;
// // if (categoriesState is AsyncData<List<ArchiveCategoriesModel>> && selectedCategoryId != 0) {
// //   final selectedCategory = categoriesState.value.firstWhere(
// //         (category) => category.archiveCategoryId == selectedCategoryId,
// //     orElse: () => ArchiveCategoriesModel(
// //       archiveCategoryId: 0,
// //       name: '',
// //       thumbnailExposureYn: false,
// //     ),
// //   );
// //   isDesign = selectedCategory.thumbnailExposureYn;
// // }
//
//     return ValueListenableBuilder<ThemeMode>(
//       valueListenable: CustomThemeMode.themeMode,
//       builder: (context, mode, child) {
//         return Scaffold(
//           body: SafeArea(
//             child: Column(
//               children: [
//                 Expanded(
//                   child: CustomScrollView(
//                     controller: _scrollController,
//                     slivers: [
//                       SliverPersistentHeader(
//                         pinned: true, // 고정 여부 설정
//                         delegate: _SliverAppBarDelegate(
//                           minHeight: 45.0, // 최소 높이
//                           maxHeight: 45.0, // 최대 높이 (고정하려면 동일하게 설정)
//                           child: Container(
//                             color: black,
//                             child: TopTabBar(
//                               tabList: categories.map((category) {
//                                 return TopTabBarModel(
//                                   categoryId: category.id,
//                                   name: category.name,
//                                 );
//                               }).toList(),
//                               onPress: onCategoryChanged,
//                               id: selectedCategoryId,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SliverToBoxAdapter(
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 10.0),
//                           child: Column(
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   SvgPicture.asset(
//                                     "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_left.svg",
//                                   ),
//                                   Gap(15.0),
//                                   Text("2024년 3월",
//                                       style: PlandarTextStyles.getTextStyle(
//                                           PlandarTextStyle.head2, grey300)),
//                                   Gap(15.0),
//                                   SvgPicture.asset(
//                                     "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg",
//                                   ),
//                                 ],
//                               ),
//                               Gap(8.0),
//                               Text("매일 오전, 전일까지의 실 결제 매출(카드, 현금, 통장, 네이버 등) 합산 금액에 따라 순위가 변경됩니다.",
//                                   style: PlandarTextStyles.getTextStyle(
//                                       PlandarTextStyle.body10, grey400))
//                             ],
//                           ),
//                         ),
//                       ),
//                       SliverToBoxAdapter(
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 18.0),
//                             decoration: BoxDecoration(
//                               color: backColor2,
//                               borderRadius: BorderRadius.circular(10.0),
//                             ),
//                             child: Column(
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 26.0),
//                                   child: Row(
//                                     children: [
//                                       Container(
//                                         width: 62,
//                                         height: 62,
//                                         decoration: BoxDecoration(
//                                           color: grey700,
//                                           borderRadius: BorderRadius.circular(31.0),
//                                         ),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               "99",
//                                               style: PlandarTextStyles.getTextStyle(
//                                                   PlandarTextStyle.head1),
//                                             ),
//                                             Text(
//                                               "위",
//                                               style: PlandarTextStyles.getTextStyle(
//                                                   PlandarTextStyle.head2),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                       Gap(11.0),
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         mainAxisAlignment: MainAxisAlignment.center,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Text("99",
//                                                   style: PlandarTextStyles.getTextStyle(
//                                                       PlandarTextStyle.head1)),
//                                               Text("월 최종 순위입니다",
//                                                   style: PlandarTextStyles.getTextStyle(
//                                                       PlandarTextStyle.head3)),
//                                             ],
//                                           ),
//                                           Text(
//                                             "열정과 노력이 빛났던 한 달,\n다음 달에도 힘차게 도전해요! 화이팅 ✨",
//                                             style: PlandarTextStyles.getTextStyle(
//                                                 PlandarTextStyle.body7, grey300),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Gap(10.0),
//                                 Container(child: Divider(height: 1.0, indent: 9.0)),
//                                 Gap(15.0),
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 23.0, right: 17.0),
//                                   child: RankBoard(
//                                     type: RankBoardType.total,
//                                     upDownCount: 99,
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       _buildCombinedRankingList(dummyList, selectedCategoryId == 5 ? true : false),
// // 랭킹 리스트
// // ✨임시 주석✨
// // archiveState.error != null
// //     ? SliverFillRemaining(
// //         hasScrollBody: false, // 스크롤을 비활성화하여 화면이 비어있을 때만 사용
// //         child: Center(
// //           child: TextNotFound(value: "페이지에 대한 접근 권한이 없습니다."),
// //         ),
// //       )
// //     : (archiveState.archives.isEmpty
// //         ? SliverFillRemaining(
// //             hasScrollBody: false,
// //             child: Center(
// //               child: TextNotFound(value: "페이지에 대한 접근 권한이 없습니다."),
// //             ),
// //           )
// //         : _buildCombinedRankingList(archiveState.archives, isDesign)),
//
// // 로딩 인디케이터 하단에 표시
// // ✨임시 주석✨
// // if (archiveState.isLoading && archiveState.archives.isNotEmpty)
// //   SliverToBoxAdapter(
// //     child: Padding(
// //       padding: const EdgeInsets.all(16.0),
// //       child: Center(child: CircularProgressIndicator()),
// //     ),
// //   ),
//                     ],
//                   ),
//                 ),
//                 if (selectedCategoryId != 5)
//                   RankBoard(
//                     type: RankBoardType.my,
//                     rankCount: 50,
//                     upDownCount: 1,
//                   )
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
// // 디자인 템플릿과 계약 템플릿을 구분하여 아카이브 리스트를 빌드하는 메서드
//   Widget _buildCombinedRankingList(List<RankingModel> contents, bool isCountry) {
//     print("isCountry ${isCountry}");
//     if (isCountry)
//       return SliverPadding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         sliver: SliverList(
//           delegate: SliverChildBuilderDelegate(
//             (context, index) {
//               final item = contents[index];
// // loggerNoStack.d("Building Design item at index $index: ${archive.title}");
//               return Column(
//                 children: [
//                   Container(
//                     color: backColor2,
//                     padding: const EdgeInsets.only(left: 6.0, right: 12.0, top: 25.0, bottom: 25.0),
//                     child: RankBoardCountry(
//                       key: ValueKey(item.order),
//                     ),
//                   ),
//                   Gap(6.0),
//                 ],
//               );
//             },
//             childCount: contents.length,
//           ),
//         ),
//       );
//     else
//       return SliverPadding(
//         padding: const EdgeInsets.symmetric(horizontal: 32.0),
//         sliver: SliverList(
//           delegate: SliverChildBuilderDelegate(
//             (context, index) {
//               final item = contents[index];
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 16.0),
//                 child: RankBoard(
//                   key: ValueKey(item.order),
//                   type: RankBoardType.normal,
//                   rankCount: int.parse(item.order),
//                   upDownCount: item.gapOrder,
//                 ),
//               );
//             },
//             childCount: contents.length,
//           ),
//         ),
//       );
//
// // ✨임시 주석✨
// // if (isTotal) {
// //   // DesignTemplate을 표시 (SliverGrid로 변경)
// //   return SliverPadding(
// //     padding: const EdgeInsets.symmetric(horizontal: 16.0),
// //     sliver: SliverGrid(
// //       delegate: SliverChildBuilderDelegate(
// //             (context, index) {
// //           final archive = contents[index];
// //           loggerNoStack.d("Building Design item at index $index: ${archive.title}");
// //           return CardBoardGrid(
// //             key: ValueKey(archive.archiveId),
// //             title: archive.title,
// //             imgUrl: archive.thumbnailUrl ?? "",
// //             categoryName: archive.categoryName,
// //             id: archive.archiveId,
// //             onPress: onPress,
// //           );
// //         },
// //         childCount: contents.length,
// //       ),
// //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //         crossAxisCount: 2, // 한 행에 두 개의 아이템 배치
// //         crossAxisSpacing: 8.0, // 아이템 간 가로 간격
// //         mainAxisSpacing: 4.0, // 아이템 간 세로 간격
// //       ),
// //     ),
// //   );
// // } else {
// //   // ContractTemplate을 SliverList로 표시
// //   return SliverList(
// //     delegate: SliverChildBuilderDelegate(
// //           (context, index) {
// //         final archiveInfo = contents[index];
// //         return Padding(
// //           padding: const EdgeInsets.only(bottom: 8.0),
// //           child: ContractTemplate(
// //             model: archiveInfo,
// //             onPress: onPress,
// //           ),
// //         );
// //       },
// //       childCount: contents.length,
// //     ),
// //   );
// // }
//   }
// }
//
// // SliverPersistentHeaderDelegate 구현
// class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
//   final double minHeight;
//   final double maxHeight;
//   final Widget child;
//
//   _SliverAppBarDelegate({
//     required this.minHeight,
//     required this.maxHeight,
//     required this.child,
//   });
//
//   @override
//   double get minExtent => minHeight;
//
//   @override
//   double get maxExtent => max(maxHeight, minHeight);
//
//   @override
//   Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return SizedBox.expand(child: child);
//   }
//
//   @override
//   bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
//     return maxHeight != oldDelegate.maxHeight ||
//         minHeight != oldDelegate.minHeight ||
//         child != oldDelegate.child;
//   }
// }
