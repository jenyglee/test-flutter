// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Comment _$CommentFromJson(Map<String, dynamic> json) {
  return _Comment.fromJson(json);
}

/// @nodoc
mixin _$Comment {
  int get replyId => throw _privateConstructorUsedError;
  int? get writerId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get writeDate => throw _privateConstructorUsedError;
  bool get isUpdated => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  bool get isSelfReply => throw _privateConstructorUsedError;
  int? get childReplyCount => throw _privateConstructorUsedError;
  String? get mentionMemberNickname => throw _privateConstructorUsedError;
  bool? get isAccusationCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentCopyWith<Comment> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentCopyWith<$Res> {
  factory $CommentCopyWith(Comment value, $Res Function(Comment) then) =
      _$CommentCopyWithImpl<$Res, Comment>;
  @useResult
  $Res call(
      {int replyId,
      int? writerId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      bool isSelfReply,
      int? childReplyCount,
      String? mentionMemberNickname,
      bool? isAccusationCompleted});
}

/// @nodoc
class _$CommentCopyWithImpl<$Res, $Val extends Comment>
    implements $CommentCopyWith<$Res> {
  _$CommentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writerId = freezed,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? isSelfReply = null,
    Object? childReplyCount = freezed,
    Object? mentionMemberNickname = freezed,
    Object? isAccusationCompleted = freezed,
  }) {
    return _then(_value.copyWith(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writerId: freezed == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      childReplyCount: freezed == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int?,
      mentionMemberNickname: freezed == mentionMemberNickname
          ? _value.mentionMemberNickname
          : mentionMemberNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      isAccusationCompleted: freezed == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentImplCopyWith<$Res> implements $CommentCopyWith<$Res> {
  factory _$$CommentImplCopyWith(
          _$CommentImpl value, $Res Function(_$CommentImpl) then) =
      __$$CommentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int replyId,
      int? writerId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      bool isSelfReply,
      int? childReplyCount,
      String? mentionMemberNickname,
      bool? isAccusationCompleted});
}

/// @nodoc
class __$$CommentImplCopyWithImpl<$Res>
    extends _$CommentCopyWithImpl<$Res, _$CommentImpl>
    implements _$$CommentImplCopyWith<$Res> {
  __$$CommentImplCopyWithImpl(
      _$CommentImpl _value, $Res Function(_$CommentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writerId = freezed,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? isSelfReply = null,
    Object? childReplyCount = freezed,
    Object? mentionMemberNickname = freezed,
    Object? isAccusationCompleted = freezed,
  }) {
    return _then(_$CommentImpl(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writerId: freezed == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      childReplyCount: freezed == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int?,
      mentionMemberNickname: freezed == mentionMemberNickname
          ? _value.mentionMemberNickname
          : mentionMemberNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      isAccusationCompleted: freezed == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentImpl implements _Comment {
  const _$CommentImpl(
      {required this.replyId,
      this.writerId,
      required this.name,
      required this.writeDate,
      this.isUpdated = false,
      required this.contents,
      required this.isSelfReply,
      this.childReplyCount,
      this.mentionMemberNickname,
      this.isAccusationCompleted});

  factory _$CommentImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentImplFromJson(json);

  @override
  final int replyId;
  @override
  final int? writerId;
  @override
  final String name;
  @override
  final String writeDate;
  @override
  @JsonKey()
  final bool isUpdated;
  @override
  final String contents;
  @override
  final bool isSelfReply;
  @override
  final int? childReplyCount;
  @override
  final String? mentionMemberNickname;
  @override
  final bool? isAccusationCompleted;

  @override
  String toString() {
    return 'Comment(replyId: $replyId, writerId: $writerId, name: $name, writeDate: $writeDate, isUpdated: $isUpdated, contents: $contents, isSelfReply: $isSelfReply, childReplyCount: $childReplyCount, mentionMemberNickname: $mentionMemberNickname, isAccusationCompleted: $isAccusationCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentImpl &&
            (identical(other.replyId, replyId) || other.replyId == replyId) &&
            (identical(other.writerId, writerId) ||
                other.writerId == writerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.isUpdated, isUpdated) ||
                other.isUpdated == isUpdated) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            (identical(other.isSelfReply, isSelfReply) ||
                other.isSelfReply == isSelfReply) &&
            (identical(other.childReplyCount, childReplyCount) ||
                other.childReplyCount == childReplyCount) &&
            (identical(other.mentionMemberNickname, mentionMemberNickname) ||
                other.mentionMemberNickname == mentionMemberNickname) &&
            (identical(other.isAccusationCompleted, isAccusationCompleted) ||
                other.isAccusationCompleted == isAccusationCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      replyId,
      writerId,
      name,
      writeDate,
      isUpdated,
      contents,
      isSelfReply,
      childReplyCount,
      mentionMemberNickname,
      isAccusationCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentImplCopyWith<_$CommentImpl> get copyWith =>
      __$$CommentImplCopyWithImpl<_$CommentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentImplToJson(
      this,
    );
  }
}

abstract class _Comment implements Comment {
  const factory _Comment(
      {required final int replyId,
      final int? writerId,
      required final String name,
      required final String writeDate,
      final bool isUpdated,
      required final String contents,
      required final bool isSelfReply,
      final int? childReplyCount,
      final String? mentionMemberNickname,
      final bool? isAccusationCompleted}) = _$CommentImpl;

  factory _Comment.fromJson(Map<String, dynamic> json) = _$CommentImpl.fromJson;

  @override
  int get replyId;
  @override
  int? get writerId;
  @override
  String get name;
  @override
  String get writeDate;
  @override
  bool get isUpdated;
  @override
  String get contents;
  @override
  bool get isSelfReply;
  @override
  int? get childReplyCount;
  @override
  String? get mentionMemberNickname;
  @override
  bool? get isAccusationCompleted;
  @override
  @JsonKey(ignore: true)
  _$$CommentImplCopyWith<_$CommentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
