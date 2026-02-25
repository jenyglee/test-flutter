import 'package:json_annotation/json_annotation.dart';

part 'comeback_allowance_request.g.dart';

@JsonSerializable()
class ComebackAllowanceRequest {
  final String phoneNumber;
  final String bankName;
  final String accountHolder;
  final String accountNumber;

  ComebackAllowanceRequest({
    required this.phoneNumber,
    required this.bankName,
    required this.accountHolder,
    required this.accountNumber,
  });

  factory ComebackAllowanceRequest.fromJson(Map<String, dynamic> json) =>
      _$ComebackAllowanceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ComebackAllowanceRequestToJson(this);
}
