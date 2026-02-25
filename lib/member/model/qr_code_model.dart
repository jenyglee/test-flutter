import 'package:json_annotation/json_annotation.dart';

part 'qr_code_model.g.dart';

@JsonSerializable()
class QrCodeModel {
  final String? path;
  final String? encryptOwnerId;

  QrCodeModel({
    this.path,
    this.encryptOwnerId,
  });

  factory QrCodeModel.fromJson(Map<String, dynamic> json) => _$QrCodeModelFromJson(json);
  Map<String, dynamic> toJson() => _$QrCodeModelToJson(this);
}
