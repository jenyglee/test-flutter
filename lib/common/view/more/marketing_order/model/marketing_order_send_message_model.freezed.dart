// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_send_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderSendMessageModel _$MarketingOrderSendMessageModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderSendMessageModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderSendMessageModel {
  String get contents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderSendMessageModelCopyWith<MarketingOrderSendMessageModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderSendMessageModelCopyWith<$Res> {
  factory $MarketingOrderSendMessageModelCopyWith(
          MarketingOrderSendMessageModel value,
          $Res Function(MarketingOrderSendMessageModel) then) =
      _$MarketingOrderSendMessageModelCopyWithImpl<$Res,
          MarketingOrderSendMessageModel>;
  @useResult
  $Res call({String contents});
}

/// @nodoc
class _$MarketingOrderSendMessageModelCopyWithImpl<$Res,
        $Val extends MarketingOrderSendMessageModel>
    implements $MarketingOrderSendMessageModelCopyWith<$Res> {
  _$MarketingOrderSendMessageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contents = null,
  }) {
    return _then(_value.copyWith(
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderSendMessageModelImplCopyWith<$Res>
    implements $MarketingOrderSendMessageModelCopyWith<$Res> {
  factory _$$MarketingOrderSendMessageModelImplCopyWith(
          _$MarketingOrderSendMessageModelImpl value,
          $Res Function(_$MarketingOrderSendMessageModelImpl) then) =
      __$$MarketingOrderSendMessageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String contents});
}

/// @nodoc
class __$$MarketingOrderSendMessageModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderSendMessageModelCopyWithImpl<$Res,
        _$MarketingOrderSendMessageModelImpl>
    implements _$$MarketingOrderSendMessageModelImplCopyWith<$Res> {
  __$$MarketingOrderSendMessageModelImplCopyWithImpl(
      _$MarketingOrderSendMessageModelImpl _value,
      $Res Function(_$MarketingOrderSendMessageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contents = null,
  }) {
    return _then(_$MarketingOrderSendMessageModelImpl(
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderSendMessageModelImpl
    implements _MarketingOrderSendMessageModel {
  _$MarketingOrderSendMessageModelImpl({required this.contents});

  factory _$MarketingOrderSendMessageModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MarketingOrderSendMessageModelImplFromJson(json);

  @override
  final String contents;

  @override
  String toString() {
    return 'MarketingOrderSendMessageModel(contents: $contents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderSendMessageModelImpl &&
            (identical(other.contents, contents) ||
                other.contents == contents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, contents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderSendMessageModelImplCopyWith<
          _$MarketingOrderSendMessageModelImpl>
      get copyWith => __$$MarketingOrderSendMessageModelImplCopyWithImpl<
          _$MarketingOrderSendMessageModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderSendMessageModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderSendMessageModel
    implements MarketingOrderSendMessageModel {
  factory _MarketingOrderSendMessageModel({required final String contents}) =
      _$MarketingOrderSendMessageModelImpl;

  factory _MarketingOrderSendMessageModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderSendMessageModelImpl.fromJson;

  @override
  String get contents;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderSendMessageModelImplCopyWith<
          _$MarketingOrderSendMessageModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
