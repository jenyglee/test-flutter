// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyHistoryModelImpl _$$ApplyHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyHistoryModelImpl(
      applicationType: json['applicationType'] as String,
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      date: json['date'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$ApplyHistoryModelImplToJson(
        _$ApplyHistoryModelImpl instance) =>
    <String, dynamic>{
      'applicationType': instance.applicationType,
      'id': instance.id,
      'name': instance.name,
      'date': instance.date,
      'status': instance.status,
    };
