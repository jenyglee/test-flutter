import 'package:json_annotation/json_annotation.dart';
part 'contacts_model.g.dart';

@JsonSerializable()
class ContactsModel {
  String title;
  String contents; // 게시글 작성 조직명
  String departmentInquiryType; // 게시글 등록 날짜
  String target; // 게시글 내용

  ContactsModel({
    required this.title,
    required this.contents,
    required this.departmentInquiryType,
    required this.target,
  });

  factory ContactsModel.fromJson(Map<String, dynamic> json) => _$ContactsModelFromJson(json);
}
