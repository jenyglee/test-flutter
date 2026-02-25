// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_check_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationCheckModel _$NotificationCheckModelFromJson(
        Map<String, dynamic> json) =>
    NotificationCheckModel(
      isNotification: json['isNotification'] as bool,
      hasMBTI: json['hasMBTI'] as bool,
    );

Map<String, dynamic> _$NotificationCheckModelToJson(
        NotificationCheckModel instance) =>
    <String, dynamic>{
      'isNotification': instance.isNotification,
      'hasMBTI': instance.hasMBTI,
    };
