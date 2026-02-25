import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/view/more/apply_history/view/apply_status_button.dart';

class ApplyStatusWidget extends StatelessWidget {
  final String label;
  final String status;
  final Color statusColor;
  final String? content;

  const ApplyStatusWidget({
    Key? key,
    required this.label,
    required this.status,
    required this.statusColor,
    this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 첫 번째 Row: 신청 상태와 버튼
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 50,
              child: Text(
                label,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
              ),
            ),
            const Gap(7.0),
            SimpleApplyStatusButton(
              status: status,
              statusColor: statusColor,
            ),
            const Gap(5.0),
          ],
        ),
        const Gap(3.0),
        // 두 번째 Row: 거절 내용 (선택 사항)
        if (content != null && content!.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                width: 50,
              ),
              const Gap(9.0),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      content ?? '',
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body7,
                        grey300,
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(20.0),
            ],
          ),
        const Gap(7.0),
      ],
    );
  }
}
