// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_resort_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyResortHistoryModelImpl _$$ApplyResortHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyResortHistoryModelImpl(
      storeName: json['storeName'] as String,
      name: json['name'] as String,
      memberPhoneNumber: json['memberPhoneNumber'] as String,
      joinDate: json['joinDate'] as String,
      resort: json['resort'] as String,
      accommodation: json['accommodation'] as String,
      roomType: json['roomType'] as String,
      userName: json['userName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      numberOfPeople: (json['numberOfPeople'] as num).toInt(),
      status: json['status'] as String,
      refuseContents: json['refuseContents'] as String?,
    );

Map<String, dynamic> _$$ApplyResortHistoryModelImplToJson(
        _$ApplyResortHistoryModelImpl instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'name': instance.name,
      'memberPhoneNumber': instance.memberPhoneNumber,
      'joinDate': instance.joinDate,
      'resort': instance.resort,
      'accommodation': instance.accommodation,
      'roomType': instance.roomType,
      'userName': instance.userName,
      'phoneNumber': instance.phoneNumber,
      'numberOfPeople': instance.numberOfPeople,
      'status': instance.status,
      'refuseContents': instance.refuseContents,
    };
