// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reply_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReplyResponse _$ReplyResponseFromJson(Map<String, dynamic> json) {
  return _ReplyResponse.fromJson(json);
}

/// @nodoc
mixin _$ReplyResponse {
  int get replyId => throw _privateConstructorUsedError; // 댓글 id
  String get name => throw _privateConstructorUsedError; // 브랜드명 점명 이름
  String get writeDate => throw _privateConstructorUsedError; // 작성일자
  bool get isUpdated => throw _privateConstructorUsedError; // 수정 여부
  String get contents => throw _privateConstructorUsedError; // 댓글 내용
  int? get childReplyCount =>
      throw _privateConstructorUsedError; // 대댓글 수 (Optional)
  bool get isSelfReply => throw _privateConstructorUsedError; // 본인 작성 댓글 여부
  int get writerId => throw _privateConstructorUsedError; // 작성자 id (Optional)
  bool? get isDeleted => throw _privateConstructorUsedError; // 삭제 여부 (Optional)
  bool get isAccusationCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReplyResponseCopyWith<ReplyResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReplyResponseCopyWith<$Res> {
  factory $ReplyResponseCopyWith(
          ReplyResponse value, $Res Function(ReplyResponse) then) =
      _$ReplyResponseCopyWithImpl<$Res, ReplyResponse>;
  @useResult
  $Res call(
      {int replyId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      int? childReplyCount,
      bool isSelfReply,
      int writerId,
      bool? isDeleted,
      bool isAccusationCompleted});
}

/// @nodoc
class _$ReplyResponseCopyWithImpl<$Res, $Val extends ReplyResponse>
    implements $ReplyResponseCopyWith<$Res> {
  _$ReplyResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? childReplyCount = freezed,
    Object? isSelfReply = null,
    Object? writerId = null,
    Object? isDeleted = freezed,
    Object? isAccusationCompleted = null,
  }) {
    return _then(_value.copyWith(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      isUpdated: null == isUpdated
          ? _value.isUpdated
          : isUpdated // ignore: cast_nullable_to_non_nullable
              as bool,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      childReplyCount: freezed == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isAccusationCompleted: null == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReplyResponseImplCopyWith<$Res>
    implements $ReplyResponseCopyWith<$Res> {
  factory _$$ReplyResponseImplCopyWith(
          _$ReplyResponseImpl value, $Res Function(_$ReplyResponseImpl) then) =
      __$$ReplyResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int replyId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      int? childReplyCount,
      bool isSelfReply,
      int writerId,
      bool? isDeleted,
      bool isAccusationCompleted});
}

/// @nodoc
class __$$ReplyResponseImplCopyWithImpl<$Res>
    extends _$ReplyResponseCopyWithImpl<$Res, _$ReplyResponseImpl>
    implements _$$ReplyResponseImplCopyWith<$Res> {
  __$$ReplyResponseImplCopyWithImpl(
      _$ReplyResponseImpl _value, $Res Function(_$ReplyResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? childReplyCount = freezed,
    Object? isSelfReply = null,
    Object? writerId = null,
    Object? isDeleted = freezed,
    Object? isAccusationCompleted = null,
  }) {
    return _then(_$ReplyResponseImpl(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      isUpdated: null == isUpdated
          ? _value.isUpdated
          : isUpdated // ignore: cast_nullable_to_non_nullable
              as bool,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      childReplyCount: freezed == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isAccusationCompleted: null == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReplyResponseImpl implements _ReplyResponse {
  _$ReplyResponseImpl(
      {required this.replyId,
      required this.name,
      required this.writeDate,
      required this.isUpdated,
      required this.contents,
      this.childReplyCount,
      required this.isSelfReply,
      required this.writerId,
      this.isDeleted,
      required this.isAccusationCompleted});

  factory _$ReplyResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReplyResponseImplFromJson(json);

  @override
  final int replyId;
// 댓글 id
  @override
  final String name;
// 브랜드명 점명 이름
  @override
  final String writeDate;
// 작성일자
  @override
  final bool isUpdated;
// 수정 여부
  @override
  final String contents;
// 댓글 내용
  @override
  final int? childReplyCount;
// 대댓글 수 (Optional)
  @override
  final bool isSelfReply;
// 본인 작성 댓글 여부
  @override
  final int writerId;
// 작성자 id (Optional)
  @override
  final bool? isDeleted;
// 삭제 여부 (Optional)
  @override
  final bool isAccusationCompleted;

  @override
  String toString() {
    return 'ReplyResponse(replyId: $replyId, name: $name, writeDate: $writeDate, isUpdated: $isUpdated, contents: $contents, childReplyCount: $childReplyCount, isSelfReply: $isSelfReply, writerId: $writerId, isDeleted: $isDeleted, isAccusationCompleted: $isAccusationCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReplyResponseImpl &&
            (identical(other.replyId, replyId) || other.replyId == replyId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.isUpdated, isUpdated) ||
                other.isUpdated == isUpdated) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            (identical(other.childReplyCount, childReplyCount) ||
                other.childReplyCount == childReplyCount) &&
            (identical(other.isSelfReply, isSelfReply) ||
                other.isSelfReply == isSelfReply) &&
            (identical(other.writerId, writerId) ||
                other.writerId == writerId) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isAccusationCompleted, isAccusationCompleted) ||
                other.isAccusationCompleted == isAccusationCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      replyId,
      name,
      writeDate,
      isUpdated,
      contents,
      childReplyCount,
      isSelfReply,
      writerId,
      isDeleted,
      isAccusationCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReplyResponseImplCopyWith<_$ReplyResponseImpl> get copyWith =>
      __$$ReplyResponseImplCopyWithImpl<_$ReplyResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReplyResponseImplToJson(
      this,
    );
  }
}

abstract class _ReplyResponse implements ReplyResponse {
  factory _ReplyResponse(
      {required final int replyId,
      required final String name,
      required final String writeDate,
      required final bool isUpdated,
      required final String contents,
      final int? childReplyCount,
      required final bool isSelfReply,
      required final int writerId,
      final bool? isDeleted,
      required final bool isAccusationCompleted}) = _$ReplyResponseImpl;

  factory _ReplyResponse.fromJson(Map<String, dynamic> json) =
      _$ReplyResponseImpl.fromJson;

  @override
  int get replyId;
  @override // 댓글 id
  String get name;
  @override // 브랜드명 점명 이름
  String get writeDate;
  @override // 작성일자
  bool get isUpdated;
  @override // 수정 여부
  String get contents;
  @override // 댓글 내용
  int? get childReplyCount;
  @override // 대댓글 수 (Optional)
  bool get isSelfReply;
  @override // 본인 작성 댓글 여부
  int get writerId;
  @override // 작성자 id (Optional)
  bool? get isDeleted;
  @override // 삭제 여부 (Optional)
  bool get isAccusationCompleted;
  @override
  @JsonKey(ignore: true)
  _$$ReplyResponseImplCopyWith<_$ReplyResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
