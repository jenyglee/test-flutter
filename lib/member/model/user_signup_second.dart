import 'package:json_annotation/json_annotation.dart';
part 'user_signup_second.g.dart';

@JsonSerializable()
class UserSingupSecond {
  final String? email;
  final String? password;
  final String? name;
  @JsonKey(name: 'phoneNumber')
  final String? phoneNumber;
  final String? mbti;
  final List<int>? termsIds;
  final int? storeId;

  UserSingupSecond({
    this.email,
    this.password,
    this.name,
    this.phoneNumber,
    this.mbti,
    this.termsIds,
    this.storeId,
  });

  factory UserSingupSecond.fromJson(Map<String, dynamic> json) => _$UserSingupSecondFromJson(json);
  Map<String, dynamic> toJson() => _$UserSingupSecondToJson(this);
}
