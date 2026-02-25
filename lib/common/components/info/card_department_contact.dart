import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';

enum CardDepartmentContactType { shortCard, longCard }

class ContactInfo {
  final String title;
  final String phoneNumber;
  final String contactTime;
  final void Function()? onPress;

  ContactInfo({
    required this.title,
    required this.phoneNumber,
    required this.contactTime,
    this.onPress,
  });
}

class CardDepartmentContact extends StatefulWidget {
  final CardDepartmentContactType type;
  final List<ContactInfo> contactInfos;
  final String? address;

  const CardDepartmentContact({
    super.key,
    this.type = CardDepartmentContactType.shortCard,
    required this.contactInfos,
    this.address,
  });

  @override
  State<CardDepartmentContact> createState() => _CardDepartmentContact();
}

class _CardDepartmentContact extends State<CardDepartmentContact> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backColor2,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (widget.type == CardDepartmentContactType.shortCard) ...[
            buildContactInfo(widget.contactInfos[0]),
            if (widget.address != null) ...[
              Gap(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gap(8),
                  Text(
                    textAlign: TextAlign.center,
                    widget.address!,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, white),
                  ),
                ],
              ),
            ],
          ] else if (widget.type == CardDepartmentContactType.longCard) ...[
            for (int i = 0; i < widget.contactInfos.length; i++) ...[
              buildContactInfo(widget.contactInfos[i]),
              if (i < widget.contactInfos.length - 1) Gap(22), // 각 요소 사이에 간격 추가
            ],
          ],
        ],
      ),
    );
  }

  Widget buildContactInfo(ContactInfo info) {
    return GestureDetector(
      onTap: info.onPress,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                textAlign: TextAlign.center,
                info.title,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, white),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Gap(8),
              Text(
                textAlign: TextAlign.center,
                info.phoneNumber,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1, blue100).copyWith(
                  height: 1.2,
                ),
              ),
            ],
          ),
          Gap(2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Gap(8),
              Text(
                textAlign: TextAlign.center,
                info.contactTime,
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body8, white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
