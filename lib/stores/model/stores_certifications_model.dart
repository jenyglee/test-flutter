import 'package:json_annotation/json_annotation.dart';

part 'stores_certifications_model.g.dart';

enum StoresCertificationsStatus {
  APPROVAL_WAITING,
  APPROVAL_COMPLETE,
  APPROVAL_REFUSAL,
  APPROVAL_CANCEL,
  APPROVAL_RESIGN,
}

@JsonSerializable()
class StoresCertificationsModel {
  int memberStoreId; // 회원 매장 id
  String storeName; // 매장명
  StoresCertificationsStatus
      status; // 매장 승인 상태(APPROVAL_WAITING, APPROVAL_COMPLETE, APPROVAL_REFUSAL, APPROVAL_CANCEL)

  StoresCertificationsModel({
    required this.memberStoreId,
    required this.storeName,
    required this.status,
  });

  factory StoresCertificationsModel.fromJson(Map<String, dynamic> json) =>
      _$StoresCertificationsModelFromJson(json);
}
