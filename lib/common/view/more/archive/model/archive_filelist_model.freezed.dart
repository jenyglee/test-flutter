// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'archive_filelist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ArchiveFileListModel _$ArchiveFileListModelFromJson(Map<String, dynamic> json) {
  return _ArchiveFileListModel.fromJson(json);
}

/// @nodoc
mixin _$ArchiveFileListModel {
  int get archiveFileId => throw _privateConstructorUsedError;
  String get archiveOriginalFileName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ArchiveFileListModelCopyWith<ArchiveFileListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ArchiveFileListModelCopyWith<$Res> {
  factory $ArchiveFileListModelCopyWith(ArchiveFileListModel value,
          $Res Function(ArchiveFileListModel) then) =
      _$ArchiveFileListModelCopyWithImpl<$Res, ArchiveFileListModel>;
  @useResult
  $Res call({int archiveFileId, String archiveOriginalFileName});
}

/// @nodoc
class _$ArchiveFileListModelCopyWithImpl<$Res,
        $Val extends ArchiveFileListModel>
    implements $ArchiveFileListModelCopyWith<$Res> {
  _$ArchiveFileListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveFileId = null,
    Object? archiveOriginalFileName = null,
  }) {
    return _then(_value.copyWith(
      archiveFileId: null == archiveFileId
          ? _value.archiveFileId
          : archiveFileId // ignore: cast_nullable_to_non_nullable
              as int,
      archiveOriginalFileName: null == archiveOriginalFileName
          ? _value.archiveOriginalFileName
          : archiveOriginalFileName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ArchiveFileListModelImplCopyWith<$Res>
    implements $ArchiveFileListModelCopyWith<$Res> {
  factory _$$ArchiveFileListModelImplCopyWith(_$ArchiveFileListModelImpl value,
          $Res Function(_$ArchiveFileListModelImpl) then) =
      __$$ArchiveFileListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int archiveFileId, String archiveOriginalFileName});
}

/// @nodoc
class __$$ArchiveFileListModelImplCopyWithImpl<$Res>
    extends _$ArchiveFileListModelCopyWithImpl<$Res, _$ArchiveFileListModelImpl>
    implements _$$ArchiveFileListModelImplCopyWith<$Res> {
  __$$ArchiveFileListModelImplCopyWithImpl(_$ArchiveFileListModelImpl _value,
      $Res Function(_$ArchiveFileListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveFileId = null,
    Object? archiveOriginalFileName = null,
  }) {
    return _then(_$ArchiveFileListModelImpl(
      archiveFileId: null == archiveFileId
          ? _value.archiveFileId
          : archiveFileId // ignore: cast_nullable_to_non_nullable
              as int,
      archiveOriginalFileName: null == archiveOriginalFileName
          ? _value.archiveOriginalFileName
          : archiveOriginalFileName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ArchiveFileListModelImpl implements _ArchiveFileListModel {
  const _$ArchiveFileListModelImpl(
      {required this.archiveFileId, required this.archiveOriginalFileName});

  factory _$ArchiveFileListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ArchiveFileListModelImplFromJson(json);

  @override
  final int archiveFileId;
  @override
  final String archiveOriginalFileName;

  @override
  String toString() {
    return 'ArchiveFileListModel(archiveFileId: $archiveFileId, archiveOriginalFileName: $archiveOriginalFileName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArchiveFileListModelImpl &&
            (identical(other.archiveFileId, archiveFileId) ||
                other.archiveFileId == archiveFileId) &&
            (identical(
                    other.archiveOriginalFileName, archiveOriginalFileName) ||
                other.archiveOriginalFileName == archiveOriginalFileName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, archiveFileId, archiveOriginalFileName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ArchiveFileListModelImplCopyWith<_$ArchiveFileListModelImpl>
      get copyWith =>
          __$$ArchiveFileListModelImplCopyWithImpl<_$ArchiveFileListModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ArchiveFileListModelImplToJson(
      this,
    );
  }
}

abstract class _ArchiveFileListModel implements ArchiveFileListModel {
  const factory _ArchiveFileListModel(
          {required final int archiveFileId,
          required final String archiveOriginalFileName}) =
      _$ArchiveFileListModelImpl;

  factory _ArchiveFileListModel.fromJson(Map<String, dynamic> json) =
      _$ArchiveFileListModelImpl.fromJson;

  @override
  int get archiveFileId;
  @override
  String get archiveOriginalFileName;
  @override
  @JsonKey(ignore: true)
  _$$ArchiveFileListModelImplCopyWith<_$ArchiveFileListModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
