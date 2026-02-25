import 'package:json_annotation/json_annotation.dart';

part 'zimusa_link_check_model.g.dart';

@JsonSerializable()
class ZimusaLinkCheckModel {
  final bool isLink;

  ZimusaLinkCheckModel({
    required this.isLink,
  });

  factory ZimusaLinkCheckModel.fromJson(Map<String, dynamic> json) =>
      _$ZimusaLinkCheckModelFromJson(json);
}
