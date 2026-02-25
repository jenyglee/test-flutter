// lib/common/view/more/request_tutor_visit/request_tutor_visit_screen.dart

import 'dart:math';

import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/view/more/request_tutor_visit/provider/request_tutor_provider.dart';
import 'package:plandar/notice/component/card_board_manual.dart';
import '../model/request_tutor_model.dart';

class RequestTutorVisit extends ConsumerStatefulWidget {
  const RequestTutorVisit({Key? key}) : super(key: key);

  @override
  ConsumerState<RequestTutorVisit> createState() => _RequestTutorVisitState();
}

class _RequestTutorVisitState extends ConsumerState<RequestTutorVisit> {
  final ScrollController _scrollController = ScrollController();
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 300),
    initialValue: null,
  );

  int selectedCategoryId = 0;
  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    // 스크롤 Near-Bottom 감지
    _scrollController.addListener(_onScroll);
    // throttle 로 연속 호출 방지
    _scrollThrottle.values.listen((_) {
      _loadMore();
    });
  }

  @override
  void dispose() {
    // 리스너 및 throttle 해제
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();

    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      loggerNoStack.d('Scroll near bottom, notifying throttle');
      _scrollThrottle.notify(null); // Throttle을 통해 loadMore 호출
    }
  }

  void _loadMore() {
    loggerNoStack.w('Loading more data...');
    final state = ref.read(requestTutorListProvider);
    loggerNoStack
        .d('Current page: ${state.currentPage}, Last: ${state.last}, Loading: ${state.isLoading}');
    if (!state.isLoading && !state.last) {
      ref.read(requestTutorListProvider.notifier).fetchRequestTutorList(
            categoryId: selectedCategoryId,
            isLoadMore: true,
          );
    } else {
      loggerNoStack.f('No more data to load or already loading.');
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(requestTutorListProvider.notifier).fetchRequestTutorList(
          categoryId: selectedCategoryId,
          isLoadMore: false,
        );
  }

  void _onTabChanged(int id) {
    if (id == selectedCategoryId) return;
    setState(() {
      selectedCategoryId = id;
    });
    ref.read(requestTutorListProvider.notifier).refreshRequestTutorList(
          categoryId: id,
        );
    // 스크롤 최상단 이동
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoriesState = ref.watch(requestTutorCategoriesProvider);
    final listState = ref.watch(requestTutorListProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: '방문 강사 요청',
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _handleRefresh,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // 카테고리 탭
              categoriesState.when(
                data: (categories) {
                  // ② 카테고리가 1개 이하라면 빈 Sliver 반환
                  if (categories.length == 1) {
                    return const SliverToBoxAdapter();
                  }
                  if (_isInitialLoad && categories.isNotEmpty) {
                    // 초기 로드: 첫 카테고리 선택 및 데이터 가져오기
                    setState(() {
                      _isInitialLoad = false;
                      selectedCategoryId = categories.first.categoryId;
                    });
                    Future.microtask(() {
                      ref.read(requestTutorListProvider.notifier).fetchRequestTutorList(
                            categoryId: selectedCategoryId,
                            isLoadMore: false,
                          );
                    });
                  }
                  if (categories.length <= 2) {
                    return const SliverToBoxAdapter();
                  } else {
                    loggerNoStack.d('카테고리 탭: ${categories.length}개');
                    return SliverPersistentHeader(
                      pinned: true,
                      delegate: _SliverAppBarDelegate(
                        minHeight: 48,
                        maxHeight: 48,
                        child: Container(
                          color: black,
                          child: TopTabBar(
                            tabList: categories,
                            id: selectedCategoryId,
                            onPress: _onTabChanged,
                          ),
                        ),
                      ),
                    );
                  }
                },
                loading: () => const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
                error: (_, __) => const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: Gap(8)),

              // 리스트 / 빈 화면 / 에러 처리
              if (listState.error != null)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: TextNotAccess(
                      message: '페이지에 대한 접근 권한이 없습니다.',
                    ),
                  ),
                )
              else if (listState.requestTutors.isEmpty && !listState.isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: TextNotAccess(
                      message: '페이지에 대한 접근 권한이 없습니다.',
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = listState.requestTutors[index];
                      final pItem = RequestTutorModel.fromJson(item.toJson());
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: CardBoardManual.fromModel(
                          requestTutorModel: pItem,
                          requestTutor: true,
                          onPress: (int id) async {
                            loggerNoStack.d('아이템 아이디: ${pItem.id}');
                            await context.pushNamed(
                              requestTutorVisitDetail,
                              pathParameters: {
                                'id': '$id',
                                'categoryName': '${pItem.categoryName}',
                              },
                            );
                          },
                        ),
                      );
                    },
                    childCount: listState.requestTutors.length,
                  ),
                ),

              // 페이징 로딩 인디케이터
              if (listState.isLoading && listState.requestTutors.isNotEmpty)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// SliverPersistentHeaderDelegate 구현 (변경 없음)
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  const _SliverAppBarDelegate({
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
  bool shouldRebuild(_SliverAppBarDelegate old) {
    return minHeight != old.minHeight || maxHeight != old.maxHeight || child != old.child;
  }
}
