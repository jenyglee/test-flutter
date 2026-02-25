// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_certification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneCertificationModel _$PhoneCertificationModelFromJson(
        Map<String, dynamic> json) =>
    PhoneCertificationModel(
      requestId: json['requestId'] as String,
      requestTime: DateTime.parse(json['requestTime'] as String),
      statusCode: json['statusCode'] as String,
      statusName: json['statusName'] as String,
    );

Map<String, dynamic> _$PhoneCertificationModelToJson(
        PhoneCertificationModel instance) =>
    <String, dynamic>{
      'requestId': instance.requestId,
      'requestTime': instance.requestTime.toIso8601String(),
      'statusCode': instance.statusCode,
      'statusName': instance.statusName,
    };
