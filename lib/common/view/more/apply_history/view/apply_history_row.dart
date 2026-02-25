import 'package:flutter/material.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_history/view/apply_status_button.dart';

// 상태와 색상을 매핑하는 Map
// grey600 이나 이런걸 넣을 수 있도록 반영해야한다

// ApplyHistoryRow 위젯
class ApplyHistoryRow extends StatelessWidget {
  final String date; // 날짜
  final String title; // 신청 제목
  final String status; // 상태

  const ApplyHistoryRow({
    required this.date,
    required this.title,
    required this.status,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 상태에 해당하는 색상을 statusMap에서 가져옵니다. 없으면 기본 회색 사용
    final Color statusColor = StaticData.statusMap[status] ?? Colors.grey;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 33.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 날짜 및 제목 영역을 Expanded로 감싸 유연하게 크기 조절
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body9,
                    white,
                  ),
                ),
                Text(
                  title,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body4,
                    white,
                  ),
                  overflow: TextOverflow.ellipsis, // 텍스트가 길면 "..." 처리
                ),
              ],
            ),
          ),
          // 상태 버튼은 고정 크기를 유지
          SimpleApplyStatusButton(
            status: status,
            statusColor: statusColor,
          ),
        ],
      ),
    );
  }
}
