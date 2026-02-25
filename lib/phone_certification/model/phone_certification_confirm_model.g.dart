// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_certification_confirm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneCertificationConfirmModel _$PhoneCertificationConfirmModelFromJson(
        Map<String, dynamic> json) =>
    PhoneCertificationConfirmModel(
      phoneNumber: json['phoneNumber'] as String,
      certificationNumber: (json['certificationNumber'] as num).toInt(),
    );

Map<String, dynamic> _$PhoneCertificationConfirmModelToJson(
        PhoneCertificationConfirmModel instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'certificationNumber': instance.certificationNumber,
    };
