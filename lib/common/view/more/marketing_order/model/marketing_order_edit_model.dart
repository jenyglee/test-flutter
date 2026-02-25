import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_edit_model.freezed.dart';
part 'marketing_order_edit_model.g.dart';

@freezed
class MarketingOrderEditModel with _$MarketingOrderEditModel {
  factory MarketingOrderEditModel({
    /// 지점명
    required String storeName,

    /// 작성자
    required String writer,

    /// 전화번호
    required String phoneNumber,

    /// 요청 구분 id
    required int categoryId,

    /// 요청 구분 이름
    required String categoryName,

    /// 제목
    required String title,

    /// 내용
    required String contents,
  }) = _MarketingOrderEditModel;

  factory MarketingOrderEditModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderEditModelFromJson(json);
}
