import 'package:flutter/cupertino.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'push_setting_model.g.dart';
part 'push_setting_model.freezed.dart';

// @JsonSerializable()
@freezed
class PushSettingModel with _$PushSettingModel {
  factory PushSettingModel({
    required bool isEmailPush,
    required bool isSmsPush,
    required bool isAppPush,
  }) = _PushSettingModel;

  factory PushSettingModel.fromJson(Map<String, dynamic> json) => _$PushSettingModelFromJson(json);
  // Map<String, dynamic> toJson() => _$PushSettingModelToJson(this);
}
