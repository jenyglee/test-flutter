// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_submit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommentSubmitModel _$CommentSubmitModelFromJson(Map<String, dynamic> json) {
  return _CommentSubmitModel.fromJson(json);
}

/// @nodoc
mixin _$CommentSubmitModel {
  int get replyId => throw _privateConstructorUsedError; // 댓글 id
  String get storeName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentSubmitModelCopyWith<CommentSubmitModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentSubmitModelCopyWith<$Res> {
  factory $CommentSubmitModelCopyWith(
          CommentSubmitModel value, $Res Function(CommentSubmitModel) then) =
      _$CommentSubmitModelCopyWithImpl<$Res, CommentSubmitModel>;
  @useResult
  $Res call({int replyId, String storeName});
}

/// @nodoc
class _$CommentSubmitModelCopyWithImpl<$Res, $Val extends CommentSubmitModel>
    implements $CommentSubmitModelCopyWith<$Res> {
  _$CommentSubmitModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? storeName = null,
  }) {
    return _then(_value.copyWith(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentSubmitModelImplCopyWith<$Res>
    implements $CommentSubmitModelCopyWith<$Res> {
  factory _$$CommentSubmitModelImplCopyWith(_$CommentSubmitModelImpl value,
          $Res Function(_$CommentSubmitModelImpl) then) =
      __$$CommentSubmitModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int replyId, String storeName});
}

/// @nodoc
class __$$CommentSubmitModelImplCopyWithImpl<$Res>
    extends _$CommentSubmitModelCopyWithImpl<$Res, _$CommentSubmitModelImpl>
    implements _$$CommentSubmitModelImplCopyWith<$Res> {
  __$$CommentSubmitModelImplCopyWithImpl(_$CommentSubmitModelImpl _value,
      $Res Function(_$CommentSubmitModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? storeName = null,
  }) {
    return _then(_$CommentSubmitModelImpl(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentSubmitModelImpl implements _CommentSubmitModel {
  _$CommentSubmitModelImpl({required this.replyId, required this.storeName});

  factory _$CommentSubmitModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentSubmitModelImplFromJson(json);

  @override
  final int replyId;
// 댓글 id
  @override
  final String storeName;

  @override
  String toString() {
    return 'CommentSubmitModel(replyId: $replyId, storeName: $storeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentSubmitModelImpl &&
            (identical(other.replyId, replyId) || other.replyId == replyId) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, replyId, storeName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentSubmitModelImplCopyWith<_$CommentSubmitModelImpl> get copyWith =>
      __$$CommentSubmitModelImplCopyWithImpl<_$CommentSubmitModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentSubmitModelImplToJson(
      this,
    );
  }
}

abstract class _CommentSubmitModel implements CommentSubmitModel {
  factory _CommentSubmitModel(
      {required final int replyId,
      required final String storeName}) = _$CommentSubmitModelImpl;

  factory _CommentSubmitModel.fromJson(Map<String, dynamic> json) =
      _$CommentSubmitModelImpl.fromJson;

  @override
  int get replyId;
  @override // 댓글 id
  String get storeName;
  @override
  @JsonKey(ignore: true)
  _$$CommentSubmitModelImplCopyWith<_$CommentSubmitModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
