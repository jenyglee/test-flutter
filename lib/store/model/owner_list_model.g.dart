// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'owner_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OwnerListModel _$OwnerListModelFromJson(Map<String, dynamic> json) =>
    OwnerListModel(
      ownerList: (json['ownerList'] as List<dynamic>)
          .map((e) => Owner.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OwnerListModelToJson(OwnerListModel instance) =>
    <String, dynamic>{
      'ownerList': instance.ownerList,
    };

Owner _$OwnerFromJson(Map<String, dynamic> json) => Owner(
      ownerStatus: json['ownerStatus'] as String,
      name: json['name'] as String,
      mbti: json['mbti'] as String,
    );

Map<String, dynamic> _$OwnerToJson(Owner instance) => <String, dynamic>{
      'ownerStatus': instance.ownerStatus,
      'name': instance.name,
      'mbti': instance.mbti,
    };
