import 'package:json_annotation/json_annotation.dart';

part 'store_link_check_model.g.dart';

@JsonSerializable()
class StoreLinkCheckModel {
  final bool isLink;

  StoreLinkCheckModel({
    required this.isLink,
  });

  factory StoreLinkCheckModel.fromJson(Map<String, dynamic> json) =>
      _$StoreLinkCheckModelFromJson(json);
  Map<String, dynamic> toJson() => _$StoreLinkCheckModelToJson(this);
}
