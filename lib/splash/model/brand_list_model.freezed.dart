// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'brand_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BrandListModel _$BrandListModelFromJson(Map<String, dynamic> json) {
  return _BrandListModel.fromJson(json);
}

/// @nodoc
mixin _$BrandListModel {
  String get type => throw _privateConstructorUsedError;
  int get brandInfoId => throw _privateConstructorUsedError;
  String? get iconImage => throw _privateConstructorUsedError;
  String? get iconTitle => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get logoImage => throw _privateConstructorUsedError;
  String? get logoTitle => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BrandListModelCopyWith<BrandListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandListModelCopyWith<$Res> {
  factory $BrandListModelCopyWith(
          BrandListModel value, $Res Function(BrandListModel) then) =
      _$BrandListModelCopyWithImpl<$Res, BrandListModel>;
  @useResult
  $Res call(
      {String type,
      int brandInfoId,
      String? iconImage,
      String? iconTitle,
      String? url,
      String? logoImage,
      String? logoTitle});
}

/// @nodoc
class _$BrandListModelCopyWithImpl<$Res, $Val extends BrandListModel>
    implements $BrandListModelCopyWith<$Res> {
  _$BrandListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? brandInfoId = null,
    Object? iconImage = freezed,
    Object? iconTitle = freezed,
    Object? url = freezed,
    Object? logoImage = freezed,
    Object? logoTitle = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      brandInfoId: null == brandInfoId
          ? _value.brandInfoId
          : brandInfoId // ignore: cast_nullable_to_non_nullable
              as int,
      iconImage: freezed == iconImage
          ? _value.iconImage
          : iconImage // ignore: cast_nullable_to_non_nullable
              as String?,
      iconTitle: freezed == iconTitle
          ? _value.iconTitle
          : iconTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      logoImage: freezed == logoImage
          ? _value.logoImage
          : logoImage // ignore: cast_nullable_to_non_nullable
              as String?,
      logoTitle: freezed == logoTitle
          ? _value.logoTitle
          : logoTitle // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BrandListModelImplCopyWith<$Res>
    implements $BrandListModelCopyWith<$Res> {
  factory _$$BrandListModelImplCopyWith(_$BrandListModelImpl value,
          $Res Function(_$BrandListModelImpl) then) =
      __$$BrandListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      int brandInfoId,
      String? iconImage,
      String? iconTitle,
      String? url,
      String? logoImage,
      String? logoTitle});
}

/// @nodoc
class __$$BrandListModelImplCopyWithImpl<$Res>
    extends _$BrandListModelCopyWithImpl<$Res, _$BrandListModelImpl>
    implements _$$BrandListModelImplCopyWith<$Res> {
  __$$BrandListModelImplCopyWithImpl(
      _$BrandListModelImpl _value, $Res Function(_$BrandListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? brandInfoId = null,
    Object? iconImage = freezed,
    Object? iconTitle = freezed,
    Object? url = freezed,
    Object? logoImage = freezed,
    Object? logoTitle = freezed,
  }) {
    return _then(_$BrandListModelImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      brandInfoId: null == brandInfoId
          ? _value.brandInfoId
          : brandInfoId // ignore: cast_nullable_to_non_nullable
              as int,
      iconImage: freezed == iconImage
          ? _value.iconImage
          : iconImage // ignore: cast_nullable_to_non_nullable
              as String?,
      iconTitle: freezed == iconTitle
          ? _value.iconTitle
          : iconTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      logoImage: freezed == logoImage
          ? _value.logoImage
          : logoImage // ignore: cast_nullable_to_non_nullable
              as String?,
      logoTitle: freezed == logoTitle
          ? _value.logoTitle
          : logoTitle // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandListModelImpl implements _BrandListModel {
  const _$BrandListModelImpl(
      {required this.type,
      required this.brandInfoId,
      this.iconImage,
      this.iconTitle,
      this.url,
      this.logoImage,
      this.logoTitle});

  factory _$BrandListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandListModelImplFromJson(json);

  @override
  final String type;
  @override
  final int brandInfoId;
  @override
  final String? iconImage;
  @override
  final String? iconTitle;
  @override
  final String? url;
  @override
  final String? logoImage;
  @override
  final String? logoTitle;

  @override
  String toString() {
    return 'BrandListModel(type: $type, brandInfoId: $brandInfoId, iconImage: $iconImage, iconTitle: $iconTitle, url: $url, logoImage: $logoImage, logoTitle: $logoTitle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandListModelImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.brandInfoId, brandInfoId) ||
                other.brandInfoId == brandInfoId) &&
            (identical(other.iconImage, iconImage) ||
                other.iconImage == iconImage) &&
            (identical(other.iconTitle, iconTitle) ||
                other.iconTitle == iconTitle) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.logoImage, logoImage) ||
                other.logoImage == logoImage) &&
            (identical(other.logoTitle, logoTitle) ||
                other.logoTitle == logoTitle));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, brandInfoId, iconImage,
      iconTitle, url, logoImage, logoTitle);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandListModelImplCopyWith<_$BrandListModelImpl> get copyWith =>
      __$$BrandListModelImplCopyWithImpl<_$BrandListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandListModelImplToJson(
      this,
    );
  }
}

abstract class _BrandListModel implements BrandListModel {
  const factory _BrandListModel(
      {required final String type,
      required final int brandInfoId,
      final String? iconImage,
      final String? iconTitle,
      final String? url,
      final String? logoImage,
      final String? logoTitle}) = _$BrandListModelImpl;

  factory _BrandListModel.fromJson(Map<String, dynamic> json) =
      _$BrandListModelImpl.fromJson;

  @override
  String get type;
  @override
  int get brandInfoId;
  @override
  String? get iconImage;
  @override
  String? get iconTitle;
  @override
  String? get url;
  @override
  String? get logoImage;
  @override
  String? get logoTitle;
  @override
  @JsonKey(ignore: true)
  _$$BrandListModelImplCopyWith<_$BrandListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
