// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stores_certifications_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoresCertificationsModel _$StoresCertificationsModelFromJson(
        Map<String, dynamic> json) =>
    StoresCertificationsModel(
      memberStoreId: (json['memberStoreId'] as num).toInt(),
      storeName: json['storeName'] as String,
      status: $enumDecode(_$StoresCertificationsStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$StoresCertificationsModelToJson(
        StoresCertificationsModel instance) =>
    <String, dynamic>{
      'memberStoreId': instance.memberStoreId,
      'storeName': instance.storeName,
      'status': _$StoresCertificationsStatusEnumMap[instance.status]!,
    };

const _$StoresCertificationsStatusEnumMap = {
  StoresCertificationsStatus.APPROVAL_WAITING: 'APPROVAL_WAITING',
  StoresCertificationsStatus.APPROVAL_COMPLETE: 'APPROVAL_COMPLETE',
  StoresCertificationsStatus.APPROVAL_REFUSAL: 'APPROVAL_REFUSAL',
  StoresCertificationsStatus.APPROVAL_CANCEL: 'APPROVAL_CANCEL',
  StoresCertificationsStatus.APPROVAL_RESIGN: 'APPROVAL_RESIGN',
};
