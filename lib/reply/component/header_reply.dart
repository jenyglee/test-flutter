// lib/widgets/header_reply.dart

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/reply/template/reply_list_template.dart';

class HeaderReply extends ConsumerStatefulWidget {
  // 댓글 수
  final int count;
  // 정렬 순서 변경 시 호출될 콜백
  final void Function(String sortOrder) onSortOrderChanged;

  const HeaderReply({
    Key? key,
    required this.count,
    required this.onSortOrderChanged,
  }) : super(key: key);

  @override
  _HeaderReplyState createState() => _HeaderReplyState();
}

class _HeaderReplyState extends ConsumerState<HeaderReply> {
  @override
  Widget build(BuildContext context) {
    final sortOrder = ref.watch(sortOrderProvider);

    return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // 댓글 수 표시
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "댓글",
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
                        ),
                        Gap(7.0),
                        Text(
                          widget.count.toString(),
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                        ),
                      ],
                    ),
                    // 정렬 및 닫기 버튼
                    Row(
                      children: [
                        PopupMenuButton(
                          icon: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/comment_filter.svg",
                            semanticsLabel: "댓글 정렬 필터",
                          ),
                          offset: const Offset(0, 33), // 메뉴 팝업 열리는 위치 조정
                          color: grey700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          itemBuilder: (context) => <PopupMenuEntry>[
                            PopupMenuItem(
                              onTap: () {
                                // 팝업 메뉴가 닫힌 후 콜백 호출
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  widget.onSortOrderChanged("POPULARITY"); // 인기 댓글순 선택 시 호출
                                });
                              },
                              child: Center(
                                child: Text(
                                  "인기 댓글순",
                                  style: PlandarTextStyles.getTextStyle(
                                    PlandarTextStyle.body4,
                                    sortOrder == "POPULARITY" ? amber600 : grey300,
                                  ),
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              onTap: () {
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  widget.onSortOrderChanged("NEW"); // 최신순 선택 시 호출
                                });
                              },
                              child: Center(
                                child: Text(
                                  "최신순",
                                  style: PlandarTextStyles.getTextStyle(
                                    PlandarTextStyle.body4,
                                    sortOrder == "NEW" ? amber600 : grey300,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/comment_header_close.svg",
                            semanticsLabel: "댓글 닫기",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // 구분선
                Container(
                  width: double.infinity,
                  height: 1.0,
                  color: grey400,
                ),
              ],
            ),
          );
        });
  }
}
