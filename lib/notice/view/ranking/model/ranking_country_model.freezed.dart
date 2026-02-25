// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_country_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankingCountryModel _$RankingCountryModelFromJson(Map<String, dynamic> json) {
  return _RankingCountryModel.fromJson(json);
}

/// @nodoc
mixin _$RankingCountryModel {
  String get order => throw _privateConstructorUsedError; // 순위
  String get branName => throw _privateConstructorUsedError; // 브랜드명
  String get storeName => throw _privateConstructorUsedError; // 지점명
  String get nickname => throw _privateConstructorUsedError; // 디자이너명
  String get percent => throw _privateConstructorUsedError; // 퍼센트
  String get amount => throw _privateConstructorUsedError; // 시간/돈/정보의 양
  String get city => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankingCountryModelCopyWith<RankingCountryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingCountryModelCopyWith<$Res> {
  factory $RankingCountryModelCopyWith(
          RankingCountryModel value, $Res Function(RankingCountryModel) then) =
      _$RankingCountryModelCopyWithImpl<$Res, RankingCountryModel>;
  @useResult
  $Res call(
      {String order,
      String branName,
      String storeName,
      String nickname,
      String percent,
      String amount,
      String city});
}

/// @nodoc
class _$RankingCountryModelCopyWithImpl<$Res, $Val extends RankingCountryModel>
    implements $RankingCountryModelCopyWith<$Res> {
  _$RankingCountryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? branName = null,
    Object? storeName = null,
    Object? nickname = null,
    Object? percent = null,
    Object? amount = null,
    Object? city = null,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as String,
      branName: null == branName
          ? _value.branName
          : branName // ignore: cast_nullable_to_non_nullable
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
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankingCountryModelImplCopyWith<$Res>
    implements $RankingCountryModelCopyWith<$Res> {
  factory _$$RankingCountryModelImplCopyWith(_$RankingCountryModelImpl value,
          $Res Function(_$RankingCountryModelImpl) then) =
      __$$RankingCountryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String order,
      String branName,
      String storeName,
      String nickname,
      String percent,
      String amount,
      String city});
}

/// @nodoc
class __$$RankingCountryModelImplCopyWithImpl<$Res>
    extends _$RankingCountryModelCopyWithImpl<$Res, _$RankingCountryModelImpl>
    implements _$$RankingCountryModelImplCopyWith<$Res> {
  __$$RankingCountryModelImplCopyWithImpl(_$RankingCountryModelImpl _value,
      $Res Function(_$RankingCountryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? branName = null,
    Object? storeName = null,
    Object? nickname = null,
    Object? percent = null,
    Object? amount = null,
    Object? city = null,
  }) {
    return _then(_$RankingCountryModelImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as String,
      branName: null == branName
          ? _value.branName
          : branName // ignore: cast_nullable_to_non_nullable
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
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingCountryModelImpl implements _RankingCountryModel {
  const _$RankingCountryModelImpl(
      {required this.order,
      required this.branName,
      required this.storeName,
      required this.nickname,
      required this.percent,
      required this.amount,
      required this.city});

  factory _$RankingCountryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingCountryModelImplFromJson(json);

  @override
  final String order;
// 순위
  @override
  final String branName;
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
  final String city;

  @override
  String toString() {
    return 'RankingCountryModel(order: $order, branName: $branName, storeName: $storeName, nickname: $nickname, percent: $percent, amount: $amount, city: $city)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingCountryModelImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.branName, branName) ||
                other.branName == branName) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.city, city) || other.city == city));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, order, branName, storeName, nickname, percent, amount, city);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingCountryModelImplCopyWith<_$RankingCountryModelImpl> get copyWith =>
      __$$RankingCountryModelImplCopyWithImpl<_$RankingCountryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingCountryModelImplToJson(
      this,
    );
  }
}

abstract class _RankingCountryModel implements RankingCountryModel {
  const factory _RankingCountryModel(
      {required final String order,
      required final String branName,
      required final String storeName,
      required final String nickname,
      required final String percent,
      required final String amount,
      required final String city}) = _$RankingCountryModelImpl;

  factory _RankingCountryModel.fromJson(Map<String, dynamic> json) =
      _$RankingCountryModelImpl.fromJson;

  @override
  String get order;
  @override // 순위
  String get branName;
  @override // 브랜드명
  String get storeName;
  @override // 지점명
  String get nickname;
  @override // 디자이너명
  String get percent;
  @override // 퍼센트
  String get amount;
  @override // 시간/돈/정보의 양
  String get city;
  @override
  @JsonKey(ignore: true)
  _$$RankingCountryModelImplCopyWith<_$RankingCountryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
