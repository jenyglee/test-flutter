import 'package:json_annotation/json_annotation.dart';
part 'request_tutor_detail_model.g.dart';

@JsonSerializable()
class RequestTutorDetailModel {
  String title;
  String organization; // 게시글 작성 조직명
  String createdDate; // 게시글 등록 날짜
  String contents; // 게시글 내용
  String? theme; // 게시글 테마

  RequestTutorDetailModel({
    required this.title,
    required this.organization,
    required this.createdDate,
    required this.contents,
    this.theme,
  });

  factory RequestTutorDetailModel.fromJson(Map<String, dynamic> json) =>
      _$RequestTutorDetailModelFromJson(json);
}
