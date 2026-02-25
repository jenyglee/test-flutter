import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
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

class LegalAdviceScreen extends ConsumerStatefulWidget {
  const LegalAdviceScreen({super.key});

  @override
  ConsumerState<LegalAdviceScreen> createState() => _LegalAdviceScreenState();
}

class _LegalAdviceScreenState extends ConsumerState<LegalAdviceScreen> {
  final _scrollController = ScrollController();
  int tabId = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(legalAdviceCategoryProvider.notifier).loadCategories();
      ref.read(legalAdviceProvider.notifier).refresh(categoryId: tabId.toString());
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      ref.read(legalAdviceProvider.notifier).loadMore(categoryId: tabId.toString());
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(legalAdviceProvider.notifier).refresh(categoryId: tabId.toString());
  }

  void changeTab(int id) {
    setState(() {
      tabId = id;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      });
    }

    ref.read(legalAdviceProvider.notifier).refresh(categoryId: tabId.toString());
  }

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(legalAdviceCategoryProvider);
    final legalAdviceState = ref.watch(legalAdviceProvider);
    final isLoading = categoryState.isLoading || legalAdviceState.isLoading;

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: '법률 자문 요청',
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        child: Stack(
        children: [
          Column(
            children: [
              if (!categoryState.isLoading && categoryState.categories.isNotEmpty)
                _CategoryComp(state: categoryState),
              const Gap(5.0),
              if (categoryState.isLoading)
                Expanded(child: Container())
              else if (legalAdviceState.notices.isEmpty)
                Expanded(
                  child: FutureBuilder(
                    future: Future.delayed(const Duration(milliseconds: 200)),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return const TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다.");
                      } else {
                        return Container();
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
                            final item = legalAdviceState.notices[index];
                            final itemMap = item.toJson();
                            final pItem = NoticeListItemModel.fromJson(itemMap);
                            return CardBoardManual.fromModel(
                              noticeModel: pItem,
                              requestTutor: false,
                              onPress: (int id) async {
                                loggerNoStack.d("법률 자문 게시글 클릭 타입: ${pItem.type}");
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
                                    .read(legalAdviceProvider.notifier)
                                    .refresh(categoryId: tabId.toString());
                              },
                            );
                          },
                          separatorBuilder: (_, index) {
                            return const Gap(5.0);
                          },
                          itemCount: legalAdviceState.notices.length,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (isLoading) Container()
        ],
        ),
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

// State
class LegalAdviceState {
  final List<NoticeListItemModel> notices;
  final bool isLoading;
  final int currentPage;

  LegalAdviceState({
    this.notices = const [],
    this.isLoading = false,
    this.currentPage = 0,
  });

  LegalAdviceState copyWith({
    List<NoticeListItemModel>? notices,
    bool? isLoading,
    int? currentPage,
  }) {
    return LegalAdviceState(
      notices: notices ?? this.notices,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

// Notifier
class LegalAdviceNotifier extends StateNotifier<LegalAdviceState> {
  LegalAdviceNotifier() : super(LegalAdviceState());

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
        type: "LEGAL_ADVICE",
        page: newPage,
      );

      if (response.data != null) {
        state = state.copyWith(
          notices: [...state.notices, ...response.data!.contents],
          currentPage: newPage,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("법률 자문 게시글 조회 에러: ${e.response!.data["message"]}");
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
        type: "LEGAL_ADVICE",
        page: 0,
      );

      if (response.data != null) {
        state = state.copyWith(
          notices: response.data!.contents,
          currentPage: 0,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } on DioException catch (e) {
      loggerNoStack.e("법률 자문 게시글 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final legalAdviceProvider = StateNotifierProvider<LegalAdviceNotifier, LegalAdviceState>(
  (ref) => LegalAdviceNotifier(),
);

// Category State
class LegalAdviceCategoryState {
  final List<TopTabBarModel> categories;
  final bool isLoading;

  LegalAdviceCategoryState({
    this.categories = const [],
    this.isLoading = false,
  });

  LegalAdviceCategoryState copyWith({
    List<TopTabBarModel>? categories,
    bool? isLoading,
  }) {
    return LegalAdviceCategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// Category Notifier
class LegalAdviceCategoryNotifier extends StateNotifier<LegalAdviceCategoryState> {
  LegalAdviceCategoryNotifier() : super(LegalAdviceCategoryState());

  Future<void> loadCategories() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeCategoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getNoticeCategory(type: "LEGAL_ADVICE");
      loggerNoStack.w("법률 자문 카테고리 조회: ${response.data}");
      loggerNoStack.w("법률 자문 카테고리 조회: ${response.data?.length}");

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
      loggerNoStack.e("법률 자문 카테고리 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final legalAdviceCategoryProvider = StateNotifierProvider<LegalAdviceCategoryNotifier, LegalAdviceCategoryState>(
  (ref) => LegalAdviceCategoryNotifier(),
);
