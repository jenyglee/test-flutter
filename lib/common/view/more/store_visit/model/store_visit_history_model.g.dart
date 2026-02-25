// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_visit_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoreVisitHistoryModelImpl _$$StoreVisitHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StoreVisitHistoryModelImpl(
      headManagerYn: json['headManagerYn'] as bool,
      preferredSchedule: json['preferredSchedule'] as String,
      inquiryType: json['inquiryType'] as String,
      phoneNumber: json['phoneNumber'] as String,
      status: json['status'] as String,
      refuseContents: json['refuseContents'] as String?,
    );

Map<String, dynamic> _$$StoreVisitHistoryModelImplToJson(
        _$StoreVisitHistoryModelImpl instance) =>
    <String, dynamic>{
      'headManagerYn': instance.headManagerYn,
      'preferredSchedule': instance.preferredSchedule,
      'inquiryType': instance.inquiryType,
      'phoneNumber': instance.phoneNumber,
      'status': instance.status,
      'refuseContents': instance.refuseContents,
    };
