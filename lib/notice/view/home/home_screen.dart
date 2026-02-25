import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:plandar/common/components/button/top_tab_bar.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/top_tab_bar_model.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/config/fcm/fcm_message_handler.dart';
import 'package:plandar/main.dart';
import 'package:plandar/member/model/zimusa_link_check_model.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/notice/component/card_board_post.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/notice/repository/notice_category_repository.dart';
import 'package:plandar/notice/repository/notice_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/notification/provider/notification_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends ConsumerState<HomeScreen> {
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

  Future<void> _checkMBTIPopup() async {
    final prefs = await SharedPreferences.getInstance();
    final hasShownMBTIPopup = prefs.getBool('hasShownMBTIPopup');
    loggerNoStack.w("현재 홈스크린 mbti 상태: $hasShownMBTIPopup");
    loggerNoStack.w("현재 홈스크린 mbti api 받은 상태: ${ref.read(notificationStateProvider).hasMBTI}");
    loggerNoStack.w("hasShownMBTIPopup: $hasShownMBTIPopup");

    // mounted 상태를 확인하여 dispose된 위젯에 접근하지 않도록 합니다.
    if (!mounted) return;
    await ref.read(categoryProvider.notifier).loadCategories();

    if (!mounted) return;
    await ref.read(noticeProvider.notifier).refresh(categoryId: tabId.toString());

    if (!mounted) return;
    await ref.read(notificationStateProvider.notifier).checkNotifications();

    if (hasShownMBTIPopup == false && ref.read(notificationStateProvider).hasMBTI == false) {
      if (!mounted) return;
      openMBTIPopup();
      await prefs.setBool('hasShownMBTIPopup', true);
    }
  }

  void openMBTIPopup() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return PopupBasic(
            content: "추가 정보 입력 후 더 많은 정보를 확인하세요.",
            buttonTextFirst: "추가 정보 입력",
            onPressFirst: () async {
              context.pushNamed(
                moreMyInfoMbtiRouteName,
                pathParameters: {"mbti": "NONE"},
              );
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('hasShownMBTIPopup', true);
              context.pop();
            },
            buttonTextSecond: "나중에",
            onPressSecond: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('hasShownMBTIPopup', true);
              context.pop();
            },
          );
        });
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    if (Platform.isIOS) {
      MessageHandler.handleInitialMessage(context: context, ref: ref);
    }

    _getZimusaLink();
    _checkMBTIPopup();
    getIsLinkedManyStore();
  }

  /// 다매장 여부 확인
  Future<void> getIsLinkedManyStore() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final isLinkedManyStore = await repository.isLinkedManyStore();
      loggerNoStack.f("다매장 여부: ${isLinkedManyStore.data!.isLink}");
      SharedPreferences prefs = await SharedPreferences.getInstance();

      // SharedPreferences에 값 저장
      await prefs.setBool(LOGIN_CHANGE_KEY, isLinkedManyStore.data!.isLink);

      // LoginChangeNotifier의 상태 업데이트
      await ref
          .read(loginChangeProvider.notifier)
          .updateShowLoginChange(isLinkedManyStore.data!.isLink);
    } catch (e) {
      print("오너 리스트 조회 에러: $e");
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      ref.read(noticeProvider.notifier).loadMore(categoryId: tabId.toString());
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(noticeProvider.notifier).refresh(categoryId: tabId.toString());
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

    ref.read(noticeProvider.notifier).refresh(categoryId: tabId.toString());
  }

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(categoryProvider);
    final noticeState = ref.watch(noticeProvider);
    final initialMsg = ref.watch(initialMessageProvider);

    final isLoading = categoryState.isLoading || noticeState.isLoading;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              if (!categoryState.isLoading && categoryState.categories.isNotEmpty)
                _CategoryComp(
                  state: categoryState,
                ),
              const Gap(5.0),
              if (categoryState.isLoading)
                Expanded(child: Container())
              else if (noticeState.notices.isEmpty)
                // 4) 공지 리스트가 비어 있으면 접근 권한 메시지
                Expanded(
                  child: FutureBuilder(
                    future: Future.delayed(const Duration(milliseconds: 300)),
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
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      controller: _scrollController,
                      itemBuilder: (_, index) {
                        final item = noticeState.notices[index];
                        final itemMap = item.toJson();
                        final pItem = NoticeListItemModel.fromJson(itemMap);
                        return CardBoardPost.fromModel(
                          model: pItem,
                          onPress: (int id) async {
                            loggerNoStack.i("게시글 타입은 뭔가요?: ${pItem.type}");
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
                            ref.read(noticeProvider.notifier).refresh(categoryId: tabId.toString());
                          },
                        );
                      },
                      separatorBuilder: (_, index) {
                        return const Gap(5.0);
                      },
                      itemCount: noticeState.notices.length,
                    ),
                  ),
                ),
            ],
          ),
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
      return const Center(child: Text("카테고리 조회 에러"));
    else
      return TopTabBar(
        tabList: state.categories,
        onPress: changeTab,
        id: tabId,
      );
  }
}

class CategoryState {
  final List<TopTabBarModel> categories;
  final bool isLoading;

  CategoryState({
    this.categories = const [],
    this.isLoading = false,
  });

  CategoryState copyWith({
    List<TopTabBarModel>? categories,
    bool? isLoading,
  }) {
    return CategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class CategoryNotifier extends StateNotifier<CategoryState> {
  CategoryNotifier() : super(CategoryState());

  Future<void> loadCategories() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeCategoryRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    try {
      final response = await repository.getNoticeCategory(type: "POST");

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

final categoryProvider = StateNotifierProvider<CategoryNotifier, CategoryState>(
  (ref) => CategoryNotifier(),
);

class NoticeState {
  final List<NoticeListItemModel> notices;
  final bool isLoading;
  final int currentPage;

  NoticeState({
    this.notices = const [],
    this.isLoading = false,
    this.currentPage = 0,
  });

  NoticeState copyWith({
    List<NoticeListItemModel>? notices,
    bool? isLoading,
    int? currentPage,
  }) {
    return NoticeState(
      notices: notices ?? this.notices,
      isLoading: isLoading ?? this.isLoading,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class NoticeNotifier extends StateNotifier<NoticeState> {
  NoticeNotifier() : super(NoticeState());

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
        type: "POST",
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
        type: "POST",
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
      loggerNoStack.e("게시글 조회 에러: ${e.response!.data["message"]}");
      state = state.copyWith(isLoading: false);
    }
  }
}

final noticeProvider = StateNotifierProvider<NoticeNotifier, NoticeState>(
  (ref) => NoticeNotifier(),
);
