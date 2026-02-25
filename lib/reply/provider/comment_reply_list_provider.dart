import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/components/popup/popup_yes.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/model/comment_replies_model.dart';
import 'package:plandar/reply/model/comment_submit_model.dart';
import 'package:plandar/reply/model/submit_comment.dart';
import 'package:plandar/reply/repository/reply_repository.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';

final commentRepliesProvider =
    StateNotifierProvider<CommentRepliesNotifier, AsyncValue<List<Comment>>>((ref) {
  final dio = ref.read(dioProvider);
  final repository = ReplyRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return CommentRepliesNotifier(repository, ref);
});

class CommentRepliesNotifier extends StateNotifier<AsyncValue<List<Comment>>> {
  final ReplyRepository repository;
  final StateNotifierProviderRef<CommentRepliesNotifier, AsyncValue<List<Comment>>> ref;

  // 마지막 페이지 여부를 추적하는 상태 변수
  bool isRepliesLastPage = false;

  // 기존 replyId를 추적하기 위한 Set
  final Set<int> _existingReplyIds = {};

  // 현재 로딩 중인지 여부를 추적
  bool isLoading = false;

  CommentRepliesNotifier(this.repository, this.ref) : super(const AsyncValue.loading()) {
    // 초기 로딩 상태를 데이터로 변경
    state = AsyncValue.data([]);
  }

  // isRepliesLastPage 변수를 초기화하는 메서드
  void resetIsRepliesLastPage() {
    isRepliesLastPage = false;
  }

  // 대댓글 목록을 가져오는 함수
  Future<void> fetchCommentReplies(String noticeId, String replyId, int page) async {
    if (isRepliesLastPage) {
      loggerNoStack.i('마지막 페이지에 도달하여 더 이상 데이터를 요청하지 않습니다.');
      return;
    }

    if (isLoading) {
      loggerNoStack.i('이미 로딩 중입니다. 기다려주세요.');
      return;
    }

    isLoading = true;

    try {
      // 서버에서 대댓글 목록 가져오기
      final response = await repository.fetchCommentRepliesList(
        noticeId: noticeId,
        replyId: replyId,
        page: page.toString(),
      );

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.f('Fetched comment replies: ${response.data.contents}');

        // 라스트 페이지 여부 확인
        if (response.data.last == true) {
          isRepliesLastPage = true;
          loggerNoStack.i('대댓글의 마지막 페이지에 도달했습니다.');
        }

        // 페이지 0과 페이지 1 이상의 처리 분기
        if (page == 0) {
          // 페이지 0일 경우 메인 댓글과 첫 페이지 자식 댓글 설정
          _existingReplyIds.clear();

          if (response.data.contents.isNotEmpty) {
            final mainCommentData = response.data.contents.first;
            final mainComment = Comment(
              replyId: mainCommentData.replyId,
              name: mainCommentData.name,
              writeDate: mainCommentData.writeDate,
              contents: mainCommentData.contents,
              isSelfReply: mainCommentData.isSelfReply,
              isUpdated: mainCommentData.isUpdated,
              childReplyCount: 0,
              writerId: mainCommentData.writerId,
            );

            // 자식 댓글을 Comment 객체로 변환
            final childReplies =
                mainCommentData.childReplyInfoResponses.map<Comment>((childReplyData) {
              return Comment(
                replyId: childReplyData.replyId,
                name: childReplyData.name,
                writeDate: childReplyData.writeDate,
                writerId: childReplyData.writerId,
                contents: childReplyData.contents,
                isSelfReply: childReplyData.isSelfReply,
                isUpdated: childReplyData.isUpdated,
                childReplyCount: 0,
                mentionMemberNickname: childReplyData.mentionMemberNickname,
                isAccusationCompleted: childReplyData.isAccusationCompleted,
              );
            }).toList();

            // 자식 댓글의 replyId를 추적
            _existingReplyIds.addAll(childReplies.map((c) => c.replyId));

            // 상태 설정 (메인 댓글 + 자식 댓글)
            state = AsyncValue.data([mainComment, ...childReplies]);

            loggerNoStack.i('페이지 0 처리 완료: 메인 댓글과 대댓글 추가');
          } else {
            // 데이터가 비어있을 경우
            state = AsyncValue.data([]);
            loggerNoStack.i('페이지 0: 데이터 없음');
          }
        } else {
          // 페이지 1 이상일 경우, 자식 댓글만 추가
          // 여기서 페이지 1 이상도 메인 댓글이 포함되어 있으므로, childReplyInfoResponses만 추출
          if (response.data.contents.isNotEmpty) {
            final mainCommentData = response.data.contents.first;
            final childReplies =
                mainCommentData.childReplyInfoResponses.map<Comment>((childReplyData) {
              return Comment(
                replyId: childReplyData.replyId,
                name: childReplyData.name,
                writeDate: childReplyData.writeDate,
                contents: childReplyData.contents,
                isSelfReply: childReplyData.isSelfReply,
                isUpdated: childReplyData.isUpdated,
                childReplyCount: 0,
              );
            }).toList();

            // 중복되지 않은 새로운 대댓글 필터링
            final newUniqueReplies =
                childReplies.where((reply) => !_existingReplyIds.contains(reply.replyId)).toList();

            if (newUniqueReplies.isEmpty) {
              loggerNoStack.i('페이지 $page: 새로운 대댓글이 없어 상태를 업데이트하지 않습니다.');
            } else {
              final currentReplies = state.value ?? [];
              final updatedReplies = [...currentReplies, ...newUniqueReplies];
              _existingReplyIds.addAll(newUniqueReplies.map((c) => c.replyId));
              state = AsyncValue.data(updatedReplies);
              loggerNoStack.i('페이지 $page: 새로운 대댓글 추가 완료');
            }
          } else {
            loggerNoStack.i('페이지 $page: 대댓글 데이터 없음');
          }
        }
      } else {
        throw Exception('Failed to fetch comment replies.');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.w('Failed to fetch comment replies 메시지: ${e.message}');
      loggerNoStack.w(e);
      state = AsyncValue.error(e, stack);
    } catch (e, stack) {
      loggerNoStack.e('Unexpected error: $e');
      state = AsyncValue.error(e, stack);
    } finally {
      isLoading = false;
    }
  }

  // 서버에 댓글 작성 및 로컬 상태 업데이트
  Future<CommentSubmitModel?> submitComment(
    String noticeId,
    String replyId,
    int mentionMemberId,
    int? parentReplyId,
    String commentText,
    BuildContext context,
  ) async {
    try {
      // Construct the SubmitComment object
      loggerNoStack.f('parentReplyId: $parentReplyId');
      loggerNoStack.f('replyId: $replyId');
      loggerNoStack.f('noticeId: $noticeId');
      loggerNoStack.f('mentionMemberId: $mentionMemberId');
      final submitComment = SubmitComment(
        contents: commentText,
        replyId: replyId,
      );

      // Call the repository method
      final response = await repository.submitComment(
        noticeId: noticeId,
        body: submitComment,
      );

      // Handle the response as needed
      if (response.code == "S200") {
        // 로컬 상태 업데이트
        loggerNoStack.i('답글 작성 성공: ${response.data}');
        return response.data;

        final newComment = Comment(
          replyId: response.data!.replyId, // 임시 ID
          name: response.data!.storeName, // 실제 사용자 이름 사용
          writeDate: DateTime.now().toIso8601String(),
          contents: commentText,
          isSelfReply: true,
          childReplyCount: 0,
        );

        // 로컬에서 댓글 추가
        // addComment(newComment);
      } else {
        loggerNoStack.w('Failed to submit comment_from Comment_Reply_List_Provider:');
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

        case "R009":
          loggerNoStack.w("Failed to submit comment_from Comment_Reply_List_Provide => R009가 나왔다");
          loggerNoStack
              .w("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
          // R008 에러가 발생하면 PopupYes 다이얼로그를 표시
          // showDialog(
          //   context: context,
          //   builder: (context) => PopupYes(
          //     content: "\n삭제된 댓글에는\n답글을 등록할 수 없습니다.",
          //     actions: [
          //       ButtonYes(
          //         title: "확인",
          //         onPress: () {
          //           Navigator.of(context).pop(); // 다이얼로그 닫기
          //         },
          //       ),
          //     ],
          //   ),
          // );
          break; // break가 없으면 다른 case로 넘어갈 수 있음
        default:
          state = AsyncValue.error(e, StackTrace.current); // Error
          break;
      }
    }
    return null;
  }

  Future<String> deleteComment({
    required int noticeId,
    required int replyId,
  }) async {
    try {
      // 리포지토리 메서드 호출
      final response = await repository.deleteReply(
        noticeId: noticeId,
        replyId: replyId,
      );

      if (response.code == "S200") {
        // 로컬 상태 업데이트

        deleteLocalReply(replyId);
        return 'S200';
      } else {
        return '댓글 삭제 실패: ${response.message}';
      }
    } on DioException catch (e) {
      loggerNoStack.e('Failed to delete comment: ${e.message}');
      return '댓글 삭제 실패. 오류: ${e.message}';
    }
  }

  // **New Method: Edit a Reply**
  Future<String> editComment({
    required int noticeId,
    required int replyId,
    required String newContent,
  }) async {
    try {
      // Create the payload for editing the reply
      final editPayload = SubmitComment(
        contents: newContent,
        replyId: replyId.toString(),
        // Add other necessary fields if required
      );

      // Call the repository method to edit the reply
      final response = await repository.modifyReply(
        noticeId: noticeId,
        replyId: replyId,
        body: editPayload,
      );

      // Handle the response
      if (response.code == "S200") {
        // Find and update the reply in the current state
        final currentReplies = state.value ?? [];
        final replyIndex = currentReplies.indexWhere((r) => r.replyId == replyId);

        if (replyIndex != -1) {
          final updatedReply = currentReplies[replyIndex].copyWith(
            contents: newContent,
            isUpdated: true,
          );

          // Create a new list with the updated reply
          final updatedReplies = List<Comment>.from(currentReplies)..[replyIndex] = updatedReply;

          // Update the state
          state = AsyncValue.data(updatedReplies);
        }

        loggerNoStack.i('Reply edited successfully.');
        return 'S200';
      } else {
        loggerNoStack.w('Failed to edit reply: ${response.message}');
        return 'Failed to edit reply: ${response.message}';
      }
    } on DioException catch (e) {
      loggerNoStack.e('Failed to edit reply: ${e.message}');
      return 'Failed to edit reply. Error: ${e.message}';
    }
  }

  void deleteLocalReply(int replyId) {
    final currentReplies = state.value ?? [];
    final updatedReplies = currentReplies.where((reply) => reply.replyId != replyId).toList();
    if (updatedReplies.length != currentReplies.length) {
      state = AsyncValue.data(updatedReplies);
      _existingReplyIds.remove(replyId);
      loggerNoStack.i('대댓글 삭제 완료: replyId=$replyId');
    } else {
      loggerNoStack.w('삭제하려는 대댓글을 찾을 수 없습니다: replyId=$replyId');
    }
  }

  // 로컬에서 새로운 대댓글을 추가하는 메서드
  void addReply(Comment reply) {
    if (_existingReplyIds.contains(reply.replyId)) {
      loggerNoStack.w('이미 존재하는 replyId: ${reply.replyId}인 대댓글을 추가하려고 했습니다.');
      return;
    }
    final currentReplies = state.value ?? [];
    state = AsyncValue.data([reply, ...currentReplies]);
    _existingReplyIds.add(reply.replyId);
    loggerNoStack.i('새로운 대댓글 추가: replyId=${reply.replyId}');
  }

  // 로컬 대댓글 리스트 초기화
  Future<void> clearReplies() async {
    state = AsyncValue.data([]); // 대댓글 리스트 초기화
    _existingReplyIds.clear(); // 기존 replyId 초기화
    resetIsRepliesLastPage(); // 마지막 페이지 상태 초기화
    loggerNoStack.i('대댓글 리스트 초기화 완료');
  }

  // 서버에서 가져온 대댓글을 로컬 상태로 설정
  void setReplies(List<Comment> replies) {
    state = AsyncValue.data(replies);
    _existingReplyIds.clear();
    _existingReplyIds.addAll(replies.map((c) => c.replyId));
    loggerNoStack.i('서버에서 받은 대댓글 설정 완료');
  }
}
