import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'qr_designer.g.dart';
part 'qr_designer.freezed.dart';

@JsonSerializable()
class QrDesignerListModel {
  List<QrDesigner> designerInfos;

  QrDesignerListModel({
    required this.designerInfos,
  });

  factory QrDesignerListModel.fromJson(Map<String, dynamic> json) =>
      _$QrDesignerListModelFromJson(json);
}

// @JsonSerializable()

@freezed
class QrDesigner with _$QrDesigner {
  factory QrDesigner({
    String? name,
    String? nickname,
    String? mbti,
    String? gender,
    String? birth,
    String? phoneNumber,
    String? address,
  }) = _QrDesigner;

  factory QrDesigner.fromJson(Map<String, dynamic> json) => _$QrDesignerFromJson(json);
}
