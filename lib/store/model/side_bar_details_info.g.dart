// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'side_bar_details_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SideBarDetailsInfoModel _$SideBarDetailsInfoModelFromJson(
        Map<String, dynamic> json) =>
    SideBarDetailsInfoModel(
      noticeId: (json['noticeId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
    );

Map<String, dynamic> _$SideBarDetailsInfoModelToJson(
        SideBarDetailsInfoModel instance) =>
    <String, dynamic>{
      'noticeId': instance.noticeId,
      'categoryName': instance.categoryName,
    };
