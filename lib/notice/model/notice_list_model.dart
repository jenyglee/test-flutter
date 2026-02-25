import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/common/model/model_with_id.dart';
part 'notice_list_model.g.dart';

@JsonSerializable()
class NoticeListModel {
  List<NoticeListItemModel> contents;
  int? page;
  bool? first;
  bool? last;

  NoticeListModel({
    required this.contents,
    this.page,
    this.first,
    this.last,
  });

  factory NoticeListModel.fromJson(Map<String, dynamic> json) => _$NoticeListModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoticeListModelToJson(this);
}

// 게시물 아이템 정의
@JsonSerializable()
class NoticeListItemModel extends IModelWithId {
  String? type; // 게시글 타입
  int noticeId; // 게시글 id
  String categoryName; // 게시글 카테고리명
  String title; // 게시글 제목
  String? contents; // 게시글 내용
  String? organization; // 게시글 작성 조직명
  String createdDate; // 게시글 등록 날짜
  bool readOrNot; // 게시글 조회 여부
  bool? includesVideo; // 영상 포함 여부
  int? likeCount; // 좋아요 수
  int? replyCount; // 댓글 수
  String? thumbnailUrl; // 이미지 url
  bool? approvedReplyYn;
  bool? thumbnailExposureYn;

  NoticeListItemModel({
     this.type,
    required this.noticeId,
    required this.categoryName,
    required this.title,
    this.contents,
    this.organization,
    required this.createdDate,
    required this.readOrNot,
    this.includesVideo,
    this.likeCount,
    this.replyCount,
    this.approvedReplyYn,
    this.thumbnailExposureYn,
    this.thumbnailUrl,
  });

  factory NoticeListItemModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeListItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoticeListItemModelToJson(this);
}
