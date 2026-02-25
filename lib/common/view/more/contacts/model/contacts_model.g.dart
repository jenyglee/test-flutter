// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactsModel _$ContactsModelFromJson(Map<String, dynamic> json) =>
    ContactsModel(
      title: json['title'] as String,
      contents: json['contents'] as String,
      departmentInquiryType: json['departmentInquiryType'] as String,
      target: json['target'] as String,
    );

Map<String, dynamic> _$ContactsModelToJson(ContactsModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'contents': instance.contents,
      'departmentInquiryType': instance.departmentInquiryType,
      'target': instance.target,
    };
