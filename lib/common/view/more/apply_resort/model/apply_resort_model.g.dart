// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_resort_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyResortModelImpl _$$ApplyResortModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyResortModelImpl(
      joinDate: json['joinDate'] as String,
      resort: json['resort'] as String,
      accommodation: json['accommodation'] as String,
      roomType: json['roomType'] as String,
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      numberOfPeople: (json['numberOfPeople'] as num).toInt(),
    );

Map<String, dynamic> _$$ApplyResortModelImplToJson(
        _$ApplyResortModelImpl instance) =>
    <String, dynamic>{
      'joinDate': instance.joinDate,
      'resort': instance.resort,
      'accommodation': instance.accommodation,
      'roomType': instance.roomType,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'numberOfPeople': instance.numberOfPeople,
    };
