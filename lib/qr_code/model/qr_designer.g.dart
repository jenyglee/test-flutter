// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qr_designer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QrDesignerListModel _$QrDesignerListModelFromJson(Map<String, dynamic> json) =>
    QrDesignerListModel(
      designerInfos: (json['designerInfos'] as List<dynamic>)
          .map((e) => QrDesigner.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QrDesignerListModelToJson(
        QrDesignerListModel instance) =>
    <String, dynamic>{
      'designerInfos': instance.designerInfos,
    };

_$QrDesignerImpl _$$QrDesignerImplFromJson(Map<String, dynamic> json) =>
    _$QrDesignerImpl(
      name: json['name'] as String?,
      nickname: json['nickname'] as String?,
      mbti: json['mbti'] as String?,
      gender: json['gender'] as String?,
      birth: json['birth'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$$QrDesignerImplToJson(_$QrDesignerImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'nickname': instance.nickname,
      'mbti': instance.mbti,
      'gender': instance.gender,
      'birth': instance.birth,
      'phoneNumber': instance.phoneNumber,
      'address': instance.address,
    };
