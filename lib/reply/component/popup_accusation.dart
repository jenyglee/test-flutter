import 'package:flutter/material.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/reply/model/accusation_model.dart';

final selectList = [
  AccusationModel(id: 1, value: "스팸﹒홍보﹒도배글"),
  AccusationModel(id: 2, value: "욕설﹒비속어﹒인신공격"),
  AccusationModel(id: 3, value: "원활한 커뮤니티 이용 및 운영 방해"),
  AccusationModel(id: 4, value: "시스템 악용 및 어뷰징"),
  AccusationModel(id: 5, value: "개인 정보 노출"),
  AccusationModel(id: 6, value: "기타"),
];

class PopupAccusation extends StatefulWidget {
  // '신고' 버튼 눌렀을 때 기능
  final void Function(int reportContentsId, int selectedCommentId) onSubmit;
  final int selectCommentId;
  const PopupAccusation({
    super.key,
    required this.onSubmit,
    required this.selectCommentId,
  });

  @override
  State<PopupAccusation> createState() => _PopupAccusationState();
}

class _PopupAccusationState extends State<PopupAccusation> {
  int select = 1;
  @override
  Widget build(BuildContext context) {
    return PopupBasic(
        title: "신고 접수 안내",
        widgetContent: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.3,
          child: ListView.builder(
            itemCount: 6,
            itemBuilder: (context, index) {
              final item = selectList[index];
              return Container(
                child: Padding(
                  padding: EdgeInsets.only(bottom: index + 1 == selectList.length ? 0 : 8.0),
                  child: RadioCustom(
                    id: item.id,
                    label: item.value,
                    onSelect: (int radioId) {
                      loggerNoStack.f("radioIdClicked: $radioId");
                      setState(() {
                        select = radioId;
                      });
                    },
                    selected: select == item.id,
                  ),
                ),
              );
            },
          ),
        ),
        buttonTextFirst: "신고",
        onPressFirst: () {
          loggerNoStack.f("신고 버튼 클릭");
          widget.onSubmit(select, widget.selectCommentId);
          Navigator.pop(context);
          Navigator.pop(context);
          // onOpenCompletePopup();
        },
        buttonTextSecond: "취소",
        onPressSecond: () {
          Navigator.pop(context);
        });
  }
}
