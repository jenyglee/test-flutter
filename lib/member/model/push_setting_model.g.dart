// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PushSettingModelImpl _$$PushSettingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PushSettingModelImpl(
      isEmailPush: json['isEmailPush'] as bool,
      isSmsPush: json['isSmsPush'] as bool,
      isAppPush: json['isAppPush'] as bool,
    );

Map<String, dynamic> _$$PushSettingModelImplToJson(
        _$PushSettingModelImpl instance) =>
    <String, dynamic>{
      'isEmailPush': instance.isEmailPush,
      'isSmsPush': instance.isSmsPush,
      'isAppPush': instance.isAppPush,
    };
