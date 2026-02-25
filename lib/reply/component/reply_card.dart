import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Comment 모델 임포트 필요

class ReplyCard extends StatefulWidget {
  final Comment comment; // Comment 데이터 추가
  // '답글 0개' 버튼을 눌렀을 때 기능
  final void Function(int commentId, int writerId)? onReplyTap;
  // 메뉴 버튼을 눌렀을 때 기능
  final void Function(
    int commentId,
    bool isSelfReply,
    int? writerId,
    int? parentReplyId,
    String writerNickname,
  ) onPressMenu;

  const ReplyCard({
    super.key,
    required this.comment, // Comment 데이터 받기
    this.onReplyTap,
    required this.onPressMenu,
  });

  @override
  State<ReplyCard> createState() => _ReplyCardState();
}

class _ReplyCardState extends State<ReplyCard> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      widget.comment.name, // 댓글 작성자 이름
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                    ),
                    Gap(5.0),
                    widget.comment.isUpdated
                        ? Text(
                            "${TextUtils.commentTime(widget.comment.writeDate)} (수정됨)", // 수정됨 표시
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                          )
                        : Text(
                            TextUtils.commentTime(widget.comment.writeDate), // 작성 날짜
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                          ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    loggerNoStack.f("햄버거 메뉴 클릭"); // 여기서 구분시켜야함
                    if (widget.comment.isSelfReply == false) {
                      widget.onPressMenu(
                        widget.comment.replyId,
                        widget.comment.isSelfReply,
                        widget.comment.writerId,
                        widget.comment.replyId,
                        widget.comment.name,
                      ); // comment ID 전달
                    } else {
                      widget.onPressMenu(
                        widget.comment.replyId,
                        widget.comment.isSelfReply,
                        widget.comment.writerId,
                        widget.comment.replyId,
                        widget.comment.name,
                      );
                      loggerNoStack.f("자신의 댓글입니다.");
                    }
                  },
                  child: SvgPicture.asset(
                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/dot_default.svg',
                    semanticsLabel: '메뉴',
                  ),
                ),
              ],
            ),
            widget.comment.isAccusationCompleted == true
                ? Row(
                    children: [
                      const Gap(5.0),
                      SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg',
                        semanticsLabel: '경고아이콘',
                      ),
                      const Gap(5.0),
                      Expanded(
                        child: Text(
                          widget.comment.contents, // 댓글 내용
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6),
                        ),
                      ),
                    ],
                  )
                : Text(
                    widget.comment.contents, // 댓글 내용
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6),
                  ),
            if (widget.comment.childReplyCount != 0) ...[
              Gap(6.0),
              GestureDetector(
                onTap: () {
                  if (widget.onReplyTap != null) {
                    // 어떤 댓글의 답글인지 알기 위해 comment ID를 전달
                    widget.onReplyTap!(
                      widget.comment.replyId,
                      widget.comment.writerId!,
                    );
                  }
                },
                child: Text(
                  "답글 ${widget.comment.childReplyCount}개", // 답글 수 표시
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, amber600),
                ),
              )
            ]
          ],
        );
      },
    );
  }
}
