// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_tutor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RequestTutorModel _$RequestTutorModelFromJson(Map<String, dynamic> json) {
  return _RequestTutorModel.fromJson(json);
}

/// @nodoc
mixin _$RequestTutorModel {
  int get id => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RequestTutorModelCopyWith<RequestTutorModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestTutorModelCopyWith<$Res> {
  factory $RequestTutorModelCopyWith(
          RequestTutorModel value, $Res Function(RequestTutorModel) then) =
      _$RequestTutorModelCopyWithImpl<$Res, RequestTutorModel>;
  @useResult
  $Res call(
      {int id,
      String categoryName,
      String contents,
      String title,
      String? thumbnailUrl});
}

/// @nodoc
class _$RequestTutorModelCopyWithImpl<$Res, $Val extends RequestTutorModel>
    implements $RequestTutorModelCopyWith<$Res> {
  _$RequestTutorModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryName = null,
    Object? contents = null,
    Object? title = null,
    Object? thumbnailUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RequestTutorModelImplCopyWith<$Res>
    implements $RequestTutorModelCopyWith<$Res> {
  factory _$$RequestTutorModelImplCopyWith(_$RequestTutorModelImpl value,
          $Res Function(_$RequestTutorModelImpl) then) =
      __$$RequestTutorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String categoryName,
      String contents,
      String title,
      String? thumbnailUrl});
}

/// @nodoc
class __$$RequestTutorModelImplCopyWithImpl<$Res>
    extends _$RequestTutorModelCopyWithImpl<$Res, _$RequestTutorModelImpl>
    implements _$$RequestTutorModelImplCopyWith<$Res> {
  __$$RequestTutorModelImplCopyWithImpl(_$RequestTutorModelImpl _value,
      $Res Function(_$RequestTutorModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryName = null,
    Object? contents = null,
    Object? title = null,
    Object? thumbnailUrl = freezed,
  }) {
    return _then(_$RequestTutorModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestTutorModelImpl implements _RequestTutorModel {
  const _$RequestTutorModelImpl(
      {required this.id,
      required this.categoryName,
      required this.contents,
      required this.title,
      this.thumbnailUrl});

  factory _$RequestTutorModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestTutorModelImplFromJson(json);

  @override
  final int id;
  @override
  final String categoryName;
  @override
  final String contents;
  @override
  final String title;
  @override
  final String? thumbnailUrl;

  @override
  String toString() {
    return 'RequestTutorModel(id: $id, categoryName: $categoryName, contents: $contents, title: $title, thumbnailUrl: $thumbnailUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestTutorModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, categoryName, contents, title, thumbnailUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestTutorModelImplCopyWith<_$RequestTutorModelImpl> get copyWith =>
      __$$RequestTutorModelImplCopyWithImpl<_$RequestTutorModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestTutorModelImplToJson(
      this,
    );
  }
}

abstract class _RequestTutorModel implements RequestTutorModel {
  const factory _RequestTutorModel(
      {required final int id,
      required final String categoryName,
      required final String contents,
      required final String title,
      final String? thumbnailUrl}) = _$RequestTutorModelImpl;

  factory _RequestTutorModel.fromJson(Map<String, dynamic> json) =
      _$RequestTutorModelImpl.fromJson;

  @override
  int get id;
  @override
  String get categoryName;
  @override
  String get contents;
  @override
  String get title;
  @override
  String? get thumbnailUrl;
  @override
  @JsonKey(ignore: true)
  _$$RequestTutorModelImplCopyWith<_$RequestTutorModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
