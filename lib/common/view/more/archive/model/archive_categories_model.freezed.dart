// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'archive_categories_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ArchiveCategoriesModel _$ArchiveCategoriesModelFromJson(
    Map<String, dynamic> json) {
  return _ArchiveCategoriesModel.fromJson(json);
}

/// @nodoc
mixin _$ArchiveCategoriesModel {
  int get archiveCategoryId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get thumbnailExposureYn => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ArchiveCategoriesModelCopyWith<ArchiveCategoriesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ArchiveCategoriesModelCopyWith<$Res> {
  factory $ArchiveCategoriesModelCopyWith(ArchiveCategoriesModel value,
          $Res Function(ArchiveCategoriesModel) then) =
      _$ArchiveCategoriesModelCopyWithImpl<$Res, ArchiveCategoriesModel>;
  @useResult
  $Res call({int archiveCategoryId, String name, bool thumbnailExposureYn});
}

/// @nodoc
class _$ArchiveCategoriesModelCopyWithImpl<$Res,
        $Val extends ArchiveCategoriesModel>
    implements $ArchiveCategoriesModelCopyWith<$Res> {
  _$ArchiveCategoriesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveCategoryId = null,
    Object? name = null,
    Object? thumbnailExposureYn = null,
  }) {
    return _then(_value.copyWith(
      archiveCategoryId: null == archiveCategoryId
          ? _value.archiveCategoryId
          : archiveCategoryId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailExposureYn: null == thumbnailExposureYn
          ? _value.thumbnailExposureYn
          : thumbnailExposureYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ArchiveCategoriesModelImplCopyWith<$Res>
    implements $ArchiveCategoriesModelCopyWith<$Res> {
  factory _$$ArchiveCategoriesModelImplCopyWith(
          _$ArchiveCategoriesModelImpl value,
          $Res Function(_$ArchiveCategoriesModelImpl) then) =
      __$$ArchiveCategoriesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int archiveCategoryId, String name, bool thumbnailExposureYn});
}

/// @nodoc
class __$$ArchiveCategoriesModelImplCopyWithImpl<$Res>
    extends _$ArchiveCategoriesModelCopyWithImpl<$Res,
        _$ArchiveCategoriesModelImpl>
    implements _$$ArchiveCategoriesModelImplCopyWith<$Res> {
  __$$ArchiveCategoriesModelImplCopyWithImpl(
      _$ArchiveCategoriesModelImpl _value,
      $Res Function(_$ArchiveCategoriesModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? archiveCategoryId = null,
    Object? name = null,
    Object? thumbnailExposureYn = null,
  }) {
    return _then(_$ArchiveCategoriesModelImpl(
      archiveCategoryId: null == archiveCategoryId
          ? _value.archiveCategoryId
          : archiveCategoryId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailExposureYn: null == thumbnailExposureYn
          ? _value.thumbnailExposureYn
          : thumbnailExposureYn // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ArchiveCategoriesModelImpl implements _ArchiveCategoriesModel {
  const _$ArchiveCategoriesModelImpl(
      {required this.archiveCategoryId,
      required this.name,
      required this.thumbnailExposureYn});

  factory _$ArchiveCategoriesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ArchiveCategoriesModelImplFromJson(json);

  @override
  final int archiveCategoryId;
  @override
  final String name;
  @override
  final bool thumbnailExposureYn;

  @override
  String toString() {
    return 'ArchiveCategoriesModel(archiveCategoryId: $archiveCategoryId, name: $name, thumbnailExposureYn: $thumbnailExposureYn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArchiveCategoriesModelImpl &&
            (identical(other.archiveCategoryId, archiveCategoryId) ||
                other.archiveCategoryId == archiveCategoryId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.thumbnailExposureYn, thumbnailExposureYn) ||
                other.thumbnailExposureYn == thumbnailExposureYn));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, archiveCategoryId, name, thumbnailExposureYn);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ArchiveCategoriesModelImplCopyWith<_$ArchiveCategoriesModelImpl>
      get copyWith => __$$ArchiveCategoriesModelImplCopyWithImpl<
          _$ArchiveCategoriesModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ArchiveCategoriesModelImplToJson(
      this,
    );
  }
}

abstract class _ArchiveCategoriesModel implements ArchiveCategoriesModel {
  const factory _ArchiveCategoriesModel(
      {required final int archiveCategoryId,
      required final String name,
      required final bool thumbnailExposureYn}) = _$ArchiveCategoriesModelImpl;

  factory _ArchiveCategoriesModel.fromJson(Map<String, dynamic> json) =
      _$ArchiveCategoriesModelImpl.fromJson;

  @override
  int get archiveCategoryId;
  @override
  String get name;
  @override
  bool get thumbnailExposureYn;
  @override
  @JsonKey(ignore: true)
  _$$ArchiveCategoriesModelImplCopyWith<_$ArchiveCategoriesModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
