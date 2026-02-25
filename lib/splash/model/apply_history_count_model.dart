import 'package:json_annotation/json_annotation.dart';
part 'apply_history_count_model.g.dart';

@JsonSerializable()
class ApplyHistoryCountModel {
  final int waitingCount;

  ApplyHistoryCountModel({
    required this.waitingCount,
  });

  factory ApplyHistoryCountModel.fromJson(Map<String, dynamic> json) =>
      _$ApplyHistoryCountModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyHistoryCountModelToJson(this);
}
