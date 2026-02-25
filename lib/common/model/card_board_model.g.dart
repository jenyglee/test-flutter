// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_board_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardBoardModel _$CardBoardModelFromJson(Map<String, dynamic> json) =>
    CardBoardModel(
      noticeId: (json['noticeId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      title: json['title'] as String,
      organization: json['organization'] as String,
      createdDate: json['createdDate'] as String,
      readOrNot: json['readOrNot'] as bool,
    );

Map<String, dynamic> _$CardBoardModelToJson(CardBoardModel instance) =>
    <String, dynamic>{
      'noticeId': instance.noticeId,
      'categoryName': instance.categoryName,
      'title': instance.title,
      'organization': instance.organization,
      'createdDate': instance.createdDate,
      'readOrNot': instance.readOrNot,
    };
