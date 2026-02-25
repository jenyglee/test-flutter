// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_image_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderImageModel _$MarketingOrderImageModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderImageModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderImageModel {
  String get bannerUrl => throw _privateConstructorUsedError;
  String get detailsUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderImageModelCopyWith<MarketingOrderImageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderImageModelCopyWith<$Res> {
  factory $MarketingOrderImageModelCopyWith(MarketingOrderImageModel value,
          $Res Function(MarketingOrderImageModel) then) =
      _$MarketingOrderImageModelCopyWithImpl<$Res, MarketingOrderImageModel>;
  @useResult
  $Res call({String bannerUrl, String detailsUrl});
}

/// @nodoc
class _$MarketingOrderImageModelCopyWithImpl<$Res,
        $Val extends MarketingOrderImageModel>
    implements $MarketingOrderImageModelCopyWith<$Res> {
  _$MarketingOrderImageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bannerUrl = null,
    Object? detailsUrl = null,
  }) {
    return _then(_value.copyWith(
      bannerUrl: null == bannerUrl
          ? _value.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String,
      detailsUrl: null == detailsUrl
          ? _value.detailsUrl
          : detailsUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderImageModelImplCopyWith<$Res>
    implements $MarketingOrderImageModelCopyWith<$Res> {
  factory _$$MarketingOrderImageModelImplCopyWith(
          _$MarketingOrderImageModelImpl value,
          $Res Function(_$MarketingOrderImageModelImpl) then) =
      __$$MarketingOrderImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String bannerUrl, String detailsUrl});
}

/// @nodoc
class __$$MarketingOrderImageModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderImageModelCopyWithImpl<$Res,
        _$MarketingOrderImageModelImpl>
    implements _$$MarketingOrderImageModelImplCopyWith<$Res> {
  __$$MarketingOrderImageModelImplCopyWithImpl(
      _$MarketingOrderImageModelImpl _value,
      $Res Function(_$MarketingOrderImageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bannerUrl = null,
    Object? detailsUrl = null,
  }) {
    return _then(_$MarketingOrderImageModelImpl(
      bannerUrl: null == bannerUrl
          ? _value.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String,
      detailsUrl: null == detailsUrl
          ? _value.detailsUrl
          : detailsUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderImageModelImpl implements _MarketingOrderImageModel {
  const _$MarketingOrderImageModelImpl(
      {required this.bannerUrl, required this.detailsUrl});

  factory _$MarketingOrderImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderImageModelImplFromJson(json);

  @override
  final String bannerUrl;
  @override
  final String detailsUrl;

  @override
  String toString() {
    return 'MarketingOrderImageModel(bannerUrl: $bannerUrl, detailsUrl: $detailsUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderImageModelImpl &&
            (identical(other.bannerUrl, bannerUrl) ||
                other.bannerUrl == bannerUrl) &&
            (identical(other.detailsUrl, detailsUrl) ||
                other.detailsUrl == detailsUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, bannerUrl, detailsUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderImageModelImplCopyWith<_$MarketingOrderImageModelImpl>
      get copyWith => __$$MarketingOrderImageModelImplCopyWithImpl<
          _$MarketingOrderImageModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderImageModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderImageModel implements MarketingOrderImageModel {
  const factory _MarketingOrderImageModel(
      {required final String bannerUrl,
      required final String detailsUrl}) = _$MarketingOrderImageModelImpl;

  factory _MarketingOrderImageModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderImageModelImpl.fromJson;

  @override
  String get bannerUrl;
  @override
  String get detailsUrl;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderImageModelImplCopyWith<_$MarketingOrderImageModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
