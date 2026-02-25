// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesListModel _$SalesListModelFromJson(Map<String, dynamic> json) =>
    SalesListModel(
      contents: (json['contents'] as List<dynamic>)
          .map((e) => SalesItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      first: json['first'] as bool,
      last: json['last'] as bool,
    );

Map<String, dynamic> _$SalesListModelToJson(SalesListModel instance) =>
    <String, dynamic>{
      'contents': instance.contents,
      'page': instance.page,
      'first': instance.first,
      'last': instance.last,
    };

SalesItemModel _$SalesItemModelFromJson(Map<String, dynamic> json) =>
    SalesItemModel(
      name: json['name'] as String,
      nickname: json['nickname'] as String,
      role: json['role'] as String,
      workingMonth: (json['workingMonth'] as num).toInt(),
      mbti: json['mbti'] as String,
      memberId: (json['memberId'] as num).toInt(),
      totalPrice: (json['totalPrice'] as num?)?.toInt(),
      joinDate: json['joinDate'] as String?,
      resignationDate: json['resignationDate'] as String?,
      hasRequestResign: json['hasRequestResign'] as bool?,
      customerTransaction: (json['customerTransaction'] as num?)?.toInt(),
      memberStoreId: (json['memberStoreId'] as num?)?.toInt(),
      memberStatus: json['memberStatus'] as String?,
    );

Map<String, dynamic> _$SalesItemModelToJson(SalesItemModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'nickname': instance.nickname,
      'role': instance.role,
      'workingMonth': instance.workingMonth,
      'mbti': instance.mbti,
      'memberId': instance.memberId,
      'totalPrice': instance.totalPrice,
      'joinDate': instance.joinDate,
      'resignationDate': instance.resignationDate,
      'hasRequestResign': instance.hasRequestResign,
      'customerTransaction': instance.customerTransaction,
      'memberStoreId': instance.memberStoreId,
      'memberStatus': instance.memberStatus,
    };
