// lib/common/view/more/request_tutor_visit/component/card_board_manual.dart

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/common/view/more/request_tutor_visit/model/request_tutor_model.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

class CardBoardManual extends StatelessWidget {
  // 어떤 모델을 사용할지 결정하는 플래그
  final bool requestTutor;

  // Notice 용 필드
  final NoticeListItemModel? notice;

  // Tutor 용 필드
  final RequestTutorModel? tutor;

  final int maxLines;
  final void Function(int id) onPress;

  // 내부 전용 생성자
  const CardBoardManual._({
    Key? key,
    required this.onPress,
    required this.requestTutor,
    this.notice,
    this.tutor,
    this.maxLines = 2,
  }) : super(key: key);

  /// 기존에 쓰던 fromModel 팩토리만 남기고,
  /// requestTutor=true 이면 tutorModel 을, false 면 noticeModel 을 사용하도록 분기
  factory CardBoardManual.fromModel({
    required void Function(int id) onPress,
    NoticeListItemModel? noticeModel,
    RequestTutorModel? requestTutorModel,
    bool requestTutor = false,
    int maxLines = 2,
  }) {
    return CardBoardManual._(
      onPress: onPress,
      requestTutor: requestTutor,
      notice: noticeModel,
      tutor: requestTutorModel,
      maxLines: maxLines,
    );
  }

  @override
  Widget build(BuildContext context) {
    // 모델에서 공통 필드 뽑아오기
    final categoryName = requestTutor ? tutor!.categoryName : notice!.categoryName;
    final title = requestTutor ? tutor!.title : notice!.title;
    final contents = requestTutor ? tutor!.contents : (notice!.contents ?? "");
    final thumbnailUrl = requestTutor ? tutor!.thumbnailUrl : notice!.thumbnailUrl;
    final id = requestTutor ? tutor!.id : notice!.noticeId;
    final isRead = requestTutor ? false : notice!.readOrNot == true;

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () => onPress(id),
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(vertical: 11.0),
            // tutor 카드만 별도 처리하고 싶으면 여기서 분기
            color: isRead ? black : backColor2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          categoryName,
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                        ),
                        const Gap(3),
                        Text(
                          title,
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.head2,
                            isRead ? grey300 : white,
                          ),
                          maxLines: maxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Gap(2),
                        Text(
                          TextUtils.removeHtmlTags(contents),
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                          maxLines: maxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Gap(3),
                      ],
                    ),
                  ),
                  if (thumbnailUrl != null) ...[
                    const Gap(7),
                    ClipOval(
                      child: Image.network(
                        thumbnailUrl,
                        width: 66,
                        height: 66,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
