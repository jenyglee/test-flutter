import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notification/model/notification_model.dart';
import 'package:plandar/notification/repository/notification_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/components/info/card_accordion.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import '../provider/notification_provider.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  bool _loadingMore = false;
  final _scrollController = ScrollController();
  int _currentPage = 0;
  List<NotificationItemModel> notifications = [];
  bool _hasMoreData = true; // 추가 데이터 여부를 확인하기 위한 변수

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetchNotifications(); // 초기 데이터를 로드합니다.
  }

  Future<void> _fetchNotifications() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NotificationRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.getNotifications(page: _currentPage);
      if (response.data != null && response.data!.contents.isNotEmpty) {
        setState(() {
          notifications.addAll(response.data!.contents);
          _hasMoreData = response.data!.contents.isNotEmpty;
        });
      } else {
        setState(() {
          _hasMoreData = false;
        });
      }
    } on DioException catch (e) {
      print("게시글 조회 에러: ${e.response?.data["message"] ?? e.message}");
    }
  }

  void _fetchIsInquiry(int id) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NotificationRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.putReadNotifications(memberPushNotificationId: id);
      loggerNoStack.f("알림 조회여부 확인");
      loggerNoStack.f(response.code);
    } on DioException catch (e) {
      print("조회 여부 변경 에러 : ${e.response?.data["message"] ?? e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        ref.read(notificationStateProvider.notifier).checkNotifications();
        context.pop();
        return false;
      },
      child: Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "알림",
          onBack: () async {
            ref.read(notificationStateProvider.notifier).checkNotifications();
            context.pop();
          },
        ),
        body: notifications.isEmpty
            ? Center(
                child: FutureBuilder(
                  future: Future.delayed(Duration(milliseconds: 400)),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Container(); // 로딩 인디케이터 표시
                    } else {
                      return TextNotFound(value: '새로운 알림이 없습니다');
                    }
                  },
                ),
              )
            : NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scrollInfo) {
                  if (!_loadingMore &&
                      scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent &&
                      _hasMoreData) {
                    _loadMore();
                  }
                  return false;
                },
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: notifications.length + (_loadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == notifications.length) {
                      return LoadingRotate();
                    }
                    return Column(
                      children: [
                        CardAccordion(
                          onPress: _fetchIsInquiry,
                          value: notifications[index],
                        ),
                        Gap(5.0),
                      ],
                    );
                  },
                ),
              ),
      ),
    );
  }

  void _onScroll() {
    if (!_loadingMore &&
        _scrollController.offset > _scrollController.position.maxScrollExtent - 400 &&
        _hasMoreData) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMoreData) return; // 이미 로딩 중이거나 추가 데이터가 없는 경우 중복 요청 방지
    setState(() {
      _loadingMore = true; // 로딩 중 상태로 설정
    });
    _currentPage++; // 페이지 번호 증가
    await _fetchNotifications(); // 새로운 데이터 로드
    setState(() {
      _loadingMore = false; // 로딩 완료 후 상태 재설정
    });
  }
}
