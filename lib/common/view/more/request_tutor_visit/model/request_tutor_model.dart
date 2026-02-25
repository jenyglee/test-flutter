// lib/archive/model/archive_response_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
part 'request_tutor_model.freezed.dart';
part 'request_tutor_model.g.dart';

@freezed
class RequestTutorModel with _$RequestTutorModel {
  const factory RequestTutorModel({
    required int id,
    required String categoryName,
    required String contents,
    required String title,
    String? thumbnailUrl,
  }) = _RequestTutorModel;

  factory RequestTutorModel.fromJson(Map<String, dynamic> json) =>
      _$RequestTutorModelFromJson(json);
}
