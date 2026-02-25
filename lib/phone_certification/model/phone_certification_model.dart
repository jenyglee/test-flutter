import 'package:json_annotation/json_annotation.dart';

part 'phone_certification_model.g.dart';

@JsonSerializable()
class PhoneCertificationModel {
  final String requestId;
  final DateTime requestTime;
  final String statusCode;
  final String statusName;

  PhoneCertificationModel({
    required this.requestId,
    required this.requestTime,
    required this.statusCode,
    required this.statusName,
  });

  factory PhoneCertificationModel.fromJson(Map<String, dynamic> json) =>
      _$PhoneCertificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneCertificationModelToJson(this);
}
