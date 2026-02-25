import 'package:json_annotation/json_annotation.dart';
part 'welfare_detail_model.g.dart';

@JsonSerializable()
class WelfareDetailModel {
  String title;
  String contents; // 게시글 내용
  String thumbnailUrl;

  WelfareDetailModel({
    required this.title,
    required this.contents,
    required this.thumbnailUrl,
  });

  factory WelfareDetailModel.fromJson(Map<String, dynamic> json) =>
      _$WelfareDetailModelFromJson(json);
}
