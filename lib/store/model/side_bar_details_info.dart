import 'package:json_annotation/json_annotation.dart';
part 'side_bar_details_info.g.dart';

@JsonSerializable()
class SideBarDetailsInfoModel {
  int noticeId; // 매장 id
  String categoryName; // 매장명

  SideBarDetailsInfoModel({
    required this.noticeId,
    required this.categoryName,
  });

  factory SideBarDetailsInfoModel.fromJson(Map<String, dynamic> json) =>
      _$SideBarDetailsInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$SideBarDetailsInfoModelToJson(this);
}
