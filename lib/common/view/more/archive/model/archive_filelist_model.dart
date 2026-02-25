import 'package:freezed_annotation/freezed_annotation.dart';

part 'archive_filelist_model.freezed.dart';
part 'archive_filelist_model.g.dart';

@freezed
class ArchiveFileListModel with _$ArchiveFileListModel {
  const factory ArchiveFileListModel({
    required int archiveFileId,
    required String archiveOriginalFileName,
  }) = _ArchiveFileListModel;

  factory ArchiveFileListModel.fromJson(Map<String, dynamic> json) =>
      _$ArchiveFileListModelFromJson(json);
}
