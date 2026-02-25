// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map<String, dynamic> json) => LoginModel(
      chooseStore: json['chooseStore'] as bool,
      loginChange: json['loginChange'] as bool,
      hasMBTI: json['hasMBTI'] as bool,
    );

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) =>
    <String, dynamic>{
      'chooseStore': instance.chooseStore,
      'loginChange': instance.loginChange,
      'hasMBTI': instance.hasMBTI,
    };
