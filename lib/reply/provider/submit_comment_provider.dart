import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/model/submit_comment.dart';
import 'package:plandar/reply/provider/get_comment_provider.dart';
import 'package:plandar/reply/repository/reply_repository.dart';

import '../../member/view/login/login_screen.dart';

// Provider for the SubmitCommentNotifier
final submitCommentProvider = StateNotifierProvider<SubmitCommentNotifier, AsyncValue<void>>((ref) {
  final dio = Dio(); // Customize Dio instance if needed
  dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
  final repository = ReplyRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  return SubmitCommentNotifier(repository, ref); // ref 추가
});

class SubmitCommentNotifier extends StateNotifier<AsyncValue<void>> {
  final ReplyRepository repository;
  final Ref ref; // ref를 추가하여 다른 상태에 접근할 수 있도록 함

  SubmitCommentNotifier(this.repository, this.ref) : super(const AsyncValue.data(null));

  Future<void> submitComment(String noticeId, String commentText,
      {int? mentionMemberId, int? replyId}) async {
    state = const AsyncValue.loading(); // Set state to loading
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
          replyId: DateTime.now().millisecondsSinceEpoch, // 임시 ID
          name: "현재 사용자 이름", // 실제 사용자 이름 사용
          writeDate: DateTime.now().toIso8601String(),
          contents: commentText,
          isSelfReply: true,
        );

        // 로컬에서 댓글 추가
        ref.read(commentProvider.notifier).addComment(newComment);

        state = AsyncValue.data(null); // Success
      } else {
        throw Exception('Failed to submit comment'); // Trigger error state
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current); // Error
    }
  }
}
