import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/card_board.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/notice/component/card_board_manual.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/notice/repository/notice_category_repository.dart';
import 'package:plandar/notice/repository/notice_repository.dart';
import 'package:plandar/notice/model/notice_category_model.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';

import '../../../common/components/info/text_not_access.dart';

class ManualScreen extends ConsumerStatefulWidget {
  const ManualScreen({super.key});

  @override
  ConsumerState<ManualScreen> createState() => _ManualScreen();
}

class _ManualScreen extends ConsumerState<ManualScreen> {
  final _scrollController = ScrollController();
  int tabId = 0;

  bool? isLink; // 상태 추가 (null: 로딩중, true/false: 응답완료)

  Future<void> _getZimusaLink() async {
    try {
      final response = await ref.read(memberRepositoryProvider).zimusaCheck();
      setState(() {
        isLink = response.data!.isLink; // 상태 업데이트
      });
    } on DioException catch (e) {
      print("내 정보 조회 에러 ${e.response!.data["message"]}");
      setState(() {
        isLink = false; // 에러 발생 시 기본값 false 처리
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getZimusaLink();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(manualCategoryProvider.notifier).loadCategories();
      ref.read(manualProvider.notifier).refresh(categoryId: tabId.toString());
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      ref.read(manualProvider.notifier).loadMore(categoryId: tabId.toString());
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(manualProvider.notifier).refresh(categoryId: tabId.toString());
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

    ref.read(manualProvider.notifier).refresh(categoryId: tabId.toString());
  }

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(manualCategoryProvider);
    final manualState = ref.watch(manualProvider);
    final isLoading = categoryState.isLoading || manualState.isLoading;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              if (!categoryState.isLoading && categoryState.categories.isNotEmpty)
                _CategoryComp(state: categoryState),
              const Gap(5.0),
              if (categoryState.isLoading)
                Expanded(child: Container())
              else if (manualState.manuals.isEmpty)
                // 4) 공지 리스트가 비어 있으면 접근 권한 메시지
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
                            final item = manualState.manuals[index];
                            final itemMap = item.toJson();
                            final pItem = NoticeListItemModel.fromJson(itemMap);
                            return CardBoardManual.fromModel(
                              noticeModel: pItem,
                              requestTutor: false,
                              onPress: (int id) async {
                                loggerNoStack.d("클릭한 타입은 뭔가요?: ${pItem.type}");
                                await context.pushNamed(
                                  homeDetailRouteName,
                                  pathParameters: {
                                    "id": "$id",
                                    "categoryName": "${pItem.categoryName}",
                                  },
                                  extra: {
                                    "type": pItem.type,
                                  },
                                );
                                ref
                                    .read(manualProvider.notifier)
                                    .refresh(categoryId: tabId.toString());
                              },
                            );
                          },
                          separatorBuilder: (_, index) {
                            return const Gap(5.0);
                          },
                          itemCount: manualState.manuals.length,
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
      floatingActionButton: isLink == true
          ? Semantics(
              child: FloatingActionButton(
                onPressed: () async {
                  context.pushNamed(zimusaRouteName, queryParameters: {
                    "zimusaLoginType": "normal",
                  });
                },
                shape: const CircleBorder(),
                backgroundColor: Colors.transparent,
                child: Semantics(
                  label: "지무사",
                  child: Lottie.asset(
                    width: 70,
                    height: 70,
                    'assets/animations/btn_zimusa_third.json',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            )
          : null, // false 또는 null이면 버튼을 표시하지 않음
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

class ManualState {
  final List<NoticeListItemModel> manuals;
  final bool isLoading;
  final int currentPage;

  ManualState({
    this.manuals = const [],
    this.isLoading = false,
    this.currentPage = 0,
  });

  ManualState copyWith({
    List<NoticeListItemModel>? manuals,
    bool? isLoading,
    int? currentPage,
  }) {
    return ManualState(
      manuals: manuals ?? this.manuals,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class ManualNotifier extends StateNotifier<ManualState> {
  ManualNotifier() : super(ManualState());

  Future<void> loadMore({String? categoryId}) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final newPage = state.currentPage + 1;
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.paginatePost(
        categoryId: categoryId == "0" ? null : categoryId,
        type: "MANUAL",
        page: newPage,
      );

      if (response.data != null) {
        state = state.copyWith(
          manuals: [...state.manuals, ...response.data!.contents],
          currentPage: newPage,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("게시글 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> refresh({String? categoryId}) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.paginatePost(
        categoryId: categoryId == "0" ? null : categoryId,
        type: "MANUAL",
        page: 0,
      );

      if (response.data != null) {
        state = state.copyWith(
          manuals: response.data!.contents,
          currentPage: 0,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("게시글 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final manualProvider = StateNotifierProvider<ManualNotifier, ManualState>(
  (ref) => ManualNotifier(),
);

class ManualCategoryState {
  final List<TopTabBarModel> categories;
  final bool isLoading;

  ManualCategoryState({
    this.categories = const [],
    this.isLoading = false,
  });

  ManualCategoryState copyWith({
    List<TopTabBarModel>? categories,
    bool? isLoading,
  }) {
    return ManualCategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ManualCategoryNotifier extends StateNotifier<ManualCategoryState> {
  ManualCategoryNotifier() : super(ManualCategoryState());

  Future<void> loadCategories() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeCategoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getNoticeCategory(type: "MANUAL");
      loggerNoStack.w("메뉴얼 카테고리 조회: ${response.data}");
      loggerNoStack.w("메뉴얼 카테고리 조회: ${response.data?.length}");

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
      loggerNoStack.e("카테고리 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final manualCategoryProvider = StateNotifierProvider<ManualCategoryNotifier, ManualCategoryState>(
  (ref) => ManualCategoryNotifier(),
);
