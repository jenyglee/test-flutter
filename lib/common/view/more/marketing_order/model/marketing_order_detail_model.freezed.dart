// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marketing_order_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MarketingOrderDetailModel _$MarketingOrderDetailModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderDetailModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderDetailModel {
  String get title => throw _privateConstructorUsedError;
  String get writeDate => throw _privateConstructorUsedError;
  String get storeName => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  List<MarketingOrderReplyModel> get replies =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderDetailModelCopyWith<MarketingOrderDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderDetailModelCopyWith<$Res> {
  factory $MarketingOrderDetailModelCopyWith(MarketingOrderDetailModel value,
          $Res Function(MarketingOrderDetailModel) then) =
      _$MarketingOrderDetailModelCopyWithImpl<$Res, MarketingOrderDetailModel>;
  @useResult
  $Res call(
      {String title,
      String writeDate,
      String storeName,
      String contents,
      List<MarketingOrderReplyModel> replies});
}

/// @nodoc
class _$MarketingOrderDetailModelCopyWithImpl<$Res,
        $Val extends MarketingOrderDetailModel>
    implements $MarketingOrderDetailModelCopyWith<$Res> {
  _$MarketingOrderDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? writeDate = null,
    Object? storeName = null,
    Object? contents = null,
    Object? replies = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      replies: null == replies
          ? _value.replies
          : replies // ignore: cast_nullable_to_non_nullable
              as List<MarketingOrderReplyModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderDetailModelImplCopyWith<$Res>
    implements $MarketingOrderDetailModelCopyWith<$Res> {
  factory _$$MarketingOrderDetailModelImplCopyWith(
          _$MarketingOrderDetailModelImpl value,
          $Res Function(_$MarketingOrderDetailModelImpl) then) =
      __$$MarketingOrderDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String writeDate,
      String storeName,
      String contents,
      List<MarketingOrderReplyModel> replies});
}

/// @nodoc
class __$$MarketingOrderDetailModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderDetailModelCopyWithImpl<$Res,
        _$MarketingOrderDetailModelImpl>
    implements _$$MarketingOrderDetailModelImplCopyWith<$Res> {
  __$$MarketingOrderDetailModelImplCopyWithImpl(
      _$MarketingOrderDetailModelImpl _value,
      $Res Function(_$MarketingOrderDetailModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? writeDate = null,
    Object? storeName = null,
    Object? contents = null,
    Object? replies = null,
  }) {
    return _then(_$MarketingOrderDetailModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      replies: null == replies
          ? _value._replies
          : replies // ignore: cast_nullable_to_non_nullable
              as List<MarketingOrderReplyModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderDetailModelImpl implements _MarketingOrderDetailModel {
  _$MarketingOrderDetailModelImpl(
      {required this.title,
      required this.writeDate,
      required this.storeName,
      required this.contents,
      required final List<MarketingOrderReplyModel> replies})
      : _replies = replies;

  factory _$MarketingOrderDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderDetailModelImplFromJson(json);

  @override
  final String title;
  @override
  final String writeDate;
  @override
  final String storeName;
  @override
  final String contents;
  final List<MarketingOrderReplyModel> _replies;
  @override
  List<MarketingOrderReplyModel> get replies {
    if (_replies is EqualUnmodifiableListView) return _replies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_replies);
  }

  @override
  String toString() {
    return 'MarketingOrderDetailModel(title: $title, writeDate: $writeDate, storeName: $storeName, contents: $contents, replies: $replies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderDetailModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            const DeepCollectionEquality().equals(other._replies, _replies));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, writeDate, storeName,
      contents, const DeepCollectionEquality().hash(_replies));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderDetailModelImplCopyWith<_$MarketingOrderDetailModelImpl>
      get copyWith => __$$MarketingOrderDetailModelImplCopyWithImpl<
          _$MarketingOrderDetailModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderDetailModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderDetailModel implements MarketingOrderDetailModel {
  factory _MarketingOrderDetailModel(
          {required final String title,
          required final String writeDate,
          required final String storeName,
          required final String contents,
          required final List<MarketingOrderReplyModel> replies}) =
      _$MarketingOrderDetailModelImpl;

  factory _MarketingOrderDetailModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderDetailModelImpl.fromJson;

  @override
  String get title;
  @override
  String get writeDate;
  @override
  String get storeName;
  @override
  String get contents;
  @override
  List<MarketingOrderReplyModel> get replies;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderDetailModelImplCopyWith<_$MarketingOrderDetailModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MarketingOrderReplyModel _$MarketingOrderReplyModelFromJson(
    Map<String, dynamic> json) {
  return _MarketingOrderReplyModel.fromJson(json);
}

/// @nodoc
mixin _$MarketingOrderReplyModel {
  int get replyId => throw _privateConstructorUsedError;
  String get writer => throw _privateConstructorUsedError;
  String get writeDate => throw _privateConstructorUsedError;
  String get contents => throw _privateConstructorUsedError;
  bool get isAnswered => throw _privateConstructorUsedError;
  String get fileType => throw _privateConstructorUsedError;
  List<FileData> get files => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MarketingOrderReplyModelCopyWith<MarketingOrderReplyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarketingOrderReplyModelCopyWith<$Res> {
  factory $MarketingOrderReplyModelCopyWith(MarketingOrderReplyModel value,
          $Res Function(MarketingOrderReplyModel) then) =
      _$MarketingOrderReplyModelCopyWithImpl<$Res, MarketingOrderReplyModel>;
  @useResult
  $Res call(
      {int replyId,
      String writer,
      String writeDate,
      String contents,
      bool isAnswered,
      String fileType,
      List<FileData> files});
}

/// @nodoc
class _$MarketingOrderReplyModelCopyWithImpl<$Res,
        $Val extends MarketingOrderReplyModel>
    implements $MarketingOrderReplyModelCopyWith<$Res> {
  _$MarketingOrderReplyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writer = null,
    Object? writeDate = null,
    Object? contents = null,
    Object? isAnswered = null,
    Object? fileType = null,
    Object? files = null,
  }) {
    return _then(_value.copyWith(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      isAnswered: null == isAnswered
          ? _value.isAnswered
          : isAnswered // ignore: cast_nullable_to_non_nullable
              as bool,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      files: null == files
          ? _value.files
          : files // ignore: cast_nullable_to_non_nullable
              as List<FileData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MarketingOrderReplyModelImplCopyWith<$Res>
    implements $MarketingOrderReplyModelCopyWith<$Res> {
  factory _$$MarketingOrderReplyModelImplCopyWith(
          _$MarketingOrderReplyModelImpl value,
          $Res Function(_$MarketingOrderReplyModelImpl) then) =
      __$$MarketingOrderReplyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int replyId,
      String writer,
      String writeDate,
      String contents,
      bool isAnswered,
      String fileType,
      List<FileData> files});
}

/// @nodoc
class __$$MarketingOrderReplyModelImplCopyWithImpl<$Res>
    extends _$MarketingOrderReplyModelCopyWithImpl<$Res,
        _$MarketingOrderReplyModelImpl>
    implements _$$MarketingOrderReplyModelImplCopyWith<$Res> {
  __$$MarketingOrderReplyModelImplCopyWithImpl(
      _$MarketingOrderReplyModelImpl _value,
      $Res Function(_$MarketingOrderReplyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replyId = null,
    Object? writer = null,
    Object? writeDate = null,
    Object? contents = null,
    Object? isAnswered = null,
    Object? fileType = null,
    Object? files = null,
  }) {
    return _then(_$MarketingOrderReplyModelImpl(
      replyId: null == replyId
          ? _value.replyId
          : replyId // ignore: cast_nullable_to_non_nullable
              as int,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as String,
      writeDate: null == writeDate
          ? _value.writeDate
          : writeDate // ignore: cast_nullable_to_non_nullable
              as String,
      contents: null == contents
          ? _value.contents
          : contents // ignore: cast_nullable_to_non_nullable
              as String,
      isAnswered: null == isAnswered
          ? _value.isAnswered
          : isAnswered // ignore: cast_nullable_to_non_nullable
              as bool,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      files: null == files
          ? _value._files
          : files // ignore: cast_nullable_to_non_nullable
              as List<FileData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MarketingOrderReplyModelImpl implements _MarketingOrderReplyModel {
  _$MarketingOrderReplyModelImpl(
      {required this.replyId,
      required this.writer,
      required this.writeDate,
      required this.contents,
      required this.isAnswered,
      required this.fileType,
      required final List<FileData> files})
      : _files = files;

  factory _$MarketingOrderReplyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MarketingOrderReplyModelImplFromJson(json);

  @override
  final int replyId;
  @override
  final String writer;
  @override
  final String writeDate;
  @override
  final String contents;
  @override
  final bool isAnswered;
  @override
  final String fileType;
  final List<FileData> _files;
  @override
  List<FileData> get files {
    if (_files is EqualUnmodifiableListView) return _files;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_files);
  }

  @override
  String toString() {
    return 'MarketingOrderReplyModel(replyId: $replyId, writer: $writer, writeDate: $writeDate, contents: $contents, isAnswered: $isAnswered, fileType: $fileType, files: $files)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarketingOrderReplyModelImpl &&
            (identical(other.replyId, replyId) || other.replyId == replyId) &&
            (identical(other.writer, writer) || other.writer == writer) &&
            (identical(other.writeDate, writeDate) ||
                other.writeDate == writeDate) &&
            (identical(other.contents, contents) ||
                other.contents == contents) &&
            (identical(other.isAnswered, isAnswered) ||
                other.isAnswered == isAnswered) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            const DeepCollectionEquality().equals(other._files, _files));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      replyId,
      writer,
      writeDate,
      contents,
      isAnswered,
      fileType,
      const DeepCollectionEquality().hash(_files));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MarketingOrderReplyModelImplCopyWith<_$MarketingOrderReplyModelImpl>
      get copyWith => __$$MarketingOrderReplyModelImplCopyWithImpl<
          _$MarketingOrderReplyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarketingOrderReplyModelImplToJson(
      this,
    );
  }
}

abstract class _MarketingOrderReplyModel implements MarketingOrderReplyModel {
  factory _MarketingOrderReplyModel(
      {required final int replyId,
      required final String writer,
      required final String writeDate,
      required final String contents,
      required final bool isAnswered,
      required final String fileType,
      required final List<FileData> files}) = _$MarketingOrderReplyModelImpl;

  factory _MarketingOrderReplyModel.fromJson(Map<String, dynamic> json) =
      _$MarketingOrderReplyModelImpl.fromJson;

  @override
  int get replyId;
  @override
  String get writer;
  @override
  String get writeDate;
  @override
  String get contents;
  @override
  bool get isAnswered;
  @override
  String get fileType;
  @override
  List<FileData> get files;
  @override
  @JsonKey(ignore: true)
  _$$MarketingOrderReplyModelImplCopyWith<_$MarketingOrderReplyModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FileData _$FileDataFromJson(Map<String, dynamic> json) {
  return _FileData.fromJson(json);
}

/// @nodoc
mixin _$FileData {
  int get fileId => throw _privateConstructorUsedError;
  String get originalFileName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FileDataCopyWith<FileData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileDataCopyWith<$Res> {
  factory $FileDataCopyWith(FileData value, $Res Function(FileData) then) =
      _$FileDataCopyWithImpl<$Res, FileData>;
  @useResult
  $Res call({int fileId, String originalFileName});
}

/// @nodoc
class _$FileDataCopyWithImpl<$Res, $Val extends FileData>
    implements $FileDataCopyWith<$Res> {
  _$FileDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileId = null,
    Object? originalFileName = null,
  }) {
    return _then(_value.copyWith(
      fileId: null == fileId
          ? _value.fileId
          : fileId // ignore: cast_nullable_to_non_nullable
              as int,
      originalFileName: null == originalFileName
          ? _value.originalFileName
          : originalFileName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FileDataImplCopyWith<$Res>
    implements $FileDataCopyWith<$Res> {
  factory _$$FileDataImplCopyWith(
          _$FileDataImpl value, $Res Function(_$FileDataImpl) then) =
      __$$FileDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int fileId, String originalFileName});
}

/// @nodoc
class __$$FileDataImplCopyWithImpl<$Res>
    extends _$FileDataCopyWithImpl<$Res, _$FileDataImpl>
    implements _$$FileDataImplCopyWith<$Res> {
  __$$FileDataImplCopyWithImpl(
      _$FileDataImpl _value, $Res Function(_$FileDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileId = null,
    Object? originalFileName = null,
  }) {
    return _then(_$FileDataImpl(
      fileId: null == fileId
          ? _value.fileId
          : fileId // ignore: cast_nullable_to_non_nullable
              as int,
      originalFileName: null == originalFileName
          ? _value.originalFileName
          : originalFileName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FileDataImpl implements _FileData {
  _$FileDataImpl({required this.fileId, required this.originalFileName});

  factory _$FileDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileDataImplFromJson(json);

  @override
  final int fileId;
  @override
  final String originalFileName;

  @override
  String toString() {
    return 'FileData(fileId: $fileId, originalFileName: $originalFileName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileDataImpl &&
            (identical(other.fileId, fileId) || other.fileId == fileId) &&
            (identical(other.originalFileName, originalFileName) ||
                other.originalFileName == originalFileName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fileId, originalFileName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FileDataImplCopyWith<_$FileDataImpl> get copyWith =>
      __$$FileDataImplCopyWithImpl<_$FileDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FileDataImplToJson(
      this,
    );
  }
}

abstract class _FileData implements FileData {
  factory _FileData(
      {required final int fileId,
      required final String originalFileName}) = _$FileDataImpl;

  factory _FileData.fromJson(Map<String, dynamic> json) =
      _$FileDataImpl.fromJson;

  @override
  int get fileId;
  @override
  String get originalFileName;
  @override
  @JsonKey(ignore: true)
  _$$FileDataImplCopyWith<_$FileDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
