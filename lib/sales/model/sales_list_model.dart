import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/common/model/model_with_id.dart';
part 'sales_list_model.g.dart';

@JsonSerializable()
class SalesListModel implements IModelWithId {
  final List<SalesItemModel> contents;
  final int page;
  final bool first;
  final bool last;

  SalesListModel({
    required this.contents,
    required this.page,
    required this.first,
    required this.last,
  });

  factory SalesListModel.fromJson(Map<String, dynamic> json) => _$SalesListModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesListModelToJson(this);

  @override
  // TODO: implement memberId
  int get memberId => throw UnimplementedError();

  // contents의 길이 반환
  int get contentsLength => contents.length;

  @override
  // TODO: implement noticeId
  int? get noticeId => throw UnimplementedError();
}

@JsonSerializable()
class SalesItemModel implements IModelWithId {
  String name; // 이름
  String nickname; // 닉네임
  String role; // 스태프 or 오너
  int workingMonth; // 근무 개월수
  String mbti; // MBTI
  int memberId; // Nullable int로 변경
  int? totalPrice; // 월 매출 금액
  String? joinDate; // 가입일
  String? resignationDate; // 퇴사일
  bool? hasRequestResign; // '연동 상태 확인 필요' 노출 여부
  int? customerTransaction; // 객단가
  int? memberStoreId; // 매장 ID
  String? memberStatus; // 오너 상태

  SalesItemModel({
    required this.name,
    required this.nickname,
    required this.role,
    required this.workingMonth,
    required this.mbti,
    required this.memberId,
    this.totalPrice,
    this.joinDate,
    this.resignationDate,
    this.hasRequestResign,
    this.customerTransaction,
    this.memberStoreId,
    this.memberStatus,
  });

  factory SalesItemModel.fromJson(Map<String, dynamic> json) => _$SalesItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesItemModelToJson(this);

  @override
  // TODO: implement noticeId
  int? get noticeId => throw UnimplementedError();
}

// @JsonSerializable()
// class SalesModel {
//   final List<SalesItemModel> contents;
//
//   SalesModel({
//     required this.contents,
//   });
//
//   factory SalesModel.fromJson(Map<String, dynamic> json) => _$SalesModelFromJson(json);
//
//   Map<String, dynamic> toJson() => _$SalesModelToJson(this);
// }

// @JsonSerializable()
// class SalesItemModel implements IModelWithId {
//   int memberId; // 디자이너 ID
//   String name; // 디자이너명
//   String nickname; // 디자이너 닉네임
//   int Month; // 근무 개월수
//   String mbti; // MBTI
//   int? totalPrice; // 월 매출 금액
//
//   SalesItemModel({
//     required this.memberId,
//     required this.name,
//     required this.nickname,
//     required this.Month,
//     required this.mbti,
//     this.totalPrice,
//   });
//
//   factory SalesItemModel.fromJson(Map<String, dynamic> json) {
//     return SalesItemModel(
//       memberId: json['memberId'] as int,
//       name: json['name'] as String,
//       nickname: json['nickname'] as String,
//       Month: json['Month'] as int,
//       mbti: json['mbti'] as String,
//       totalPrice: json['totalPrice'] != null ? json['totalPrice'] as int : null, // null 값인 경우 처리
//     );
//   }
// }
