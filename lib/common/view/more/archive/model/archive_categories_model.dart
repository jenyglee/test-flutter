import 'package:freezed_annotation/freezed_annotation.dart';

part 'archive_categories_model.freezed.dart';
part 'archive_categories_model.g.dart';

@freezed
class ArchiveCategoriesModel with _$ArchiveCategoriesModel {
  const factory ArchiveCategoriesModel({
    required int archiveCategoryId,
    required String name,
    required bool thumbnailExposureYn,
  }) = _ArchiveCategoriesModel;

  factory ArchiveCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$ArchiveCategoriesModelFromJson(json);
}
