import 'package:json_annotation/json_annotation.dart';

part 'bank_account_model.g.dart';

@JsonSerializable()
class BankAccountModel {
  final String bankName;
  final String accountNumber;
  final String accountHolder;

  BankAccountModel({
    required this.bankName,
    required this.accountNumber,
    required this.accountHolder,
  });

  factory BankAccountModel.fromJson(Map<String, dynamic> json) => _$BankAccountModelFromJson(json);
  Map<String, dynamic> toJson() => _$BankAccountModelToJson(this);
}
