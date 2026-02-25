import 'package:json_annotation/json_annotation.dart';
part 'contractor_model.g.dart';

@JsonSerializable()
class ContractorModel {
  List<ContractorResponse?> salonInfos;
  int? page;
  bool? first;
  bool? last;

  ContractorModel({
    required this.salonInfos,
    this.page,
    this.first,
    this.last,
  });

  factory ContractorModel.fromJson(Map<String, dynamic> json) => _$ContractorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContractorModelToJson(this);
}

@JsonSerializable()
class ContractorResponse {
  final int salonId;
  final String title;
  String? contents;
  String? representationImage;
  String? logoImage;
  String? representationColor;
  String? linkUrl;

  ContractorResponse({
    required this.salonId,
    this.contents,
    this.representationImage,
    required this.title,
    this.logoImage,
    this.representationColor,
    this.linkUrl,
  });

  factory ContractorResponse.fromJson(Map<String, dynamic> json) =>
      _$ContractorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ContractorResponseToJson(this);
}
