import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/reply/model/comment_model.dart';

final commentProvider = StateNotifierProvider<CommentNotifier, List<Comment>>((ref) {
  return CommentNotifier();
});

class CommentNotifier extends StateNotifier<List<Comment>> {
  CommentNotifier() : super([]);

  // 로컬에서 새로운 댓글을 추가
  void addComment(Comment comment) {
    state = [comment, ...state]; // 새 댓글을 최상단에 추가
  }

  // 서버에서 댓글 목록 가져오기
  void setComments(List<Comment> comments) {
    state = comments;
  }

  // 로컬 댓글 리스트 초기화
  void clearComments() {
    state = []; // 댓글 리스트 초기화
  }
}
