import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/model/comment_replies_model.dart';

class ReplySubCard extends StatefulWidget {
  // 대댓글 데이터를 전달받기 위한 Comment 객체
  final Comment comment;
  final Comment mainComment;
  // 대댓글 메뉴 버튼 눌렀을 때 기능
  final void Function(
          int commentId, bool isSelfReply, int? writerId, int? parentReplyId, String writerNickname)
      onPressMenu;

  const ReplySubCard({
    Key? key,
    required this.comment,
    required this.mainComment,
    required this.onPressMenu,
  }) : super(key: key);

  @override
  State<ReplySubCard> createState() => _ReplySubCardState();
}

class _ReplySubCardState extends State<ReplySubCard> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0, right: 5.0),
              child: SvgPicture.asset(
                  'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_comment_reply.svg',
                  semanticsLabel: '답글 아이콘'),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          children: [
                            Expanded(
                              // 추가: 이름 텍스트를 Expanded로 감싸기
                              child: Text(
                                widget.comment.name,
                                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5),
                                overflow: TextOverflow.ellipsis, // 오버플로우 처리
                              ),
                            ),
                            Gap(5.0),
                            widget.comment.isUpdated
                                ? Text(
                                    "${TextUtils.commentTime(widget.comment.writeDate)} (수정됨)", // 수정됨 표시
                                    style: PlandarTextStyles.getTextStyle(
                                        PlandarTextStyle.body6, grey300),
                                    overflow: TextOverflow.ellipsis, // 오버플로우 처리
                                  )
                                : Text(
                                    TextUtils.commentTime(widget.comment.writeDate), // 작성 날짜
                                    style: PlandarTextStyles.getTextStyle(
                                        PlandarTextStyle.body6, grey300),
                                    overflow: TextOverflow.ellipsis, // 오버플로우 처리
                                  ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // 햄버거 메뉴 클릭
                          loggerNoStack.i("대댓글의 햄버거 메뉴 클릭");
                          loggerNoStack.i("대댓글의 작성자 아이디 ${widget.comment.writerId}");
                          loggerNoStack.i("대댓글의 isSelfReply ${widget.comment.isSelfReply}");
                          loggerNoStack.i("대댓글의 replyId ${widget.comment.replyId}");

                          widget.onPressMenu(
                            widget.comment.replyId,
                            widget.comment.isSelfReply,
                            widget.comment.writerId,
                            widget.mainComment.replyId,
                            widget.comment.mentionMemberNickname!,
                          );
                        },
                        child: SvgPicture.asset(
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/dot_default.svg',
                          semanticsLabel: '메뉴',
                        ),
                      )
                    ],
                  ),
                  // Updated part starts here
                  RichText(
                    text: TextSpan(
                      children: [
                        // accusationCompleted가 true면 아이콘 추가
                        if (widget.comment.isAccusationCompleted == true)
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 5.0), // 텍스트와 간격 조절
                              child: SvgPicture.asset(
                                'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/info_default.svg',
                                semanticsLabel: '경고아이콘',
                              ),
                            ),
                          ),

                        // 대댓글에서 mentionMemberNickname 값이 있으면 출력 (조건에 따른 분기)
                        if (widget.comment.mentionMemberNickname != "")
                          if (widget.mainComment.name != widget.comment.mentionMemberNickname)
                            TextSpan(
                              text: "@${widget.comment.mentionMemberNickname} ",
                              style: PlandarTextStyles.getTextStyle(
                                PlandarTextStyle.body6,
                                blue100, // 커스텀 블루 컬러
                              ),
                            ),
                        // 댓글 내용 텍스트
                        TextSpan(
                          text: widget.comment.contents,
                          style: PlandarTextStyles.getTextStyle(
                            PlandarTextStyle.body6,
                            mode == ThemeMode.light ? Colors.black : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Updated part ends here
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
