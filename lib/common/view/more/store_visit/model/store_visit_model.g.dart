// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_visit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreVisitModel _$StoreVisitModelFromJson(Map<String, dynamic> json) =>
    StoreVisitModel(
      preferredSchedule: json['preferredSchedule'] as String,
      inquiryType: json['inquiryType'] as String,
      phoneNumber: json['phoneNumber'] as String,
      headManagerYn: json['headManagerYn'] as bool,
    );

Map<String, dynamic> _$StoreVisitModelToJson(StoreVisitModel instance) =>
    <String, dynamic>{
      'preferredSchedule': instance.preferredSchedule,
      'inquiryType': instance.inquiryType,
      'phoneNumber': instance.phoneNumber,
      'headManagerYn': instance.headManagerYn,
    };
