import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_submit_model.g.dart';
part 'comment_submit_model.freezed.dart';

@freezed
class CommentSubmitModel with _$CommentSubmitModel {
  factory CommentSubmitModel({
    required int replyId, // 댓글 id
    required String storeName, // 지점 이름 + 작성자 이름
  }) = _CommentSubmitModel;

  factory CommentSubmitModel.fromJson(Map<String, dynamic> json) =>
      _$CommentSubmitModelFromJson(json);
}
