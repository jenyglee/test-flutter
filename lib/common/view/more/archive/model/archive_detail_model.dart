import 'package:json_annotation/json_annotation.dart';
part 'archive_detail_model.g.dart';

@JsonSerializable()
class ArchiveDetailModel {
  String title;
  String organization; // 게시글 작성 조직명
  String createdDate; // 게시글 등록 날짜
  String contents; // 게시글 내용
  String? theme; // 게시글 테마

  ArchiveDetailModel({
    required this.title,
    required this.organization,
    required this.createdDate,
    required this.contents,
    this.theme,
  });

  factory ArchiveDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ArchiveDetailModelFromJson(json);
}
