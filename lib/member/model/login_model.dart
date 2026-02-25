import 'package:json_annotation/json_annotation.dart';
part 'login_model.g.dart';

@JsonSerializable()
class LoginModel {
  final bool chooseStore;
  final bool loginChange;
  bool hasMBTI = false;

  LoginModel({
    required this.chooseStore,
    required this.loginChange,
    required this.hasMBTI,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => _$LoginModelFromJson(json);
}
