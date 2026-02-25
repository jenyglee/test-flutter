// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'archive_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ArchiveModel _$ArchiveModelFromJson(Map<String, dynamic> json) {
  return _ArchiveModel.fromJson(json);
}

/// @nodoc
mixin _$ArchiveModel {
  int get archiveId => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  bool get thumbnailExposureYn => throw _privateConstructorUsedError;
  bool get approvedReplyYn => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ArchiveModelCopyWith<ArchiveModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ArchiveModelCopyWith<$Res> {
  factory $ArchiveModelCopyWith(
          ArchiveModel value, $Res Function(ArchiveModel) then) =
      _$ArchiveModelCopyWithImpl<$Res, ArchiveModel>;
  @useResult
  $Res call(
      {int archiveId,
      String categoryName,
      String title,
      String? thumbnailUrl,
      bool thumbnailExposureYn,
      bool approvedReplyYn});
}

/// @nodoc
class _$ArchiveModelCopyWithImpl<$Res, $Val extends ArchiveModel>
    implements $ArchiveModelCopyWith<$Res> {
  _$ArchiveModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveId = null,
    Object? categoryName = null,
    Object? title = null,
    Object? thumbnailUrl = freezed,
    Object? thumbnailExposureYn = null,
    Object? approvedReplyYn = null,
  }) {
    return _then(_value.copyWith(
      archiveId: null == archiveId
          ? _value.archiveId
          : archiveId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailExposureYn: null == thumbnailExposureYn
          ? _value.thumbnailExposureYn
          : thumbnailExposureYn // ignore: cast_nullable_to_non_nullable
              as bool,
      approvedReplyYn: null == approvedReplyYn
          ? _value.approvedReplyYn
          : approvedReplyYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ArchiveModelImplCopyWith<$Res>
    implements $ArchiveModelCopyWith<$Res> {
  factory _$$ArchiveModelImplCopyWith(
          _$ArchiveModelImpl value, $Res Function(_$ArchiveModelImpl) then) =
      __$$ArchiveModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int archiveId,
      String categoryName,
      String title,
      String? thumbnailUrl,
      bool thumbnailExposureYn,
      bool approvedReplyYn});
}

/// @nodoc
class __$$ArchiveModelImplCopyWithImpl<$Res>
    extends _$ArchiveModelCopyWithImpl<$Res, _$ArchiveModelImpl>
    implements _$$ArchiveModelImplCopyWith<$Res> {
  __$$ArchiveModelImplCopyWithImpl(
      _$ArchiveModelImpl _value, $Res Function(_$ArchiveModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveId = null,
    Object? categoryName = null,
    Object? title = null,
    Object? thumbnailUrl = freezed,
    Object? thumbnailExposureYn = null,
    Object? approvedReplyYn = null,
  }) {
    return _then(_$ArchiveModelImpl(
      archiveId: null == archiveId
          ? _value.archiveId
          : archiveId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailExposureYn: null == thumbnailExposureYn
          ? _value.thumbnailExposureYn
          : thumbnailExposureYn // ignore: cast_nullable_to_non_nullable
              as bool,
      approvedReplyYn: null == approvedReplyYn
          ? _value.approvedReplyYn
          : approvedReplyYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ArchiveModelImpl implements _ArchiveModel {
  const _$ArchiveModelImpl(
      {required this.archiveId,
      required this.categoryName,
      required this.title,
      this.thumbnailUrl,
      required this.thumbnailExposureYn,
      required this.approvedReplyYn});

  factory _$ArchiveModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ArchiveModelImplFromJson(json);

  @override
  final int archiveId;
  @override
  final String categoryName;
  @override
  final String title;
  @override
  final String? thumbnailUrl;
  @override
  final bool thumbnailExposureYn;
  @override
  final bool approvedReplyYn;

  @override
  String toString() {
    return 'ArchiveModel(archiveId: $archiveId, categoryName: $categoryName, title: $title, thumbnailUrl: $thumbnailUrl, thumbnailExposureYn: $thumbnailExposureYn, approvedReplyYn: $approvedReplyYn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArchiveModelImpl &&
            (identical(other.archiveId, archiveId) ||
                other.archiveId == archiveId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.thumbnailExposureYn, thumbnailExposureYn) ||
                other.thumbnailExposureYn == thumbnailExposureYn) &&
            (identical(other.approvedReplyYn, approvedReplyYn) ||
                other.approvedReplyYn == approvedReplyYn));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, archiveId, categoryName, title,
      thumbnailUrl, thumbnailExposureYn, approvedReplyYn);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ArchiveModelImplCopyWith<_$ArchiveModelImpl> get copyWith =>
      __$$ArchiveModelImplCopyWithImpl<_$ArchiveModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ArchiveModelImplToJson(
      this,
    );
  }
}

abstract class _ArchiveModel implements ArchiveModel {
  const factory _ArchiveModel(
      {required final int archiveId,
      required final String categoryName,
      required final String title,
      final String? thumbnailUrl,
      required final bool thumbnailExposureYn,
      required final bool approvedReplyYn}) = _$ArchiveModelImpl;

  factory _ArchiveModel.fromJson(Map<String, dynamic> json) =
      _$ArchiveModelImpl.fromJson;

  @override
  int get archiveId;
  @override
  String get categoryName;
  @override
  String get title;
  @override
  String? get thumbnailUrl;
  @override
  bool get thumbnailExposureYn;
  @override
  bool get approvedReplyYn;
  @override
  @JsonKey(ignore: true)
  _$$ArchiveModelImplCopyWith<_$ArchiveModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
