import 'package:json_annotation/json_annotation.dart';
part 'notice_detail_model.g.dart';

@JsonSerializable()
class NoticeDetailModel {
  int? noticeId; // 게시글 id
  String title; // 게시글 제목
  String organization; // 게시글 작성 조직명
  String createdDate; // 게시글 등록 날짜
  int? hits; // 게시글 조회수
  String contents; // 게시글 내용
  String? theme; // 게시글 테마
  int? replyCount; // 댓글 수

  NoticeDetailModel({
     this.noticeId,
    required this.title,
    required this.organization,
    required this.createdDate,
    this.hits,
    required this.contents,
    this.replyCount,
    this.theme,
  });

  factory NoticeDetailModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeDetailModelFromJson(json);
}
