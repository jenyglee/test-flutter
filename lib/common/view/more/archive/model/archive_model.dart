// lib/archive/model/archive_response_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
part 'archive_model.freezed.dart';
part 'archive_model.g.dart';

@freezed
class ArchiveModel with _$ArchiveModel {
  const factory ArchiveModel({
    required int archiveId,
    required String categoryName,
    required String title,
    String? thumbnailUrl,
    required bool thumbnailExposureYn,
    required bool approvedReplyYn,
  }) = _ArchiveModel;

  factory ArchiveModel.fromJson(Map<String, dynamic> json) => _$ArchiveModelFromJson(json);
}
