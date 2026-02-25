import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notice/component/card_board_manual.dart';
import 'package:plandar/notice/component/card_board_search.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/notice/repository/notice_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/card_board_model.dart';
import 'package:plandar/common/components/info/card_board.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/network/api_router.dart';

class SearchScreen extends StatefulWidget {
  final String searchType;

  const SearchScreen({
    super.key,
    required this.searchType,
  });

  @override
  _SearchScreen createState() => _SearchScreen();
}

class _SearchScreen extends State<SearchScreen> {
  List<NoticeListItemModel> _items = []; // 리스트 관리 변수
  String searchValue = "";
  final _scrollController = ScrollController();
  int _currentPage = 0;
  bool _loadingMore = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("SearchScreen initState 실행");
    // 초기 데이터 로딩 (검색어가 있을 때만)
    if (searchValue.isNotEmpty) {
      searchNotice();
    }
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        searchValue = value;
        _currentPage = 0;
        _items.clear(); // 기존 리스트 초기화
      });
      searchNotice(); // 새로운 검색 결과 로딩
    });
  }

  Future<void> searchNotice() async {
    if (searchValue.isEmpty) {
      setState(() {
        _items = [];
      });
      return;
    }

    loggerNoStack.w("검색값 : $searchValue");
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response =
          await repository.searchNotice2(target: searchValue, page: _currentPage.toString());
      print("response.data!.contents ${response.data!.contents ?? "null"}");
      if (response.data != null && response.data!.contents != null) {
        setState(() {
          if (_currentPage == 0) {
            _items = response.data!.contents; // 검색 시작 시 기존 데이터 초기화
          } else {
            _items.addAll(response.data!.contents); // 추가 데이터 삽입
          }
        });
      }
    } on DioException catch (e) {
      print("게시글 조회 에러: ${e.response!.data["message"]}");
    }
  }

  void _onScroll() {
    if (!_loadingMore &&
        _scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      _loadMore(); // 스크롤 끝에 도달하면 데이터 추가 로딩
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore) return; // 이미 로딩 중이면 중복 요청 방지
    setState(() {
      _loadingMore = true;
    });
    try {
      final newPage = _currentPage + 1; // 페이지 번호 증가
      loggerNoStack.i(newPage);
      _currentPage = newPage;
      await searchNotice(); // 새로운 페이지 데이터 로딩
    } catch (e) {
      print("Error loading more data: $e");
    } finally {
      setState(() {
        _loadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_input_with_search,
        value: searchValue,
        onChange: (String value) {
          _onSearchChanged(value);
        },
        onTap: () {
          searchNotice();
        },
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        child: _items.isEmpty
            ? Center(
                child: searchValue.isEmpty
                    ? TextNotFound(value: "검색 결과가 없습니다.") // 검색어가 없을 때
                    : TextNotFound(value: "검색 결과가 없습니다."), // 검색 결과가 없을 때
              )
            : Column(
                children: [
                  Gap(30.0),
                  Expanded(
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: _items.length + (_loadingMore ? 1 : 0), // 로딩 인디케이터를 위한 아이템 추가
                      itemBuilder: (_, index) {
                        if (index == _items.length) {
                          return Center(child: CircularProgressIndicator()); // 로딩 인디케이터
                        }
                        final item = _items[index];
                        final itemMap = item.toJson();
                        final pItem = NoticeListItemModel.fromJson(itemMap);
                        if (pItem.type == "POST")
                          return CardBoardSearch.fromModel(
                            isReadView: false,
                            model: pItem,
                            onPress: (int id) {
                              context.pushNamed(
                                homeDetailRouteName,
                                pathParameters: {
                                  "id": "$id",
                                  "categoryName": "${pItem.categoryName}"
                                },
                                extra: {
                                  "type": pItem.type,
                                },
                              );
                            },
                            isTopDivider: index == 0,
                          );
                        else
                          return CardBoardSearch.fromModel(
                            isReadView: false,
                            model: pItem,
                            onPress: (int id) {
                              if (pItem.type == "POST" || pItem.type == "MANUAL") {
                                context.pushNamed(homeDetailRouteName, pathParameters: {
                                  "id": "$id",
                                  "categoryName": "${pItem.categoryName}"
                                }, extra: {
                                  "type": pItem.type,
                                });
                              } else {
                                context.pushNamed(fileDetailRouteName, pathParameters: {
                                  "id": "$id",
                                  "categoryName": "${pItem.categoryName}"
                                });
                              }
                            },
                            isTopDivider: index == 0,
                          );
                      },
                      separatorBuilder: (_, index) {
                        // Add a divider if isReadView is true
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0), // Adjust the padding as needed
                          child: Divider(
                            color: grey600,
                            thickness: 0.3,
                            height: 0.3,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
