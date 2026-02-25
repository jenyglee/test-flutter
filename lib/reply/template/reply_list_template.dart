import 'dart:async';

import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/notice/view/home/home_detail_screen.dart';
import 'package:plandar/reply/component/reply_card.dart';
import 'package:plandar/reply/component/reply_input.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/provider/comment_list_provider.dart';

final sortOrderProvider = StateProvider<String>((ref) => "POPULARITY");

class ReplyListTemplate extends ConsumerStatefulWidget {
  final ScrollController scrollController;
  final void Function(int commentId, int? writerId) onReplyTap;
  final void Function(
          int commentId, bool isSelfReply, int? writerId, int? parentReplyId, String writerNickname)
      onPressMenu;
  final modalContext;

  const ReplyListTemplate({
    super.key,
    required this.scrollController,
    required this.onReplyTap,
    required this.onPressMenu,
    required this.modalContext,
  });

  @override
  ConsumerState<ReplyListTemplate> createState() => _CommentMainTemplateState();
}

class _CommentMainTemplateState extends ConsumerState<ReplyListTemplate> {
  bool isLoadingDialogOpen = false;
  bool isListenerAttached = false;

  // 페이지를 관리하기 위한 변수
  int currentPage = 0;

  // Throttle 설정
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 3000),
    initialValue: null,
  );

  StreamSubscription? _scrollThrottleSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Ensure widget is still mounted before proceeding
      if (!mounted) return;

      ref.read(sortOrderProvider.notifier).state = "POPULARITY";
      await _fetchComments(); // 최초에 0 페이지 불러오기

      // 스크롤 리스너 추가
      if (!isListenerAttached) {
        widget.scrollController.addListener(_onScroll);
        isListenerAttached = true;
      }

      // Assign the subscription to the variable for proper cancellation
      _scrollThrottleSubscription = _scrollThrottle.values.listen((_) async {
        if (!mounted) return; // Check if the widget is still mounted
        await _fetchComments(); // 스크롤이 끝에 도달할 때 페이지 증가 후 호출
      });
    });
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    _scrollThrottleSubscription?.cancel(); // Properly cancel the subscription
    // _scrollThrottle.dispose(); // 이 라인을 제거합니다.
    super.dispose();
  }

  // 스크롤 이벤트 핸들러
  void _onScroll() {
    if (widget.scrollController.offset > widget.scrollController.position.maxScrollExtent - 400) {
      _scrollThrottle.notify(null); // Throttle을 통해 _fetchComments 호출
    }
  }

  // 댓글 목록을 가져오는 함수
  Future<void> _fetchComments() async {
    // Check if the widget is still mounted before proceeding
    if (!mounted) return;

    String noticeId = ref.read(noticeIdProvider.notifier).state;
    String sortOrder = ref.read(sortOrderProvider);

    try {
      // 댓글 목록 불러오기: 페이지를 문자열로 변환하여 전달
      await ref
          .read(commentProvider.notifier)
          .fetchComments(noticeId, sortOrder, currentPage.toString());

      // 페이지를 1 증가시킴
      currentPage += 1;
    } catch (e, stack) {
      loggerNoStack.e('Failed to fetch comments: $e, $stack');
      // Optionally, you can show an error message to the user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('댓글을 불러오는데 실패했습니다.'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> createComment(String value, {int? commentId, int? parentReplyId}) async {
    // Check if the widget is still mounted before proceeding
    if (!mounted) return;

    String noticeId = ref.read(noticeIdProvider.notifier).state;
    loggerNoStack.f('댓글 생성: $value');

    if (value.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('댓글을 입력해주세요.'),
          duration: Duration(milliseconds: 1500),
        ),
      );
      return;
    } else {
      try {
        await ref.read(commentProvider.notifier).submitComment(context, noticeId, value);
      } catch (e, stack) {
        loggerNoStack.e('Failed to submit comment: $e, $stack');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('댓글을 작성하는데 실패했습니다.'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final commentState = ref.watch(commentProvider);

    // sortOrderProvider가 변경될 때마다 _fetchComments() 호출
    ref.listen<String>(sortOrderProvider, (previous, next) async {
      if (!mounted) return;
      currentPage = 0; // 페이지 초기화
      await ref.read(commentProvider.notifier).clearComments(); // 기존 댓글 초기화
      await _fetchComments(); // 새로운 정렬 기준에 따라 다시 불러오기
    });

    return commentState.when(
      data: (comments) {
        return _buildContent(context, comments);
      },
      loading: () {
        return Center(child: CircularProgressIndicator());
      },
      error: (error, stack) {
        return Center(child: Text('댓글을 불러오는데 실패했습니다: $error'));
      },
    );
  }

  Widget _buildContent(BuildContext context, List<Comment> comments) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: comments.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 50.0),
                        child: Text(
                          '등록된 댓글이 없습니다.',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                    )
                  : ListView.builder(
                      controller: widget.scrollController,
                      padding:
                          const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: 100),
                      itemCount: comments.length,
                      itemBuilder: (context, index) {
                        final comment = comments[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: ReplyCard(
                            comment: comment,
                            onReplyTap: widget.onReplyTap,
                            onPressMenu: widget.onPressMenu,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        color: backColor2,
        padding: const EdgeInsets.all(0.0),
        child: ReplyInput(
          onSubmit: createComment,
          modalContext: widget.modalContext,
          writerNickname: '',
        ),
      ),
    );
  }
}
