// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_replies_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommentRepliesModel _$CommentRepliesModelFromJson(Map<String, dynamic> json) {
  return _CommentRepliesModel.fromJson(json);
}

/// @nodoc
mixin _$CommentRepliesModel {
  String get code => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  RepliesData get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentRepliesModelCopyWith<CommentRepliesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentRepliesModelCopyWith<$Res> {
  factory $CommentRepliesModelCopyWith(
          CommentRepliesModel value, $Res Function(CommentRepliesModel) then) =
      _$CommentRepliesModelCopyWithImpl<$Res, CommentRepliesModel>;
  @useResult
  $Res call({String code, String message, RepliesData data});

  $RepliesDataCopyWith<$Res> get data;
}

/// @nodoc
class _$CommentRepliesModelCopyWithImpl<$Res, $Val extends CommentRepliesModel>
    implements $CommentRepliesModelCopyWith<$Res> {
  _$CommentRepliesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as RepliesData,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $RepliesDataCopyWith<$Res> get data {
    return $RepliesDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CommentRepliesModelImplCopyWith<$Res>
    implements $CommentRepliesModelCopyWith<$Res> {
  factory _$$CommentRepliesModelImplCopyWith(_$CommentRepliesModelImpl value,
          $Res Function(_$CommentRepliesModelImpl) then) =
      __$$CommentRepliesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String message, RepliesData data});

  @override
  $RepliesDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$CommentRepliesModelImplCopyWithImpl<$Res>
    extends _$CommentRepliesModelCopyWithImpl<$Res, _$CommentRepliesModelImpl>
    implements _$$CommentRepliesModelImplCopyWith<$Res> {
  __$$CommentRepliesModelImplCopyWithImpl(_$CommentRepliesModelImpl _value,
      $Res Function(_$CommentRepliesModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$CommentRepliesModelImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as RepliesData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentRepliesModelImpl implements _CommentRepliesModel {
  _$CommentRepliesModelImpl(
      {required this.code, required this.message, required this.data});

  factory _$CommentRepliesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentRepliesModelImplFromJson(json);

  @override
  final String code;
  @override
  final String message;
  @override
  final RepliesData data;

  @override
  String toString() {
    return 'CommentRepliesModel(code: $code, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentRepliesModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, code, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentRepliesModelImplCopyWith<_$CommentRepliesModelImpl> get copyWith =>
      __$$CommentRepliesModelImplCopyWithImpl<_$CommentRepliesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentRepliesModelImplToJson(
      this,
    );
  }
}

abstract class _CommentRepliesModel implements CommentRepliesModel {
  factory _CommentRepliesModel(
      {required final String code,
      required final String message,
      required final RepliesData data}) = _$CommentRepliesModelImpl;

  factory _CommentRepliesModel.fromJson(Map<String, dynamic> json) =
      _$CommentRepliesModelImpl.fromJson;

  @override
  String get code;
  @override
  String get message;
  @override
  RepliesData get data;
  @override
  @JsonKey(ignore: true)
  _$$CommentRepliesModelImplCopyWith<_$CommentRepliesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RepliesData _$RepliesDataFromJson(Map<String, dynamic> json) {
  return _RepliesData.fromJson(json);
}

/// @nodoc
mixin _$RepliesData {
  int get page => throw _privateConstructorUsedError;
  bool get first => throw _privateConstructorUsedError;
  bool get last => throw _privateConstructorUsedError;
  int get replyCount => throw _privateConstructorUsedError;
  List<CommentReplies> get contents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RepliesDataCopyWith<RepliesData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RepliesDataCopyWith<$Res> {
  factory $RepliesDataCopyWith(
          RepliesData value, $Res Function(RepliesData) then) =
      _$RepliesDataCopyWithImpl<$Res, RepliesData>;
  @useResult
  $Res call(
      {int page,
      bool first,
      bool last,
      int replyCount,
      List<CommentReplies> contents});
}

/// @nodoc
class _$RepliesDataCopyWithImpl<$Res, $Val extends RepliesData>
    implements $RepliesDataCopyWith<$Res> {
  _$RepliesDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? first = null,
    Object? last = null,
    Object? replyCount = null,
    Object? contents = null,
  }) {
    return _then(_value.copyWith(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
      replyCount: null == replyCount
          ? _value.replyCount
          : replyCount // ignore: cast_nullable_to_non_nullable
              as int,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as List<CommentReplies>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RepliesDataImplCopyWith<$Res>
    implements $RepliesDataCopyWith<$Res> {
  factory _$$RepliesDataImplCopyWith(
          _$RepliesDataImpl value, $Res Function(_$RepliesDataImpl) then) =
      __$$RepliesDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int page,
      bool first,
      bool last,
      int replyCount,
      List<CommentReplies> contents});
}

/// @nodoc
class __$$RepliesDataImplCopyWithImpl<$Res>
    extends _$RepliesDataCopyWithImpl<$Res, _$RepliesDataImpl>
    implements _$$RepliesDataImplCopyWith<$Res> {
  __$$RepliesDataImplCopyWithImpl(
      _$RepliesDataImpl _value, $Res Function(_$RepliesDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? first = null,
    Object? last = null,
    Object? replyCount = null,
    Object? contents = null,
  }) {
    return _then(_$RepliesDataImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as bool,
      last: null == last
          ? _value.last
          : last // ignore: cast_nullable_to_non_nullable
              as bool,
      replyCount: null == replyCount
          ? _value.replyCount
          : replyCount // ignore: cast_nullable_to_non_nullable
              as int,
      contents: null == contents
          ? _value._contents
          : contents // ignore: cast_nullable_to_non_nullable
              as List<CommentReplies>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RepliesDataImpl implements _RepliesData {
  _$RepliesDataImpl(
      {required this.page,
      required this.first,
      required this.last,
      required this.replyCount,
      required final List<CommentReplies> contents})
      : _contents = contents;

  factory _$RepliesDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RepliesDataImplFromJson(json);

  @override
  final int page;
  @override
  final bool first;
  @override
  final bool last;
  @override
  final int replyCount;
  final List<CommentReplies> _contents;
  @override
  List<CommentReplies> get contents {
    if (_contents is EqualUnmodifiableListView) return _contents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contents);
  }

  @override
  String toString() {
    return 'RepliesData(page: $page, first: $first, last: $last, replyCount: $replyCount, contents: $contents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RepliesDataImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.last, last) || other.last == last) &&
            (identical(other.replyCount, replyCount) ||
                other.replyCount == replyCount) &&
            const DeepCollectionEquality().equals(other._contents, _contents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, page, first, last, replyCount,
      const DeepCollectionEquality().hash(_contents));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RepliesDataImplCopyWith<_$RepliesDataImpl> get copyWith =>
      __$$RepliesDataImplCopyWithImpl<_$RepliesDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RepliesDataImplToJson(
      this,
    );
  }
}

abstract class _RepliesData implements RepliesData {
  factory _RepliesData(
      {required final int page,
      required final bool first,
      required final bool last,
      required final int replyCount,
      required final List<CommentReplies> contents}) = _$RepliesDataImpl;

  factory _RepliesData.fromJson(Map<String, dynamic> json) =
      _$RepliesDataImpl.fromJson;

  @override
  int get page;
  @override
  bool get first;
  @override
  bool get last;
  @override
  int get replyCount;
  @override
  List<CommentReplies> get contents;
  @override
  @JsonKey(ignore: true)
  _$$RepliesDataImplCopyWith<_$RepliesDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommentReplies _$CommentRepliesFromJson(Map<String, dynamic> json) {
  return _CommentReplies.fromJson(json);
}

/// @nodoc
mixin _$CommentReplies {
  int get replyId => throw _privateConstructorUsedError;
  int get writerId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get writeDate => throw _privateConstructorUsedError;
  bool get isUpdated => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  int get childReplyCount => throw _privateConstructorUsedError;
  bool get isSelfReply => throw _privateConstructorUsedError;
  List<ChildReplyInfoResponse> get childReplyInfoResponses =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentRepliesCopyWith<CommentReplies> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentRepliesCopyWith<$Res> {
  factory $CommentRepliesCopyWith(
          CommentReplies value, $Res Function(CommentReplies) then) =
      _$CommentRepliesCopyWithImpl<$Res, CommentReplies>;
  @useResult
  $Res call(
      {int replyId,
      int writerId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      int childReplyCount,
      bool isSelfReply,
      List<ChildReplyInfoResponse> childReplyInfoResponses});
}

/// @nodoc
class _$CommentRepliesCopyWithImpl<$Res, $Val extends CommentReplies>
    implements $CommentRepliesCopyWith<$Res> {
  _$CommentRepliesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writerId = null,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? childReplyCount = null,
    Object? isSelfReply = null,
    Object? childReplyInfoResponses = null,
  }) {
    return _then(_value.copyWith(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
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
      childReplyCount: null == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int,
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      childReplyInfoResponses: null == childReplyInfoResponses
          ? _value.childReplyInfoResponses
          : childReplyInfoResponses // ignore: cast_nullable_to_non_nullable
              as List<ChildReplyInfoResponse>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentRepliesImplCopyWith<$Res>
    implements $CommentRepliesCopyWith<$Res> {
  factory _$$CommentRepliesImplCopyWith(_$CommentRepliesImpl value,
          $Res Function(_$CommentRepliesImpl) then) =
      __$$CommentRepliesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int replyId,
      int writerId,
      String name,
      String writeDate,
      bool isUpdated,
      String contents,
      int childReplyCount,
      bool isSelfReply,
      List<ChildReplyInfoResponse> childReplyInfoResponses});
}

/// @nodoc
class __$$CommentRepliesImplCopyWithImpl<$Res>
    extends _$CommentRepliesCopyWithImpl<$Res, _$CommentRepliesImpl>
    implements _$$CommentRepliesImplCopyWith<$Res> {
  __$$CommentRepliesImplCopyWithImpl(
      _$CommentRepliesImpl _value, $Res Function(_$CommentRepliesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writerId = null,
    Object? name = null,
    Object? writeDate = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? childReplyCount = null,
    Object? isSelfReply = null,
    Object? childReplyInfoResponses = null,
  }) {
    return _then(_$CommentRepliesImpl(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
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
      childReplyCount: null == childReplyCount
          ? _value.childReplyCount
          : childReplyCount // ignore: cast_nullable_to_non_nullable
              as int,
      isSelfReply: null == isSelfReply
          ? _value.isSelfReply
          : isSelfReply // ignore: cast_nullable_to_non_nullable
              as bool,
      childReplyInfoResponses: null == childReplyInfoResponses
          ? _value._childReplyInfoResponses
          : childReplyInfoResponses // ignore: cast_nullable_to_non_nullable
              as List<ChildReplyInfoResponse>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentRepliesImpl implements _CommentReplies {
  _$CommentRepliesImpl(
      {required this.replyId,
      required this.writerId,
      required this.name,
      required this.writeDate,
      required this.isUpdated,
      required this.contents,
      required this.childReplyCount,
      required this.isSelfReply,
      required final List<ChildReplyInfoResponse> childReplyInfoResponses})
      : _childReplyInfoResponses = childReplyInfoResponses;

  factory _$CommentRepliesImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentRepliesImplFromJson(json);

  @override
  final int replyId;
  @override
  final int writerId;
  @override
  final String name;
  @override
  final String writeDate;
  @override
  final bool isUpdated;
  @override
  final String contents;
  @override
  final int childReplyCount;
  @override
  final bool isSelfReply;
  final List<ChildReplyInfoResponse> _childReplyInfoResponses;
  @override
  List<ChildReplyInfoResponse> get childReplyInfoResponses {
    if (_childReplyInfoResponses is EqualUnmodifiableListView)
      return _childReplyInfoResponses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_childReplyInfoResponses);
  }

  @override
  String toString() {
    return 'CommentReplies(replyId: $replyId, writerId: $writerId, name: $name, writeDate: $writeDate, isUpdated: $isUpdated, contents: $contents, childReplyCount: $childReplyCount, isSelfReply: $isSelfReply, childReplyInfoResponses: $childReplyInfoResponses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentRepliesImpl &&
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
            (identical(other.childReplyCount, childReplyCount) ||
                other.childReplyCount == childReplyCount) &&
            (identical(other.isSelfReply, isSelfReply) ||
                other.isSelfReply == isSelfReply) &&
            const DeepCollectionEquality().equals(
                other._childReplyInfoResponses, _childReplyInfoResponses));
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
      childReplyCount,
      isSelfReply,
      const DeepCollectionEquality().hash(_childReplyInfoResponses));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentRepliesImplCopyWith<_$CommentRepliesImpl> get copyWith =>
      __$$CommentRepliesImplCopyWithImpl<_$CommentRepliesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentRepliesImplToJson(
      this,
    );
  }
}

abstract class _CommentReplies implements CommentReplies {
  factory _CommentReplies(
      {required final int replyId,
      required final int writerId,
      required final String name,
      required final String writeDate,
      required final bool isUpdated,
      required final String contents,
      required final int childReplyCount,
      required final bool isSelfReply,
      required final List<ChildReplyInfoResponse>
          childReplyInfoResponses}) = _$CommentRepliesImpl;

  factory _CommentReplies.fromJson(Map<String, dynamic> json) =
      _$CommentRepliesImpl.fromJson;

  @override
  int get replyId;
  @override
  int get writerId;
  @override
  String get name;
  @override
  String get writeDate;
  @override
  bool get isUpdated;
  @override
  String get contents;
  @override
  int get childReplyCount;
  @override
  bool get isSelfReply;
  @override
  List<ChildReplyInfoResponse> get childReplyInfoResponses;
  @override
  @JsonKey(ignore: true)
  _$$CommentRepliesImplCopyWith<_$CommentRepliesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChildReplyInfoResponse _$ChildReplyInfoResponseFromJson(
    Map<String, dynamic> json) {
  return _ChildReplyInfoResponse.fromJson(json);
}

/// @nodoc
mixin _$ChildReplyInfoResponse {
  int get replyId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get writeDate => throw _privateConstructorUsedError;
  int get writerId => throw _privateConstructorUsedError;
  bool get isUpdated => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  bool get isSelfReply => throw _privateConstructorUsedError;
  String get mentionMemberNickname => throw _privateConstructorUsedError;
  bool get isAccusationCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChildReplyInfoResponseCopyWith<ChildReplyInfoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChildReplyInfoResponseCopyWith<$Res> {
  factory $ChildReplyInfoResponseCopyWith(ChildReplyInfoResponse value,
          $Res Function(ChildReplyInfoResponse) then) =
      _$ChildReplyInfoResponseCopyWithImpl<$Res, ChildReplyInfoResponse>;
  @useResult
  $Res call(
      {int replyId,
      String name,
      String writeDate,
      int writerId,
      bool isUpdated,
      String contents,
      bool isSelfReply,
      String mentionMemberNickname,
      bool isAccusationCompleted});
}

/// @nodoc
class _$ChildReplyInfoResponseCopyWithImpl<$Res,
        $Val extends ChildReplyInfoResponse>
    implements $ChildReplyInfoResponseCopyWith<$Res> {
  _$ChildReplyInfoResponseCopyWithImpl(this._value, this._then);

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
    Object? writerId = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? isSelfReply = null,
    Object? mentionMemberNickname = null,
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
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int,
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
      mentionMemberNickname: null == mentionMemberNickname
          ? _value.mentionMemberNickname
          : mentionMemberNickname // ignore: cast_nullable_to_non_nullable
              as String,
      isAccusationCompleted: null == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChildReplyInfoResponseImplCopyWith<$Res>
    implements $ChildReplyInfoResponseCopyWith<$Res> {
  factory _$$ChildReplyInfoResponseImplCopyWith(
          _$ChildReplyInfoResponseImpl value,
          $Res Function(_$ChildReplyInfoResponseImpl) then) =
      __$$ChildReplyInfoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int replyId,
      String name,
      String writeDate,
      int writerId,
      bool isUpdated,
      String contents,
      bool isSelfReply,
      String mentionMemberNickname,
      bool isAccusationCompleted});
}

/// @nodoc
class __$$ChildReplyInfoResponseImplCopyWithImpl<$Res>
    extends _$ChildReplyInfoResponseCopyWithImpl<$Res,
        _$ChildReplyInfoResponseImpl>
    implements _$$ChildReplyInfoResponseImplCopyWith<$Res> {
  __$$ChildReplyInfoResponseImplCopyWithImpl(
      _$ChildReplyInfoResponseImpl _value,
      $Res Function(_$ChildReplyInfoResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? name = null,
    Object? writeDate = null,
    Object? writerId = null,
    Object? isUpdated = null,
    Object? contents = null,
    Object? isSelfReply = null,
    Object? mentionMemberNickname = null,
    Object? isAccusationCompleted = null,
  }) {
    return _then(_$ChildReplyInfoResponseImpl(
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
      writerId: null == writerId
          ? _value.writerId
          : writerId // ignore: cast_nullable_to_non_nullable
              as int,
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
      mentionMemberNickname: null == mentionMemberNickname
          ? _value.mentionMemberNickname
          : mentionMemberNickname // ignore: cast_nullable_to_non_nullable
              as String,
      isAccusationCompleted: null == isAccusationCompleted
          ? _value.isAccusationCompleted
          : isAccusationCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChildReplyInfoResponseImpl implements _ChildReplyInfoResponse {
  _$ChildReplyInfoResponseImpl(
      {required this.replyId,
      required this.name,
      required this.writeDate,
      required this.writerId,
      required this.isUpdated,
      required this.contents,
      required this.isSelfReply,
      required this.mentionMemberNickname,
      required this.isAccusationCompleted});

  factory _$ChildReplyInfoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChildReplyInfoResponseImplFromJson(json);

  @override
  final int replyId;
  @override
  final String name;
  @override
  final String writeDate;
  @override
  final int writerId;
  @override
  final bool isUpdated;
  @override
  final String contents;
  @override
  final bool isSelfReply;
  @override
  final String mentionMemberNickname;
  @override
  final bool isAccusationCompleted;

  @override
  String toString() {
    return 'ChildReplyInfoResponse(replyId: $replyId, name: $name, writeDate: $writeDate, writerId: $writerId, isUpdated: $isUpdated, contents: $contents, isSelfReply: $isSelfReply, mentionMemberNickname: $mentionMemberNickname, isAccusationCompleted: $isAccusationCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChildReplyInfoResponseImpl &&
            (identical(other.replyId, replyId) || other.replyId == replyId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.writerId, writerId) ||
                other.writerId == writerId) &&
            (identical(other.isUpdated, isUpdated) ||
                other.isUpdated == isUpdated) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            (identical(other.isSelfReply, isSelfReply) ||
                other.isSelfReply == isSelfReply) &&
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
      name,
      writeDate,
      writerId,
      isUpdated,
      contents,
      isSelfReply,
      mentionMemberNickname,
      isAccusationCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChildReplyInfoResponseImplCopyWith<_$ChildReplyInfoResponseImpl>
      get copyWith => __$$ChildReplyInfoResponseImplCopyWithImpl<
          _$ChildReplyInfoResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChildReplyInfoResponseImplToJson(
      this,
    );
  }
}

abstract class _ChildReplyInfoResponse implements ChildReplyInfoResponse {
  factory _ChildReplyInfoResponse(
          {required final int replyId,
          required final String name,
          required final String writeDate,
          required final int writerId,
          required final bool isUpdated,
          required final String contents,
          required final bool isSelfReply,
          required final String mentionMemberNickname,
          required final bool isAccusationCompleted}) =
      _$ChildReplyInfoResponseImpl;

  factory _ChildReplyInfoResponse.fromJson(Map<String, dynamic> json) =
      _$ChildReplyInfoResponseImpl.fromJson;

  @override
  int get replyId;
  @override
  String get name;
  @override
  String get writeDate;
  @override
  int get writerId;
  @override
  bool get isUpdated;
  @override
  String get contents;
  @override
  bool get isSelfReply;
  @override
  String get mentionMemberNickname;
  @override
  bool get isAccusationCompleted;
  @override
  @JsonKey(ignore: true)
  _$$ChildReplyInfoResponseImplCopyWith<_$ChildReplyInfoResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
