// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankingCategoriesModelImpl _$$RankingCategoriesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RankingCategoriesModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$RankingCategoriesModelImplToJson(
        _$RankingCategoriesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
    };
