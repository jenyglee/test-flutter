// comment_replies_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_replies_model.freezed.dart';
part 'comment_replies_model.g.dart';

@freezed
class CommentRepliesModel with _$CommentRepliesModel {
  factory CommentRepliesModel({
    required String code,
    required String message,
    required RepliesData data,
  }) = _CommentRepliesModel;

  factory CommentRepliesModel.fromJson(Map<String, dynamic> json) =>
      _$CommentRepliesModelFromJson(json);
}

@freezed
class RepliesData with _$RepliesData {
  factory RepliesData({
    required int page,
    required bool first,
    required bool last,
    required int replyCount,
    required List<CommentReplies> contents,
  }) = _RepliesData;

  factory RepliesData.fromJson(Map<String, dynamic> json) => _$RepliesDataFromJson(json);
}

@freezed
class CommentReplies with _$CommentReplies {
  factory CommentReplies({
    required int replyId,
    required int writerId,
    required String name,
    required String writeDate,
    required bool isUpdated,
    required String contents,
    required int childReplyCount,
    required bool isSelfReply,
    required List<ChildReplyInfoResponse> childReplyInfoResponses,
  }) = _CommentReplies;

  factory CommentReplies.fromJson(Map<String, dynamic> json) => _$CommentRepliesFromJson(json);
}

@freezed
class ChildReplyInfoResponse with _$ChildReplyInfoResponse {
  factory ChildReplyInfoResponse({
    required int replyId,
    required String name,
    required String writeDate,
    required int writerId,
    required bool isUpdated,
    required String contents,
    required bool isSelfReply,
    required String mentionMemberNickname,
    required bool isAccusationCompleted,
  }) = _ChildReplyInfoResponse;

  factory ChildReplyInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$ChildReplyInfoResponseFromJson(json);
}
