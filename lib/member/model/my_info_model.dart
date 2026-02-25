import 'package:json_annotation/json_annotation.dart';

part 'my_info_model.g.dart';

@JsonSerializable()
class MyInfoModel {
  final String email;
  final String name;
  final String mbti;
  // final String gender;
  // final String birth;
  final String nickName;
  final String phoneNumber;
  final String? bankName; // 은행명
  final String? accountNumber; // 은행 계좌번호
  final String? accountHolder; // 은행 예금주
  final String? zimusaId; // 지무사 아이디

  MyInfoModel({
    required this.email,
    required this.name,
    required this.mbti,
    // required this.gender,
    // required this.birth,
    required this.nickName,
    required this.phoneNumber,
    this.bankName,
    this.accountNumber,
    this.accountHolder,
    this.zimusaId,
  });

  factory MyInfoModel.fromJson(Map<String, dynamic> json) => _$MyInfoModelFromJson(json);
}
