import 'package:json_annotation/json_annotation.dart';

part 'comeback_allowance_model.g.dart';

@JsonSerializable()
class ComebackAllowanceModel {
  final String phoneNumber;
  final String bankName;
  final String accountNumber;
  final String idCardImage; // 신분증 사본
  final String bankbookImage; // 통장 사본
  final String smsImage; // 문자 수신 확인

  ComebackAllowanceModel({
    required this.phoneNumber,
    required this.bankName,
    required this.accountNumber,
    required this.idCardImage,
    required this.bankbookImage,
    required this.smsImage,
  });

  factory ComebackAllowanceModel.fromJson(Map<String, dynamic> json) =>
      _$ComebackAllowanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$ComebackAllowanceModelToJson(this);
}
