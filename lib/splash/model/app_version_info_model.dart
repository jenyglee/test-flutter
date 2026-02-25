import 'package:json_annotation/json_annotation.dart';
part 'app_version_info_model.g.dart';

@JsonSerializable()
class AppVersionInfoModel {
  String appVersion;

  AppVersionInfoModel({
    required this.appVersion,
  });

  factory AppVersionInfoModel.fromJson(Map<String, dynamic> json) =>
      _$AppVersionInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppVersionInfoModelToJson(this);
}
