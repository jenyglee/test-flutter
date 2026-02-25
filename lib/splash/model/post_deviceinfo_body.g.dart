// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_deviceinfo_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostDeviceInfoBody _$PostDeviceInfoBodyFromJson(Map<String, dynamic> json) =>
    PostDeviceInfoBody(
      fcmToken: json['fcmToken'] as String,
      deviceNumber: json['deviceNumber'] as String,
      appVersion: json['appVersion'] as String,
      deviceType: json['deviceType'] as String,
    );

Map<String, dynamic> _$PostDeviceInfoBodyToJson(PostDeviceInfoBody instance) =>
    <String, dynamic>{
      'fcmToken': instance.fcmToken,
      'deviceNumber': instance.deviceNumber,
      'appVersion': instance.appVersion,
      'deviceType': instance.deviceType,
    };
