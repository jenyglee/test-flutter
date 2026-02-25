// lib/models/comment.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_model.freezed.dart';
part 'comment_model.g.dart'; // JSON 직렬화가 필요하다면 포함

@freezed
class Comment with _$Comment {
  const factory Comment({
    required int replyId,
    int? writerId,
    required String name,
    required String writeDate,
    @Default(false) bool isUpdated,
    required String contents,
    required bool isSelfReply,
    int? childReplyCount,
    String? mentionMemberNickname,
    bool? isAccusationCompleted,
  }) = _Comment;

// JSON 직렬화가 필요하다면 아래 주석을 해제하고 사용
  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);
}
