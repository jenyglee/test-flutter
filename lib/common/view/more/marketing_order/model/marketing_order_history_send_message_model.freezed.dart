// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_history_send_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderHistorySendMessageModel
    _$MarketingOrderHistorySendMessageModelFromJson(Map<String, dynamic> json) {
  return _MarketingOrderHistorySendMessageModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderHistorySendMessageModel {
  /// 작성날짜
  String get writeDate => throw _privateConstructorUsedError;

  /// 내용
  String get contents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderHistorySendMessageModelCopyWith<
          MarketingOrderHistorySendMessageModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderHistorySendMessageModelCopyWith<$Res> {
  factory $MarketingOrderHistorySendMessageModelCopyWith(
          MarketingOrderHistorySendMessageModel value,
          $Res Function(MarketingOrderHistorySendMessageModel) then) =
      _$MarketingOrderHistorySendMessageModelCopyWithImpl<$Res,
          MarketingOrderHistorySendMessageModel>;
  @useResult
  $Res call({String writeDate, String contents});
}

/// @nodoc
class _$MarketingOrderHistorySendMessageModelCopyWithImpl<$Res,
        $Val extends MarketingOrderHistorySendMessageModel>
    implements $MarketingOrderHistorySendMessageModelCopyWith<$Res> {
  _$MarketingOrderHistorySendMessageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? writeDate = null,
    Object? contents = null,
  }) {
    return _then(_value.copyWith(
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderHistorySendMessageModelImplCopyWith<$Res>
    implements $MarketingOrderHistorySendMessageModelCopyWith<$Res> {
  factory _$$MarketingOrderHistorySendMessageModelImplCopyWith(
          _$MarketingOrderHistorySendMessageModelImpl value,
          $Res Function(_$MarketingOrderHistorySendMessageModelImpl) then) =
      __$$MarketingOrderHistorySendMessageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String writeDate, String contents});
}

/// @nodoc
class __$$MarketingOrderHistorySendMessageModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderHistorySendMessageModelCopyWithImpl<$Res,
        _$MarketingOrderHistorySendMessageModelImpl>
    implements _$$MarketingOrderHistorySendMessageModelImplCopyWith<$Res> {
  __$$MarketingOrderHistorySendMessageModelImplCopyWithImpl(
      _$MarketingOrderHistorySendMessageModelImpl _value,
      $Res Function(_$MarketingOrderHistorySendMessageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? writeDate = null,
    Object? contents = null,
  }) {
    return _then(_$MarketingOrderHistorySendMessageModelImpl(
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderHistorySendMessageModelImpl
    implements _MarketingOrderHistorySendMessageModel {
  _$MarketingOrderHistorySendMessageModelImpl(
      {required this.writeDate, required this.contents});

  factory _$MarketingOrderHistorySendMessageModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MarketingOrderHistorySendMessageModelImplFromJson(json);

  /// 작성날짜
  @override
  final String writeDate;

  /// 내용
  @override
  final String contents;

  @override
  String toString() {
    return 'MarketingOrderHistorySendMessageModel(writeDate: $writeDate, contents: $contents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderHistorySendMessageModelImpl &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.contents, contents) ||
                other.contents == contents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, writeDate, contents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderHistorySendMessageModelImplCopyWith<
          _$MarketingOrderHistorySendMessageModelImpl>
      get copyWith => __$$MarketingOrderHistorySendMessageModelImplCopyWithImpl<
          _$MarketingOrderHistorySendMessageModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderHistorySendMessageModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderHistorySendMessageModel
    implements MarketingOrderHistorySendMessageModel {
  factory _MarketingOrderHistorySendMessageModel(
          {required final String writeDate, required final String contents}) =
      _$MarketingOrderHistorySendMessageModelImpl;

  factory _MarketingOrderHistorySendMessageModel.fromJson(
          Map<String, dynamic> json) =
      _$MarketingOrderHistorySendMessageModelImpl.fromJson;

  @override

  /// 작성날짜
  String get writeDate;
  @override

  /// 내용
  String get contents;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderHistorySendMessageModelImplCopyWith<
          _$MarketingOrderHistorySendMessageModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
