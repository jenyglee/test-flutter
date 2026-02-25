import 'package:json_annotation/json_annotation.dart';

part 'signup_terms_model.g.dart';

@JsonSerializable()
class SignUpTermsModel {
  final int termsId;
  final String type;
  final bool requireYn;
  final int orders;
  final String title;
  final String contents;
  final bool isDetail;

  SignUpTermsModel({
    required this.termsId,
    required this.type,
    required this.requireYn,
    required this.orders,
    required this.title,
    required this.contents,
    required this.isDetail,
  });

  factory SignUpTermsModel.fromJson(Map<String, dynamic> json) => _$SignUpTermsModelFromJson(json);
}
