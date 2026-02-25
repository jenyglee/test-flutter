// lib/archive/pages/file_screen.dart

import 'dart:math';

import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/card_board_grid.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_categories_model.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:plandar/common/view/more/archive/provider/archive_provider.dart';
import 'package:plandar/common/view/more/archive/template/contract_template.dart';
import 'package:plandar/common/view/more/archive/template/design_template.dart';

class FileScreen extends ConsumerStatefulWidget {
  const FileScreen({super.key});

  @override
  ConsumerState<FileScreen> createState() => _FileScreenState();
}

class _FileScreenState extends ConsumerState<FileScreen> {
  final ScrollController _scrollController = ScrollController();
  int selectedCategoryId = 0;
  bool _isInitialLoad = true; // 초기 로드 플래그

  // 스크롤 이벤트 쓰로틀링
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 300),
    initialValue: null,
  );

  @override
  void initState() {
    super.initState();

    // 스크롤 리스너 추가
    _scrollController.addListener(_onScroll);

    // 쓰로틀 리스너 설정
    _scrollThrottle.values.listen((_) {
      _loadMore();
    });
  }

  @override
  void dispose() {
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
    loggerNoStack.d('로드하자');
    final archiveState = ref.read(archiveListProvider);
    if (!archiveState.last && !archiveState.isLoading) {
      ref.read(archiveListProvider.notifier).fetchArchiveList(
            categoryId: selectedCategoryId,
            isLoadMore: true,
          );
    } else {
      loggerNoStack.d('더 이상 로드할 데이터가 없거나 이미 로딩 중입니다.');
    }
  }

  void onCategoryChanged(int id) {
    if (id == selectedCategoryId) return;

    setState(() {
      selectedCategoryId = id;
    });

    // 1) 기존 아카이브 리스트 초기화
    ref.read(archiveListProvider.notifier).clearArchives();

    // 2) 새로운 카테고리 첫 페이지 가져오기
    ref.read(archiveListProvider.notifier).refreshArchiveList(
          categoryId: selectedCategoryId,
        );

    // 3) 스크롤 최상단 이동
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoriesState = ref.watch(archiveCategoriesProvider);
    final archiveState = ref.watch(archiveListProvider);
    loggerNoStack.d('카테고리 error 상태: ${categoriesState.error}');

    // archiveState의 에러 여부에 따라 앱바 타입 결정
    final headerType = archiveState.error != null
        ? HeaderType.back_with_center_title
        : HeaderType.back_center_title_search;

    // 초기 로드 시 첫 번째 카테고리 설정
    if (_isInitialLoad &&
        categoriesState is AsyncData<List<ArchiveCategoriesModel>> &&
        categoriesState.value.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          selectedCategoryId = categoriesState.value.first.archiveCategoryId;
          _isInitialLoad = false;
        });
        // 첫 번째 카테고리에 대한 아카이브 목록 가져오기
        ref.read(archiveListProvider.notifier).fetchArchiveList(
              categoryId: selectedCategoryId,
              isLoadMore: false,
            );
        loggerNoStack.d('Initial category set: $selectedCategoryId');
      });
    }

    // 선택된 카테고리의 thumbnailExposureYn 값 가져오기
    bool isDesign = false;
    if (categoriesState is AsyncData<List<ArchiveCategoriesModel>> && selectedCategoryId != 0) {
      final selectedCategory = categoriesState.value.firstWhere(
        (category) => category.archiveCategoryId == selectedCategoryId,
        orElse: () => ArchiveCategoriesModel(
          archiveCategoryId: 0,
          name: '',
          thumbnailExposureYn: false,
        ),
      );
      isDesign = selectedCategory.thumbnailExposureYn;
    }

    return Scaffold(
      appBar: Header(
        type: headerType,
        title: "자료실",
        onTap: () {
          context.pushNamed(searchRouteName);
        },
        onBack: () {
          context.pop();
        },
      ),
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // 카테고리 탭 바를 SliverPersistentHeader로 감싸기
            categoriesState.when(
              data: (categories) {
                if (categories.isEmpty) {
                  return SliverToBoxAdapter(child: SizedBox.shrink());
                }
                // 시스템 폰트 크기에 따라 동적으로 높이 계산
                final textScale = MediaQuery.textScalerOf(context).scale(16);
                final dynamicHeight = textScale * 2 < 30 ? 45.0 : textScale * 2 + 15.0;
                return SliverPersistentHeader(
                  pinned: true, // 고정 여부 설정
                  delegate: _SliverAppBarDelegate(
                    minHeight: dynamicHeight, // 동적 최소 높이
                    maxHeight: dynamicHeight, // 동적 최대 높이 (고정하려면 동일하게 설정)
                    child: Container(
                      color: black,
                      child: TopTabBar(
                        tabList: categories.map((category) {
                          return TopTabBarModel(
                            categoryId: category.archiveCategoryId,
                            name: category.name,
                          );
                        }).toList(),
                        onPress: onCategoryChanged,
                        id: selectedCategoryId,
                      ),
                    ),
                  ),
                );
              },
              loading: () => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (error, stack) => SliverToBoxAdapter(
                child: Container(),
              ),
            ),

            // 간격
            SliverToBoxAdapter(child: Gap(10)),

            // 아카이브 리스트
            archiveState.error != null
                ? SliverFillRemaining(
                    hasScrollBody: false, // 스크롤을 비활성화하여 화면이 비어있을 때만 사용
                    child: Center(
                      child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."),
                    ),
                  )
                : (archiveState.archives.isEmpty
                    ? SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."),
                        ),
                      )
                    : _buildCombinedArchiveList(archiveState.archives, isDesign)),

            // 로딩 인디케이터 하단에 표시
            if (archiveState.isLoading && archiveState.archives.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 디자인 템플릿과 계약 템플릿을 구분하여 아카이브 리스트를 빌드하는 메서드
  Widget _buildCombinedArchiveList(List<ArchiveModel> contents, bool isDesign) {
    loggerNoStack.d('isDesign : $isDesign');
    if (isDesign) {
      // DesignTemplate을 표시 (SliverGrid로 변경)
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final archive = contents[index];
              loggerNoStack.d("Building Design item at index $index: ${archive.title}");
              return CardBoardGrid(
                key: ValueKey(archive.archiveId),
                title: archive.title,
                imgUrl: archive.thumbnailUrl ?? "",
                categoryName: archive.categoryName,
                id: archive.archiveId,
                onPress: onPress,
              );
            },
            childCount: contents.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 한 행에 두 개의 아이템 배치
            crossAxisSpacing: 8.0, // 아이템 간 가로 간격
            mainAxisSpacing: 4.0, // 아이템 간 세로 간격
          ),
        ),
      );
    } else {
      // ContractTemplate을 SliverList로 표시
      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final archiveInfo = contents[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ContractTemplate(
                model: archiveInfo,
                onPress: onPress,
              ),
            );
          },
          childCount: contents.length,
        ),
      );
    }
  }

  void onPress(int id, String categoryName) {
    loggerNoStack.d('id: $id');
    loggerNoStack.d('categoryName: $categoryName');
    context.pushNamed(
      fileDetailRouteName,
      pathParameters: {
        "id": id.toString(),
        "categoryName": categoryName,
      },
    );
    // 아이템 클릭 시 처리 로직, 예: 상세 페이지로 이동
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
