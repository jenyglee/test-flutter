import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notice/component/card_board_manual.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/notice/repository/notice_category_repository.dart';
import 'package:plandar/notice/repository/notice_repository.dart';
import 'package:plandar/common/logging/logger.dart';

class LearningResourcesCenterScreen extends ConsumerStatefulWidget {
  final String type;
  final String title;

  const LearningResourcesCenterScreen({
    super.key,
    this.type = "DTOA",
    this.title = "D to A 교육자료실",
  });

  @override
  ConsumerState<LearningResourcesCenterScreen> createState() => _LearningResourcesCenterScreen();
}

class _LearningResourcesCenterScreen extends ConsumerState<LearningResourcesCenterScreen> {
  final _scrollController = ScrollController();
  int tabId = 0;

  bool? isLink; // 상태 추가 (null: 로딩중, true/false: 응답완료)



  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dtoACategoryProvider.notifier).loadCategories(type: widget.type);
      ref.read(dtoAProvider.notifier).refresh(categoryId: tabId.toString(), type: widget.type);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }


  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      ref.read(dtoAProvider.notifier).loadMore(categoryId: tabId.toString(), type: widget.type);
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(dtoAProvider.notifier).refresh(categoryId: tabId.toString(), type: widget.type);
  }

  void changeTab(int id) {
    setState(() {
      tabId = id;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    } else {
      // _scrollController가 연결될 때까지 기다립니다.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      });
    }

    ref.read(dtoAProvider.notifier).refresh(categoryId: tabId.toString(), type: widget.type);
  }

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(dtoACategoryProvider);
    final dtoAState = ref.watch(dtoAProvider);
    final isLoading = categoryState.isLoading || dtoAState.isLoading;

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: widget.title,
        onBack: () => context.pop(),
      ),

      body: Stack(
        children: [
          Column(
            children: [
              if (!categoryState.isLoading && categoryState.categories.isNotEmpty)
                _CategoryComp(state: categoryState),
              const Gap(5.0),
              if (categoryState.isLoading)
                Expanded(child: Container())
              else if (dtoAState.archives.isEmpty)
              // 교육자료 리스트가 비어 있으면 접근 권한 메시지
                Expanded(
                  child: FutureBuilder(
                    future: Future.delayed(const Duration(milliseconds: 200)),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return const TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다.");
                      } else {
                        return Container(); // 빈 위젯 (또는 로딩 위젯)
                      }
                    },
                  ),
                )
              else
                Expanded(
                  child: RefreshIndicator(
                    color: blue200,
                    onRefresh: _handleRefresh,
                    child: Stack(
                      children: [
                        ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          controller: _scrollController,
                          itemBuilder: (_, index) {
                            final item = dtoAState.archives[index];
                            final itemMap = item.toJson();
                            final pItem = NoticeListItemModel.fromJson(itemMap);
                            return CardBoardManual.fromModel(
                              noticeModel: pItem,
                              requestTutor: false,
                              onPress: (int id) async {
                                loggerNoStack.d("클릭한 타입은 뭔가요?: ${pItem.type}");
                                await context.pushNamed(
                                  moreLearningResourcesCenterDetailRouteName,
                                  queryParameters: {
                                    "id": "$id",
                                    "categoryName": "${pItem.categoryName}",
                                  },
                                );
                                ref
                                    .read(dtoAProvider.notifier)
                                    .refresh(categoryId: tabId.toString(), type: widget.type);
                              },
                            );
                          },
                          separatorBuilder: (_, index) {
                            return const Gap(5.0);
                          },
                          itemCount: dtoAState.archives.length,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (isLoading) Container()
          // LoadingRotate()
        ],
      ),
    );
  }

  Widget _CategoryComp({required state}) {
    if (state.categories.isEmpty)
      return const Expanded(child: Text("카테고리 조회 에러"));
    else
      return TopTabBar(
        tabList: state.categories,
        onPress: changeTab,
        id: tabId,
      );
  }
}

class DtoAState {
  final List<NoticeListItemModel> archives;
  final bool isLoading;
  final int currentPage;

  DtoAState({
    this.archives = const [],
    this.isLoading = false,
    this.currentPage = 0,
  });

  DtoAState copyWith({
    List<NoticeListItemModel>? archives,
    bool? isLoading,
    int? currentPage,
  }) {
    return DtoAState(
      archives: archives ?? this.archives,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class DtoANotifier extends StateNotifier<DtoAState> {
  DtoANotifier() : super(DtoAState());

  Future<void> loadMore({String? categoryId, String type = "DTOA"}) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final newPage = state.currentPage + 1;
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.paginatePost(
        categoryId: categoryId == "0" ? null : categoryId,
        type: type,
        page: newPage,
      );

      if (response.data != null) {
        state = state.copyWith(
          archives: [...state.archives, ...response.data!.contents],
          currentPage: newPage,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("D to A 교육자료 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> refresh({String? categoryId, String type = "DTOA"}) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.paginatePost(
        categoryId: categoryId == "0" ? null : categoryId,
        type: type,
        page: 0,
      );

      if (response.data != null) {
        state = state.copyWith(
          archives: response.data!.contents,
          currentPage: 0,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("D to A 교육자료 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final dtoAProvider = StateNotifierProvider<DtoANotifier, DtoAState>(
      (ref) => DtoANotifier(),
);

class DtoACategoryState {
  final List<TopTabBarModel> categories;
  final bool isLoading;

  DtoACategoryState({
    this.categories = const [],
    this.isLoading = false,
  });

  DtoACategoryState copyWith({
    List<TopTabBarModel>? categories,
    bool? isLoading,
  }) {
    return DtoACategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class DtoACategoryNotifier extends StateNotifier<DtoACategoryState> {
  DtoACategoryNotifier() : super(DtoACategoryState());

  Future<void> loadCategories({String type = "DTOA"}) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeCategoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getNoticeCategory(type: type);
      loggerNoStack.w("D to A 카테고리 조회: ${response.data}");
      loggerNoStack.w("D to A 카테고리 조회: ${response.data?.length}");

      if (response.data != null && response.data!.isNotEmpty) {
        final categories = [
          TopTabBarModel(categoryId: 0, name: '전체', exposureOrder: 1),
          ...response.data!,
        ];
        state = state.copyWith(categories: categories, isLoading: false);
      } else {
        state = state.copyWith(categories: [], isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("D to A 카테고리 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final dtoACategoryProvider = StateNotifierProvider<DtoACategoryNotifier, DtoACategoryState>(
      (ref) => DtoACategoryNotifier(),
);
