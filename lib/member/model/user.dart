import 'package:json_annotation/json_annotation.dart';
part 'user.g.dart';

@JsonSerializable()
class User {
  final String? email;
  final String? password;
  final String? name;
  final String? birth;
  @JsonKey(name: 'phoneNumber')
  final String? phoneNumber;
  final String? mbti;
  final String? gender;
  final List<int>? termsIds;

  User({
    this.email,
    this.password,
    this.name,
    this.birth,
    this.phoneNumber,
    this.mbti,
    this.gender,
    this.termsIds,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
