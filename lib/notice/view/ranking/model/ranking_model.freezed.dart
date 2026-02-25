// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankingModel _$RankingModelFromJson(Map<String, dynamic> json) {
  return _RankingModel.fromJson(json);
}

/// @nodoc
mixin _$RankingModel {
  String get order => throw _privateConstructorUsedError; // 순위
  int? get gapOrder => throw _privateConstructorUsedError; // 순위 변동
  String get brandName => throw _privateConstructorUsedError; // 브랜드명
  String get storeName => throw _privateConstructorUsedError; // 지점명
  String get nickname => throw _privateConstructorUsedError; // 디자이너명
  String get percent => throw _privateConstructorUsedError; // 퍼센트
  String get amount => throw _privateConstructorUsedError; // 시간/돈/정보의 양
  String? get city => throw _privateConstructorUsedError; // 시도
  bool? get isDeadline => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankingModelCopyWith<RankingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingModelCopyWith<$Res> {
  factory $RankingModelCopyWith(
          RankingModel value, $Res Function(RankingModel) then) =
      _$RankingModelCopyWithImpl<$Res, RankingModel>;
  @useResult
  $Res call(
      {String order,
      int? gapOrder,
      String brandName,
      String storeName,
      String nickname,
      String percent,
      String amount,
      String? city,
      bool? isDeadline});
}

/// @nodoc
class _$RankingModelCopyWithImpl<$Res, $Val extends RankingModel>
    implements $RankingModelCopyWith<$Res> {
  _$RankingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? gapOrder = freezed,
    Object? brandName = null,
    Object? storeName = null,
    Object? nickname = null,
    Object? percent = null,
    Object? amount = null,
    Object? city = freezed,
    Object? isDeadline = freezed,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as String,
      gapOrder: freezed == gapOrder
          ? _value.gapOrder
          : gapOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      brandName: null == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeadline: freezed == isDeadline
          ? _value.isDeadline
          : isDeadline // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankingModelImplCopyWith<$Res>
    implements $RankingModelCopyWith<$Res> {
  factory _$$RankingModelImplCopyWith(
          _$RankingModelImpl value, $Res Function(_$RankingModelImpl) then) =
      __$$RankingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String order,
      int? gapOrder,
      String brandName,
      String storeName,
      String nickname,
      String percent,
      String amount,
      String? city,
      bool? isDeadline});
}

/// @nodoc
class __$$RankingModelImplCopyWithImpl<$Res>
    extends _$RankingModelCopyWithImpl<$Res, _$RankingModelImpl>
    implements _$$RankingModelImplCopyWith<$Res> {
  __$$RankingModelImplCopyWithImpl(
      _$RankingModelImpl _value, $Res Function(_$RankingModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? gapOrder = freezed,
    Object? brandName = null,
    Object? storeName = null,
    Object? nickname = null,
    Object? percent = null,
    Object? amount = null,
    Object? city = freezed,
    Object? isDeadline = freezed,
  }) {
    return _then(_$RankingModelImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as String,
      gapOrder: freezed == gapOrder
          ? _value.gapOrder
          : gapOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      brandName: null == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeadline: freezed == isDeadline
          ? _value.isDeadline
          : isDeadline // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingModelImpl implements _RankingModel {
  const _$RankingModelImpl(
      {required this.order,
      this.gapOrder,
      required this.brandName,
      required this.storeName,
      required this.nickname,
      required this.percent,
      required this.amount,
      this.city,
      this.isDeadline});

  factory _$RankingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingModelImplFromJson(json);

  @override
  final String order;
// 순위
  @override
  final int? gapOrder;
// 순위 변동
  @override
  final String brandName;
// 브랜드명
  @override
  final String storeName;
// 지점명
  @override
  final String nickname;
// 디자이너명
  @override
  final String percent;
// 퍼센트
  @override
  final String amount;
// 시간/돈/정보의 양
  @override
  final String? city;
// 시도
  @override
  final bool? isDeadline;

  @override
  String toString() {
    return 'RankingModel(order: $order, gapOrder: $gapOrder, brandName: $brandName, storeName: $storeName, nickname: $nickname, percent: $percent, amount: $amount, city: $city, isDeadline: $isDeadline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingModelImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.gapOrder, gapOrder) ||
                other.gapOrder == gapOrder) &&
            (identical(other.brandName, brandName) ||
                other.brandName == brandName) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.isDeadline, isDeadline) ||
                other.isDeadline == isDeadline));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, order, gapOrder, brandName,
      storeName, nickname, percent, amount, city, isDeadline);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingModelImplCopyWith<_$RankingModelImpl> get copyWith =>
      __$$RankingModelImplCopyWithImpl<_$RankingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingModelImplToJson(
      this,
    );
  }
}

abstract class _RankingModel implements RankingModel {
  const factory _RankingModel(
      {required final String order,
      final int? gapOrder,
      required final String brandName,
      required final String storeName,
      required final String nickname,
      required final String percent,
      required final String amount,
      final String? city,
      final bool? isDeadline}) = _$RankingModelImpl;

  factory _RankingModel.fromJson(Map<String, dynamic> json) =
      _$RankingModelImpl.fromJson;

  @override
  String get order;
  @override // 순위
  int? get gapOrder;
  @override // 순위 변동
  String get brandName;
  @override // 브랜드명
  String get storeName;
  @override // 지점명
  String get nickname;
  @override // 디자이너명
  String get percent;
  @override // 퍼센트
  String get amount;
  @override // 시간/돈/정보의 양
  String? get city;
  @override // 시도
  bool? get isDeadline;
  @override
  @JsonKey(ignore: true)
  _$$RankingModelImplCopyWith<_$RankingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
