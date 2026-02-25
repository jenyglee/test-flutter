import 'package:json_annotation/json_annotation.dart';
part 'account_info.g.dart';

@JsonSerializable()
class AccountInfo {
  final String bankName;
  final String accountNumber;
  final String accountHolder;

  AccountInfo({
    required this.bankName,
    required this.accountNumber,
    required this.accountHolder,
  });

  factory AccountInfo.fromJson(Map<String, dynamic> json) => _$AccountInfoFromJson(json);
}
