import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reply_model.g.dart';
part 'reply_model.freezed.dart';

@JsonSerializable()
class ReplyModel {
  List<ReplyResponse> contents;
  int? page;
  bool? first;
  bool? last;
  int? replyCount;

  ReplyModel({
    required this.contents,
  });

  factory ReplyModel.fromJson(Map<String, dynamic> json) => _$ReplyModelFromJson(json);
}

@freezed
class ReplyResponse with _$ReplyResponse {
  factory ReplyResponse({
    required int replyId, // 댓글 id
    required String name, // 브랜드명 점명 이름
    required String writeDate, // 작성일자
    required bool isUpdated, // 수정 여부
    required String contents, // 댓글 내용
    int? childReplyCount, // 대댓글 수 (Optional)
    required bool isSelfReply, // 본인 작성 댓글 여부
    required int writerId, // 작성자 id (Optional)
    bool? isDeleted, // 삭제 여부 (Optional)
    required bool isAccusationCompleted, // 신고 완료 여부
  }) = _ReplyResponse;

  factory ReplyResponse.fromJson(Map<String, dynamic> json) => _$ReplyResponseFromJson(json);
}
