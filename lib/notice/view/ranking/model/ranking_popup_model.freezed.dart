// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_popup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankingPopupModel _$RankingPopupModelFromJson(Map<String, dynamic> json) {
  return _RankingPopupModel.fromJson(json);
}

/// @nodoc
mixin _$RankingPopupModel {
  bool get isPopup => throw _privateConstructorUsedError;
  String? get ranking => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankingPopupModelCopyWith<RankingPopupModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingPopupModelCopyWith<$Res> {
  factory $RankingPopupModelCopyWith(
          RankingPopupModel value, $Res Function(RankingPopupModel) then) =
      _$RankingPopupModelCopyWithImpl<$Res, RankingPopupModel>;
  @useResult
  $Res call({bool isPopup, String? ranking});
}

/// @nodoc
class _$RankingPopupModelCopyWithImpl<$Res, $Val extends RankingPopupModel>
    implements $RankingPopupModelCopyWith<$Res> {
  _$RankingPopupModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPopup = null,
    Object? ranking = freezed,
  }) {
    return _then(_value.copyWith(
      isPopup: null == isPopup
          ? _value.isPopup
          : isPopup // ignore: cast_nullable_to_non_nullable
              as bool,
      ranking: freezed == ranking
          ? _value.ranking
          : ranking // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankingPopupModelImplCopyWith<$Res>
    implements $RankingPopupModelCopyWith<$Res> {
  factory _$$RankingPopupModelImplCopyWith(_$RankingPopupModelImpl value,
          $Res Function(_$RankingPopupModelImpl) then) =
      __$$RankingPopupModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isPopup, String? ranking});
}

/// @nodoc
class __$$RankingPopupModelImplCopyWithImpl<$Res>
    extends _$RankingPopupModelCopyWithImpl<$Res, _$RankingPopupModelImpl>
    implements _$$RankingPopupModelImplCopyWith<$Res> {
  __$$RankingPopupModelImplCopyWithImpl(_$RankingPopupModelImpl _value,
      $Res Function(_$RankingPopupModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPopup = null,
    Object? ranking = freezed,
  }) {
    return _then(_$RankingPopupModelImpl(
      isPopup: null == isPopup
          ? _value.isPopup
          : isPopup // ignore: cast_nullable_to_non_nullable
              as bool,
      ranking: freezed == ranking
          ? _value.ranking
          : ranking // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingPopupModelImpl implements _RankingPopupModel {
  const _$RankingPopupModelImpl({required this.isPopup, this.ranking});

  factory _$RankingPopupModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingPopupModelImplFromJson(json);

  @override
  final bool isPopup;
  @override
  final String? ranking;

  @override
  String toString() {
    return 'RankingPopupModel(isPopup: $isPopup, ranking: $ranking)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingPopupModelImpl &&
            (identical(other.isPopup, isPopup) || other.isPopup == isPopup) &&
            (identical(other.ranking, ranking) || other.ranking == ranking));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, isPopup, ranking);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingPopupModelImplCopyWith<_$RankingPopupModelImpl> get copyWith =>
      __$$RankingPopupModelImplCopyWithImpl<_$RankingPopupModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingPopupModelImplToJson(
      this,
    );
  }
}

abstract class _RankingPopupModel implements RankingPopupModel {
  const factory _RankingPopupModel(
      {required final bool isPopup,
      final String? ranking}) = _$RankingPopupModelImpl;

  factory _RankingPopupModel.fromJson(Map<String, dynamic> json) =
      _$RankingPopupModelImpl.fromJson;

  @override
  bool get isPopup;
  @override
  String? get ranking;
  @override
  @JsonKey(ignore: true)
  _$$RankingPopupModelImplCopyWith<_$RankingPopupModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
