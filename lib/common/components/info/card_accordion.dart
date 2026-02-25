import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/notification/model/notification_model.dart'; // Ensure you import go_router

class CardAccordion extends StatefulWidget {
  final NotificationItemModel value;
  final void Function(int id) onPress;

  const CardAccordion({
    super.key,
    required this.value,
    required this.onPress,
  });

  @override
  State<CardAccordion> createState() => _CardAccordionState();
}

class _CardAccordionState extends State<CardAccordion> {
  bool isOpen = false;
  bool localIsInquiry = false; // 로컬 상태로 읽음 여부를 관리

  @override
  void initState() {
    super.initState();
    localIsInquiry = widget.value.isInquiry; // 초기값 설정
  }

  @override
  Widget build(BuildContext context) {
    String arrowIcon = 'arrow_s_${isOpen ? "top" : "bottom"}';
    if (widget.value.noticeId != null && widget.value.categoryName != null ||
        widget.value.type == "MARKETING_ORDER_REPLY") {
      arrowIcon = 'arrow_s_right';
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () async {
            if (widget.value.noticeId != null && widget.value.categoryName != null) {
              localIsInquiry = true;
              context.pushNamed(
                homeDetailRouteName,
                pathParameters: {
                  "id": "${widget.value.noticeId}",
                  "categoryName": "${widget.value.categoryName}",
                },
                extra: {
                  "type": widget.value.type,
                },
              );
            } else if (widget.value.type == "MARKETING_ORDER_REPLY") {
              loggerNoStack.i("마케팅 주문 상세로 이동");

              context.pushNamed(
                marketingOrderDetail,
                pathParameters: {
                  "id": widget.value.detailsId.toString(),
                },
              );
            } else {
              setState(() {
                isOpen = !isOpen;
                localIsInquiry = true; // 로컬 상태를 업데이트하여 즉시 읽음 처리
              });
              widget.onPress(widget.value.memberPushNotificationId); // 클릭 시 함수 호출
            }

            if (!isOpen && !widget.value.isInquiry) {
              widget.onPress.call(widget.value.memberPushNotificationId);
            }
          },
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
            color: localIsInquiry ? black : backColor2, // 로컬 상태를 사용해 색상 결정
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.value.categoryName != null)
                      Column(
                        children: [
                          Text(
                            widget.value.categoryName!,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey300),
                          ),
                          Gap(3.0),
                        ],
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 290,
                          child: Text(
                            widget.value.title,
                            style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.head2, localIsInquiry ? grey300 : white),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (isOpen &&
                        (widget.value.noticeId == null || widget.value.categoryName == null))
                      Column(
                        children: [
                          Gap(4.0),
                          Container(
                            width: 300,
                            child: Text(
                              "${widget.value.contents}",
                              style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.body6, localIsInquiry ? grey300 : white),
                            ),
                          ),
                          Gap(12.0),
                        ],
                      ),
                    Gap(3.0),
                    Text(
                      "${widget.value.sendDate}",
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey400),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Semantics(
                    label: "화살표",
                    child: SvgPicture.asset(
                      'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/${arrowIcon}.svg',
                      key: Key(arrowIcon),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
