import 'package:json_annotation/json_annotation.dart';
part 'designer_info.g.dart';

@JsonSerializable()
class DesignerInfo {
  final String storeName;
  final String name;
  final String nickname;
  final String mbti;

  final String phoneNumber;
  final StaffAddressResponse? staffAddressResponse;
  final String? joinDate;
  final String? endDate;
  final String? bankName;
  final String? accountNumber;
  final String? accountHolder;
  final bool? ownerFlag;

  DesignerInfo({
    required this.storeName,
    required this.name,
    required this.nickname,
    required this.mbti,
    required this.phoneNumber,
    required this.staffAddressResponse,
    this.joinDate,
    this.endDate,
    this.bankName,
    this.accountNumber,
    this.accountHolder,
    this.ownerFlag,
  });

  factory DesignerInfo.fromJson(Map<String, dynamic> json) => _$DesignerInfoFromJson(json);
}

@JsonSerializable()
class StaffAddressResponse {
  final String? address;
  final String? buildingName;
  final String? roadAddress;
  final String? jibunAddress;
  final String? detailsAddress;

  StaffAddressResponse({
    this.address,
    this.buildingName,
    this.roadAddress,
    this.jibunAddress,
    this.detailsAddress,
  });

  factory StaffAddressResponse.fromJson(Map<String, dynamic> json) =>
      _$StaffAddressResponseFromJson(json);
}
