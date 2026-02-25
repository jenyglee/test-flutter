import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/components/popup/popup_yes.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/reply/model/accusation_contents.dart';
import 'package:plandar/reply/model/comment_replies_model.dart';
import 'package:plandar/reply/model/comment_submit_model.dart';
import 'package:plandar/reply/repository/reply_repository.dart';
import '../model/comment_model.dart';
import '../model/submit_comment.dart';

enum COMMENT_TYPE { NEW, POPULARITY } // ENUM 정의

final commentTotalCountProvider = StateProvider<int>((ref) => 0); // 댓글 총 개수를 저장하는 Provider

// Provider 생성
final commentProvider = StateNotifierProvider<CommentNotifier, AsyncValue<List<Comment>>>((ref) {
  final dio = ref.read(dioProvider); // DI 활용: repository에 dioProvider 주입
  final repository = ReplyRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return CommentNotifier(repository, ref); // ref 추가
});

class CommentNotifier extends StateNotifier<AsyncValue<List<Comment>>> {
  final ReplyRepository repository;
  final StateNotifierProviderRef<CommentNotifier, AsyncValue<List<Comment>>> ref;

  // 마지막 페이지 여부를 추적하는 상태 변수
  bool isCommentLastPage = false;

  CommentNotifier(this.repository, this.ref) : super(const AsyncValue.loading());

  // isCommentLastPage 변수를 초기화하는 메서드
  void resetIsCommentLastPage() {
    isCommentLastPage = false;
  }

  // 서버에서 댓글 목록 가져오기
  Future<void> fetchComments(String noticeId, String type, String page) async {
    if (isCommentLastPage) {
      loggerNoStack.i('마지막 페이지에 도달하여 더 이상 데이터를 요청하지 않습니다.');
      return;
    }
    try {
      // 서버에서 댓글 목록 가져오기
      final response = await repository.fetchReplyList(
        noticeId: noticeId,
        type: type,
        page: page,
      );

      // 서버 응답 성공 시 상태 업데이트
      if (response.code == "S200" && response.data != null) {
        loggerNoStack.f('Fetched comments: ${response.data?.contents}');
        loggerNoStack.f('Fetched data: ${response.data}');

        loggerNoStack.f('라스트인가??: ${response.data?.last}');
        loggerNoStack.f('토탈카운트 : ${response.data?.replyCount}');

        ref.read(commentTotalCountProvider.notifier).state = response.data?.replyCount ?? 0;
        loggerNoStack
            .w("commentTotalCountProvider: ${ref.read(commentTotalCountProvider.notifier).state}");

        // ApiResponse로부터 댓글 리스트를 가져옵니다.
        final newComments = response.data?.contents.map((reply) {
              return Comment(
                replyId: reply.replyId,
                name: reply.name,
                writeDate: reply.writeDate,
                contents: reply.contents,
                isSelfReply: reply.isSelfReply,
                isUpdated: reply.isUpdated,
                childReplyCount: reply.childReplyCount,
                writerId: reply.writerId,
                isAccusationCompleted: reply.isAccusationCompleted,
              );
            }).toList() ??
            [];

        // 기존 댓글 목록을 유지하면서 새 댓글을 추가하여 상태 업데이트
        final currentComments = state.value ?? [];
        final updatedComments = [...currentComments, ...newComments]; // 기존 댓글 + 새 댓글

        // 새로운 댓글 목록으로 상태를 업데이트합니다.
        state = AsyncValue.data(updatedComments);
      } else {
        // 오류 발생 시
        throw Exception('Failed to fetch comments.');
      }
    } on DioException catch (e) {
      // DioException 발생 시
      loggerNoStack.w('Failed to fetch comments 메시지: ${e.message}');
      loggerNoStack.w(e);

      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  // 서버에 댓글 작성 및 로컬 상태 업데이트
  Future<CommentSubmitModel?> submitComment(
      BuildContext context, String noticeId, String commentText,
      {int? mentionMemberId, String? replyId}) async {
    try {
      // Construct the SubmitComment object
      final submitComment = SubmitComment(
        contents: commentText,
        replyId: replyId.toString(),
      );

      // Call the repository method
      final response = await repository.submitComment(
        noticeId: noticeId,
        body: submitComment,
      );

      // Handle the response as needed
      if (response.code == "S200") {
        // 로컬 상태 업데이트

        final newComment = Comment(
          replyId: response.data!.replyId, // 임시 ID
          name: response.data!.storeName, // 실제 사용자 이름 사용
          writeDate: DateTime.now().toIso8601String(),
          contents: commentText,
          isSelfReply: true,
          childReplyCount: 0,
        );

        // 로컬에서 댓글 추가
        addComment(newComment);
      } else {
        loggerNoStack.w('Failed to submit comment_from Comment_List_Provider:');
        throw Exception('Failed to submit comment'); // Trigger error state
      }
    } on DioException catch (e) {
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      switch (errorResponse.code) {
        case "R008":
          loggerNoStack.w("Failed to submit comment_from Comment_Reply_List_Provide => R008이 나왔다");
          // R008 에러가 발생하면 PopupYes 다이얼로그를 표시
          showDialog(
            context: context,
            builder: (context) => PopupYes(
              content: "\n삭제된 댓글에는\n답글을 등록할 수 없습니다.",
              actions: [
                ButtonYes(
                  title: "확인",
                  onPress: () {
                    Navigator.of(context).pop(); // 다이얼로그 닫기
                  },
                ),
              ],
            ),
          );
          break; // break가 없으면 다른 case로 넘어갈 수 있음
        default:
          state = AsyncValue.error(e, StackTrace.current); // Error
          break;
      }
    }
    return null;
  }

  // 댓글 신고
  Future<String> accusationComment({
    required int noticeId,
    required int replyId,
    required String accusationContents,
  }) async {
    try {
      // Construct the SubmitComment object
      final accusationContentsBody = AccusationContents(
        accusationContents: accusationContents,
      );

      // Call the repository method
      loggerNoStack.i('신고하기 시작');
      loggerNoStack.i('noticeId: $noticeId');
      loggerNoStack.i('replyId: $replyId');
      loggerNoStack.i('accusationContentsBody: $accusationContentsBody');
      final response = await repository.reportReply(
        noticeId: noticeId,
        replyId: replyId,
        body: accusationContentsBody,
      );

      // Handle the response as needed
      if (response.code == "S200") {
        // 팝업 표시 여부에 대한 책킹
        loggerNoStack.i('신고가 성공적으로 접수되었습니다.');
        return 'S200';
      } else {
        // 만약 response가 S200이 아닌 경우
        return '신고가 실패했습니다: ${response.message}';
      }
    } on DioException catch (e) {
      loggerNoStack.e('Failed to submit comment 메시지: ${e.message}');
      return '신고에 실패했습니다. 오류 메시지: ${e.message}';
    }
  }

  // 댓글 삭제
  Future<String> deleteComment({
    required int noticeId,
    required int replyId,
  }) async {
    try {
      // Call the repository method
      loggerNoStack.i('신고하기 시작');
      loggerNoStack.i('noticeId: $noticeId');
      loggerNoStack.i('replyId: $replyId');

      final response = await repository.deleteReply(
        noticeId: noticeId,
        replyId: replyId,
      );

      // Handle the response as needed
      if (response.code == "S200") {
        // 팝업 표시 여부에 대한 책킹
        loggerNoStack.i('삭제되었습니다.');
        clearComments();
        deleteLocalComment(replyId);
        return 'S200';
      } else {
        // 만약 response가 S200이 아닌 경우
        return '댓글 삭제 실패했습니다: ${response.message}';
      }
    } on DioException catch (e) {
      loggerNoStack.e('Failed to submit comment 메시지: ${e.message}');
      return '댓글 삭제 실패했습니다. 오류 메시지: ${e.message}';
    }
  }

  // 댓글 수정
  Future<String> editComment({
    required int noticeId,
    required int replyId,
    required String newContent,
  }) async {
    try {
      // Create the payload for editing the comment
      final editPayload = SubmitComment(
        contents: newContent,
        replyId: replyId.toString(),
        // Add other necessary fields if required
      );

      // Call the repository method to edit the comment
      final response = await repository.modifyReply(
        noticeId: noticeId,
        replyId: replyId,
        body: editPayload,
      );

      // Handle the response
      if (response.code == "S200") {
        // Find the comment in the current state and update its content
        final currentComments = state.value ?? [];
        final commentIndex = currentComments.indexWhere((c) => c.replyId == replyId);

        if (commentIndex != -1) {
          final updatedComment = currentComments[commentIndex].copyWith(
            contents: newContent,
            isUpdated: true,
          );

          // Create a new list with the updated comment
          final updatedComments = List<Comment>.from(currentComments)
            ..[commentIndex] = updatedComment;

          // Update the state
          state = AsyncValue.data(updatedComments);
        }

        loggerNoStack.i('Comment edited successfully.');
        return 'S200';
      } else {
        loggerNoStack.w('Failed to edit comment: ${response.message}');
        return 'Failed to edit comment: ${response.message}';
      }
    } on DioException catch (e) {
      loggerNoStack.e('Failed to edit comment: ${e.message}');
      return 'Failed to edit comment. Error: ${e.message}';
    }
  }

  // 로컬에서 새로운 댓글을 추가
  void addComment(Comment comment) {
    // 현재 상태의 댓글 리스트를 가져옵니다.
    final currentComments = state.value ?? [];

    // 새로운 댓글을 리스트에 추가하고 상태 업데이트
    state = AsyncValue.data([comment, ...currentComments]);

    // 댓글 총 개수 증가시키기
    ref.read(commentTotalCountProvider.notifier).state += 1;
  }

  // 댓글 삭제 바로 반영
  void deleteLocalComment(int replyId) {
    final currentComments = state.value ?? [];

    // 특정 replyId를 가진 댓글의 인덱스를 찾습니다.
    final commentIndex = currentComments.indexWhere((c) => c.replyId == replyId);

    if (commentIndex != -1) {
      // 새로운 리스트 생성
      final updatedComments = List<Comment>.from(currentComments)..removeAt(commentIndex);

      // 상태 업데이트
      state = AsyncValue.data(updatedComments);

      // 댓글 총 개수 감소시키기
      ref.read(commentTotalCountProvider.notifier).state -= 1;
    } else {
      loggerNoStack.w('삭제하려는 댓글을 찾을 수 없습니다: replyId=$replyId');
    }
  }

  // 로컬 댓글 리스트 초기화
  Future<void> clearComments() async {
    state = AsyncValue.data([]); // 댓글 리스트 초기화
  }

  // 서버에서 가져온 댓글을 로컬 상태로 설정
  void setComments(List<Comment> comments) {
    state = AsyncValue.data(comments);
  }
}
