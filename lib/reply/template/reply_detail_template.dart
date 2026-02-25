// reply_detail_template.dart

import 'dart:async';
import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/notice/view/home/home_detail_screen.dart';
import 'package:plandar/reply/component/reply_card.dart';
import 'package:plandar/reply/component/reply_input.dart';
import 'package:plandar/reply/component/reply_sub_card.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/provider/comment_reply_list_provider.dart';

class ReplyDetailTemplate extends ConsumerStatefulWidget {
  // 댓글/답글 메뉴 버튼을 눌렀을 때 기능
  final GlobalKey<ScaffoldState> scaffoldKey; // 고유한 GlobalKey 전달
  final void Function(
          int commentId, bool isSelfReply, int? writerId, int? parentReplyId, String writerNickname)
      onPressMenu;
  final int commentId;
  final int writerId;
  final BuildContext modalContext;
  final ScrollController scrollController;

  const ReplyDetailTemplate({
    super.key,
    required this.scaffoldKey, // 추가된 부분
    required this.onPressMenu,
    required this.modalContext,
    required this.commentId,
    required this.scrollController,
    required this.writerId,
  });

  @override
  ConsumerState<ReplyDetailTemplate> createState() => _ReplyDetailTemplateState();
}

class _ReplyDetailTemplateState extends ConsumerState<ReplyDetailTemplate> {
  // 페이지를 관리하기 위한 변수
  int currentPage = 0;
  Comment? sendMainComment;

  // Throttle 설정 (스크롤 이벤트를 제한)
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 300),
    initialValue: null,
  );

  StreamSubscription? _scrollThrottleSubscription;

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("선택된 코멘트아이디: ${widget.commentId}");
    loggerNoStack.f("선택된 작성자아이디: ${widget.writerId}");
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchCommentReplies(); // 최초에 대댓글 불러오기

      // 스크롤 리스너 추가
      widget.scrollController.addListener(_onScroll);
    });

    // Throttle된 스크롤 이벤트 리스너 설정
    _scrollThrottleSubscription = _scrollThrottle.values.listen((_) async {
      await _fetchCommentReplies(); // 스크롤이 끝에 도달할 때 페이지 증가 후 호출
    });

    loggerNoStack.i('ReplyDetailTemplate initState');
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    _scrollThrottleSubscription?.cancel();
    super.dispose();
  }

  // 스크롤 이벤트 핸들러
  void _onScroll() {
    if (widget.scrollController.offset > widget.scrollController.position.maxScrollExtent - 400) {
      _scrollThrottle.notify(null); // Throttle을 통해 _fetchCommentReplies 호출
    }
  }

  // 대댓글 목록을 가져오는 함수
  Future<void> _fetchCommentReplies() async {
    final noticeId = ref.read(noticeIdProvider.notifier).state;
    final isLastPage = ref.read(commentRepliesProvider.notifier).isRepliesLastPage;
    if (isLastPage) {
      loggerNoStack.i('더 이상 로드할 대댓글이 없습니다.');
      return;
    }
    loggerNoStack.i('대댓글 목록을 가져옵니다. widget.commentId.toString(): ${widget.commentId.toString()}');

    await ref
        .read(commentRepliesProvider.notifier)
        .fetchCommentReplies(noticeId, widget.commentId.toString(), currentPage);

    // 페이지를 1 증가시킴
    setState(() {
      currentPage += 1;
    });
  }

  // 댓글 작성 함수
  Future<void> createReplyComment(String commentText, {int? commentId, int? parentReplyId}) async {
    String noticeId = ref.read(noticeIdProvider.notifier).state;
    String replyId = widget.commentId.toString();
    int mentionMemberId = widget.writerId;

    // value값의 존재여부를 체크해서 팝업을 띄워주는 로직
    if (commentText.trim().isEmpty) {
      ScaffoldMessenger.of(widget.scaffoldKey.currentContext!).showSnackBar(
        SnackBar(
          content: Text('댓글을 입력해주세요.'),
          duration: Duration(milliseconds: 1500),
        ),
      );
      return;
    } else {
      // 대댓글 생성 유저의 아이디값 가져와서 반영시켜야함
      loggerNoStack.f('댓글 생성 되냐: $commentText');
      // // submitComment 메서드가 provider에 정의되어 있어야 합니다.
      loggerNoStack.f('댓글 생성 commentText: $commentText');
      loggerNoStack.f('댓글 생성 noticeId: $noticeId');
      loggerNoStack.f('댓글 생성 replyId: $replyId');
      loggerNoStack.f('댓글 생성 mentionMemberId: $mentionMemberId');
      loggerNoStack.f('댓글 생성 parentReplyId: $parentReplyId');
      await ref
          .read(commentRepliesProvider.notifier)
          .submitComment(noticeId, replyId, mentionMemberId, parentReplyId, commentText, context);

      // 댓글 작성 후 페이지 초기화 및 대댓글 목록 재로드
      setState(() {
        currentPage = 0;
      });
      await ref.read(commentRepliesProvider.notifier).clearReplies(); // 기존 대댓글 초기화
      await _fetchCommentReplies(); // 첫 페이지 다시 로드
    }
  }

  @override
  Widget build(BuildContext context) {
    final commentState = ref.watch(commentRepliesProvider);
    final isLastPage = ref.read(commentRepliesProvider.notifier).isRepliesLastPage;
    final isLoading = ref.read(commentRepliesProvider.notifier).isLoading;

    return Scaffold(
      key: widget.scaffoldKey, // 전달받은 scaffoldKey 사용
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Expanded(
            child: commentState.when(
              data: (comments) {
                if (comments.isEmpty) {
                  return _buildEmptyContent();
                }

                // 메인 댓글과 자식 댓글을 분리
                sendMainComment = comments.first;
                final mainComment = comments.first;
                final List<Comment> childReplies =
                    comments.length > 1 ? List<Comment>.from(comments.sublist(1)) : <Comment>[];

                return _buildContent(context, mainComment, childReplies, isLastPage, isLoading);
              },
              loading: () {
                return Center(child: CircularProgressIndicator());
              },
              error: (error, stack) {
                return Center(child: Text('댓글을 불러오는데 실패했습니다: $error'));
              },
            ),
          ),
          // 고정된 댓글 입력창
        ],
      ),
      bottomSheet: Container(
        color: backColor2,
        padding: const EdgeInsets.all(0.0),
        child: ReplyInput(
          onSubmit: createReplyComment,
          modalContext: widget.modalContext,
          sendMainComment: sendMainComment,
          writerNickname: '',
        ),
      ),
    );
  }

  Widget _buildEmptyContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50.0),
        child: Text(
          '등록된 댓글이 없습니다.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Comment mainComment, List<Comment> childReplies,
      bool isLastPage, bool isLoading) {
    loggerNoStack.f('작성자 아이디 ${mainComment.writerId}');
    loggerNoStack.f('메인 댓글: ${mainComment.contents}');
    loggerNoStack.f('메인 댓글: ${mainComment.isSelfReply}');
    loggerNoStack.f('메인 댓글: ${mainComment.isUpdated}');
    loggerNoStack.f('메인 댓글: ${mainComment.childReplyCount}');

    return ListView.builder(
      controller: widget.scrollController,
      padding: const EdgeInsets.only(bottom: 120), // 하단 패딩 추가
      itemCount: childReplies.length + 2, // 메인 댓글 + 대댓글 + 로딩 인디케이터 또는 마지막 페이지 메시지
      itemBuilder: (context, index) {
        if (index == 0) {
          // 메인 댓글
          return Container(
            padding: const EdgeInsets.only(
              top: 15.0,
              bottom: 15.0,
              left: 17.0,
              right: 16.0,
            ),
            color: grey900,
            child: ReplyCard(
              onPressMenu: widget.onPressMenu,
              comment: mainComment,
            ),
          );
        } else if (index <= childReplies.length) {
          // 자식 댓글
          final reply = childReplies[index - 1];
          return Padding(
            padding: const EdgeInsets.only(left: 47.0, bottom: 0.0, right: 16.0, top: 12.0),
            child: ReplySubCard(
              onPressMenu: widget.onPressMenu,
              comment: reply,
              mainComment: mainComment,
            ),
          );
        } else {
          // 로딩 인디케이터 또는 마지막 페이지 메시지
          if (isLoading) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else {
            return SizedBox.shrink(); // 빈 위젯
          }
        }
      },
    );
  }
}
