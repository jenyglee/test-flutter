import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/phone_certification/model/phone_certification_model.dart';

part 'phone_certification_confirm_model.g.dart';

@JsonSerializable()
class PhoneCertificationConfirmModel {
  final String phoneNumber;
  final int certificationNumber;

  PhoneCertificationConfirmModel({
    required this.phoneNumber,
    required this.certificationNumber,
  });

  factory PhoneCertificationConfirmModel.fromJson(Map<String, dynamic> json) =>
      _$PhoneCertificationConfirmModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneCertificationConfirmModelToJson(this);
}
