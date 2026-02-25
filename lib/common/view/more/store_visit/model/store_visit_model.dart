import 'package:json_annotation/json_annotation.dart';

part 'store_visit_model.g.dart';

@JsonSerializable()
class StoreVisitModel {
  final String preferredSchedule;
  final String inquiryType;
  final String phoneNumber;
  final bool headManagerYn;

  StoreVisitModel({
    required this.preferredSchedule,
    required this.inquiryType,
    required this.phoneNumber,
    required this.headManagerYn,
  });

  Map<String, dynamic> toJson() {
    return {
      'preferredSchedule': preferredSchedule,
      'inquiryType': inquiryType,
      'phoneNumber': phoneNumber,
      'headManagerYn': headManagerYn,
    };
  }
}
