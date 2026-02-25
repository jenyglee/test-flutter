import 'package:json_annotation/json_annotation.dart';
part 'user_signup_v4.g.dart';

@JsonSerializable()
class UserSingupV4 {
  final String? email;
  final String? password;
  final String? name;
  final String? nickname;
  @JsonKey(name: 'phoneNumber')
  final String? phoneNumber;
  final String? mbti;
  final List<int>? termsIds;
  final String? deviceNumber;

  UserSingupV4({
    this.email,
    this.password,
    this.name,
    this.nickname,
    this.phoneNumber,
    this.mbti,
    this.termsIds,
    this.deviceNumber,
  });

  factory UserSingupV4.fromJson(Map<String, dynamic> json) => _$UserSingupV4FromJson(json);
  Map<String, dynamic> toJson() => _$UserSingupV4ToJson(this);
}
