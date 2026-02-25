// reply_template.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/components/popup/popup_yesno.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/reply/component/header_reply.dart';
import 'package:plandar/reply/component/header_reply_sub.dart';
import 'package:plandar/reply/component/reply_input.dart';
import 'package:plandar/reply/model/accusation_model.dart';
import 'package:plandar/reply/model/modal_reply_menu_item_model.dart';
import 'package:plandar/reply/component/modal_reply_menu.dart';
import 'package:plandar/reply/component/popup_accusation.dart';
import 'package:plandar/reply/provider/comment_list_provider.dart';
import 'package:plandar/reply/provider/comment_reply_list_provider.dart'; // 수정된 Provider import
import 'package:plandar/reply/template/reply_detail_template.dart';
import 'package:plandar/reply/template/reply_list_template.dart';
import 'package:collection/collection.dart';

import '../../notice/view/home/home_detail_screen.dart';

enum ReplyTemplateRoot { list, detail }

final keyboardSizeProvider = StateProvider<double>((ref) => 0); // 키보드 사이즈를 저장하는 Provider
final replyInputPressedProvider = StateProvider<bool>((ref) => false);

class ReplyTemplate extends ConsumerStatefulWidget {
  final String? noticeId;
  final String? parentReplyId;
  final String? childReplyId;
  final ReplyTemplateRoot root;

  const ReplyTemplate({
    super.key,
    this.noticeId,
    this.parentReplyId,
    this.childReplyId,
    this.root = ReplyTemplateRoot.list, // 기본값 설정
  });

  @override
  ConsumerState<ReplyTemplate> createState() => _ReplyTemplateState();
}

class _ReplyTemplateState extends ConsumerState<ReplyTemplate> {
  // 댓글 신고 기능을 클래스 메서드로 이동
  Future<void> onAccuseComment(int reportContentsId, int selectedCommentId) async {
    String accusationContents = getAccusationValue(reportContentsId);
    String noticeId = ref.read(noticeIdProvider.notifier).state;
    loggerNoStack.f("신고 컨텐츠 아이디 :: $reportContentsId");
    loggerNoStack.f("selectedCommentId : $selectedCommentId");
    loggerNoStack.f("신고 클릭된 게시글의 값 :: $noticeId");
    final result = await ref.read(commentProvider.notifier).accusationComment(
          noticeId: int.parse(noticeId),
          replyId: selectedCommentId,
          accusationContents: accusationContents,
        );

    if (result == 'S200') {
      onCompletePopup("신고 접수 안내", "접수가 완료되었습니다.\n신고 내용 확인 후 조치 하겠습니다.");
    }
  }

  // 댓글 메뉴를
  late int selectCommentId;
  late int selectedWriterId;
  bool isOpenKeyboard = false;
  final TextEditingController _controller = TextEditingController();

  // list: 댓글 화면, detail: 답글 화면
  ReplyTemplateRoot root = ReplyTemplateRoot.list;
  double initialChildSize = 0.6; // 모달의 초기 높이

  // 고유한 GlobalKey 선언
  final GlobalKey<ScaffoldState> _replyDetailScaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    loggerNoStack.i('noticeId ***: ${widget.noticeId}');
    loggerNoStack.i('parentReplyId ***: ${widget.parentReplyId}');
    loggerNoStack.i('childReplyId ***: ${widget.childReplyId}');
    selectCommentId = widget.parentReplyId != null ? int.parse(widget.parentReplyId!) : 0;
    selectedWriterId = 0;
    if (widget.parentReplyId != null) {
      setState(() {
        root = ReplyTemplateRoot.detail;
      });
    }
  }

  int currentPage = 0;
  bool isLastPage = false;
  bool isLoading = false;

  // 기존 메서드들...

  Future<void> _fetchCommentReplies() async {
    if (isLastPage || isLoading) return;
    setState(() {
      isLoading = true;
    });
    try {
      String noticeId = ref.read(noticeIdProvider.notifier).state;
      await ref.read(commentRepliesProvider.notifier).fetchCommentReplies(
            noticeId,
            selectCommentId.toString(),
            0,
          );
    } catch (e) {
      loggerNoStack.e("대댓글을 가져오는데 실패했습니다: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSize = ref.watch(keyboardSizeProvider);

    if (keyboardSize > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showModalBottomSheet(
          context: context,
          useRootNavigator: true, // 루트 네비게이터 사용
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: 50,
              color: Colors.red,
            );
          },
        );
      });
    }

    // 댓글 총 개수
    int replyCount = ref.watch(commentTotalCountProvider);

    // 공통 onPressMenu 메서드 구현
    void _handlePressMenu(
        int commentId, bool isSelfReply, int? writerId, int? parentReplyId, String writerNickname) {
      showModalBottomSheet(
        context: context,
        useRootNavigator: true, // 루트 네비게이터 사용
        isScrollControlled: true,
        builder: (BuildContext context) {
          loggerNoStack.f("댓글 클릭했을 때의 id 값 :: $commentId");
          loggerNoStack.f("댓글 클릭했을 때의 writerId 값 :: $writerId");
          loggerNoStack.f("댓글 클릭했을 때의 isSelfReply 값 :: $isSelfReply");

          // isSelfReply에 따라 메뉴 항목 결정
          final selectList = isSelfReply
              ? [
                  ModalReplyMenuItemModel(
                    value: "수정",
                    color: white,
                    onPress: () {
                      loggerNoStack.f("현재의 루트가 무엇인가요 ::: ${root}");

                      // root 상태에 따라 적절한 Provider를 읽음
                      final commentsAsync = (root == ReplyTemplateRoot.detail)
                          ? ref.read(commentRepliesProvider)
                          : ref.read(commentProvider);

                      final comments = commentsAsync.value ?? [];
                      final comment = comments.firstWhereOrNull((c) => c.replyId == commentId);

                      if (comment != null) {
                        loggerNoStack.f("댓글 내용: ${comment.contents}");

                        Navigator.pop(context); // 현재 Bottom Sheet 닫기

                        // 현재 이벤트 루프에 다음 작업 추가하여 Bottom Sheet가 완전히 닫힌 후 실행되도록 함
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          loggerNoStack.w("바텀시트가 열려요 ~ 수정 클릭됨 : 선택된 코멘트 $commentId");
                          showModalBottomSheet(
                            context: context,
                            useRootNavigator: true, // 루트 네비게이터 사용
                            isScrollControlled: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.zero,
                              ),
                            ),
                            backgroundColor: backColor2,
                            builder: (BuildContext context) {
                              return SafeArea(
                                bottom: true,
                                child: ReplyInput(
                                  onSubmit: (value, {int? commentId, int? parentReplyId}) async {
                                    loggerNoStack.f("수정 클릭됨 : 선택된 코멘트 $commentId");
                                    if (commentId != null) {
                                      // 댓글 수정 로직
                                      loggerNoStack.f("수정 클릭됨 : 선택된 코멘트 $commentId");
                                      String noticeId = ref.read(noticeIdProvider.notifier).state;
                                      if (root == ReplyTemplateRoot.list) {
                                        final result =
                                            await ref.read(commentProvider.notifier).editComment(
                                                  noticeId: int.parse(noticeId),
                                                  replyId: commentId,
                                                  newContent: value,
                                                );
                                        if (result == 'S200') {
                                          // 수정 성공 시 댓글 목록 새로고침
                                          setState(() {
                                            root = ReplyTemplateRoot.list;
                                          });
                                          // onCompletePopup("댓글 수정 완료", "댓글이 성공적으로 수정되었습니다.");
                                        } else {
                                          // 실패 시 에러 메시지 표시
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('댓글 수정에 실패했습니다.'),
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        }
                                      } else {
                                        final result =
                                            ref.read(commentRepliesProvider.notifier).editComment(
                                                  noticeId: int.parse(noticeId),
                                                  replyId: commentId,
                                                  newContent: value,
                                                );

                                        if (result == 'S200') {
                                          // 수정 성공 시 댓글 목록 새로고침
                                          setState(() {
                                            root = ReplyTemplateRoot.detail;
                                          });
                                          // onCompletePopup("댓글 수정 완료", "댓글이 성공적으로 수정되었습니다.");
                                        }
                                      }
                                    }
                                  },
                                  modalContext: context,
                                  initialValue: comment.contents, // 기존 댓글 내용 불러오기
                                  commentId: commentId, // 수정할 댓글 ID 전달
                                  isEditing: true, // 수정 모드 활성화
                                  isTrigger: false, // 수정 모드에서는 트리거 비활성화
                                  writerNickname: comment.name,
                                ),
                              );
                            },
                          );
                        });
                      } else {
                        loggerNoStack.f("댓글을 찾을 수 없습니다: ID $commentId");
                        Navigator.pop(context); // 현재 Bottom Sheet 닫기
                      }
                      loggerNoStack.f("수정 클릭됨 : 선택된 코멘트 $comments");
                    },
                  ),
                  ModalReplyMenuItemModel(
                    value: "삭제",
                    color: pink300,
                    onPress: () async {
                      Navigator.pop(context); // 현재 Bottom Sheet 닫기
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return PopupYesNo(
                            title: "댓글 삭제",
                            content: "댓글을 완전히 삭제할까요?",
                            actions: [
                              ButtonYesOrNo(
                                title: "예",
                                onPress: () async {
                                  if (root == ReplyTemplateRoot.list) {
                                    final noticeId = ref.read(noticeIdProvider.notifier).state;
                                    final result =
                                        await ref.read(commentProvider.notifier).deleteComment(
                                              noticeId: int.parse(noticeId),
                                              replyId: commentId, // 삭제하려는 댓글의 ID
                                            );
                                    if (result == 'S200') {
                                      // 삭제 성공 시 필요한 작업 수행 (예: 리스트 새로 고침)
                                      await ref.read(commentProvider.notifier).fetchComments(
                                            noticeId,
                                            ref.read(sortOrderProvider),
                                            "0",
                                          );
                                      Navigator.pop(context);
                                    } else {
                                      // 삭제 실패 시 에러 처리
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('댓글 삭제에 실패했습니다.'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    }
                                    loggerNoStack.w("댓글쪽에서 삭제 클릭: replyId=$commentId");
                                  } else {
                                    final noticeId = ref.read(noticeIdProvider.notifier).state;
                                    final result = await ref
                                        .read(commentRepliesProvider.notifier)
                                        .deleteComment(
                                          noticeId: int.parse(noticeId),
                                          replyId: commentId, // 삭제하려는 대댓글의 ID
                                        );
                                    if (result == 'S200') {
                                      // 삭제 성공 시 필요한 작업 수행 (예: 리스트 새로 고침)
                                      await ref
                                          .read(commentRepliesProvider.notifier)
                                          .fetchCommentReplies(
                                            noticeId,
                                            commentId.toString(),
                                            0, // 현재 페이지 유지
                                          );
                                      Navigator.pop(context);
                                    } else {
                                      // 삭제 실패 시 에러 처리
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('대댓글 삭제에 실패했습니다.'),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    }
                                    loggerNoStack.w("대댓글쪽에서 삭제 클릭: replyId=$commentId");
                                  }
                                },
                              ),
                              ButtonYesOrNo(
                                title: "아니오",
                                onPress: () async {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ]
              : [
                  ModalReplyMenuItemModel(
                    value: "답글",
                    color: white,
                    onPress: () {
                      loggerNoStack.f("답글 팝업창 클릭");
                      loggerNoStack.f("답글 팝업창 클릭시 writerId 값 :: $writerId");
                      loggerNoStack.f("답글 팝업창 클릭시 commentId 값 :: $commentId");
                      if (root == ReplyTemplateRoot.list) {
                        setState(() {
                          root = ReplyTemplateRoot.detail;
                          selectCommentId = commentId;
                          selectedWriterId = writerId!;
                        });
                      } else {
                        loggerNoStack.f("답글 팝업창 클릭시 현재는 detail이다");
                        loggerNoStack.f("답글 팝업창 클릭시 writerId 값 :: $writerId");
                        loggerNoStack.f("답글 팝업창 클릭시 commentId 값 :: $commentId");
                        loggerNoStack.f("답글 팝업창 클릭시 parentReplyId 값 :: $parentReplyId");
                        loggerNoStack.f("답글 팝업창 클릭시 닉네임 값 :: $writerNickname");
                        var testParentId = parentReplyId;
                        var testCommentId = commentId;
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          showModalBottomSheet(
                            context: context,
                            useRootNavigator: true, // 루트 네비게이터 사용
                            isScrollControlled: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.zero,
                              ),
                            ),
                            backgroundColor: backColor2,
                            builder: (BuildContext context) {
                              return SafeArea(
                                bottom: true,
                                child: ReplyInput(
                                  onSubmit: (value, {int? commentId, int? parentReplyId}) async {
                                    String noticeId = ref.read(noticeIdProvider.notifier).state;
                                    loggerNoStack.w("서브밋 값 :: $value");
                                    loggerNoStack.w("서브밋 코멘트아이디 :: $testCommentId");
                                    loggerNoStack.w("서브밋 부모 아이디 :: $testParentId");
                                    loggerNoStack.w("서브밋 작성자 아이디 :: $writerId");
                                    loggerNoStack.w("서브밋 게시글 아이디 :: $noticeId");
                                    if (testCommentId != null) {
                                      if (root == ReplyTemplateRoot.detail) {
                                        final result = await ref
                                            .read(commentRepliesProvider.notifier)
                                            .submitComment(
                                              noticeId,
                                              testCommentId.toString(),
                                              writerId!,
                                              testParentId,
                                              value,
                                              context,
                                            );
                                        if (result?.replyId != null) {
                                          // 수정 성공 시 댓글 목록 새로고침
                                          loggerNoStack.w("답글 생성에 성공하였습니다 ⭐⭐⭐⭐⭐⭐⭐️");
                                          setState(() {
                                            root = ReplyTemplateRoot.detail;
                                          });
                                          await ref
                                              .read(commentRepliesProvider.notifier)
                                              .clearReplies(); // 기존 대댓글 초기화
                                          await _fetchCommentReplies(); // 첫 페이지 다시 로드
                                          // onCompletePopup("댓글 수정 완료", "댓글이 성공적으로 수정되었습니다.");
                                        }
                                      }
                                    }
                                  },
                                  modalContext: context,
                                  commentId: commentId, // 수정할 댓글 ID 전달
                                  isEditing: false, // 수정 모드 활성화
                                  isTrigger: false, // 수정 모드에서는 트리거 비활성화
                                  initialValue: '@$writerNickname ', // 대댓글 작성 시 멘션 추가
                                  writerNickname: writerNickname,
                                ),
                              );
                            },
                          );
                        });
                      }

                      Navigator.pop(context);
                    },
                  ),
                  ModalReplyMenuItemModel(
                    value: "신고",
                    color: pink300,
                    onPress: () async {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return PopupAccusation(
                            selectCommentId: commentId,
                            onSubmit: onAccuseComment,
                          );
                        },
                      );
                    },
                  ),
                ];

          return ModalReplyMenu(
            title: "댓글",
            selectList: selectList,
          );
        },
      );
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return DraggableScrollableSheet(
          key: ValueKey(root),
          expand: false, // 모달이 필요한 만큼만 확장되도록 설정
          initialChildSize: 0.8, // 모달의 초기 높이
          minChildSize: 0.8, // 최소 높이 (화면 높이의 40%)
          maxChildSize: 0.8, // 최대 높이 (80%)
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: backColor2,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 8.0),
                    width: 57,
                    height: 4,
                    decoration: BoxDecoration(
                      color: grey300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 200),
                      transitionBuilder: (Widget child, Animation<double> animation) {
                        // 슬라이드 인/아웃 애니메이션 구현
                        final offsetAnimation = Tween<Offset>(
                          begin: Offset(1.0, 0.0),
                          end: Offset(0.0, 0.0),
                        ).animate(animation);
                        return SlideTransition(
                          position: offsetAnimation,
                          child: child,
                        );
                      },
                      child: root == ReplyTemplateRoot.list
                          ? Column(
                              key: ValueKey('list'),
                              children: [
                                HeaderReply(
                                  count: replyCount,
                                  onSortOrderChanged: (String sortOrder) {
                                    ref.read(sortOrderProvider.notifier).state = sortOrder;
                                  },
                                ),
                                Expanded(
                                  child: ReplyListTemplate(
                                    scrollController: scrollController, // ScrollController 연결
                                    onReplyTap: (int commentId, int? writerId) {
                                      loggerNoStack.f("댓글 클릭됨 : 선택된 코멘트 $commentId");
                                      setState(() {
                                        selectCommentId = commentId;
                                        selectedWriterId = writerId ?? 0;
                                        root = ReplyTemplateRoot.detail;
                                      });
                                    },
                                    onPressMenu: _handlePressMenu, // 공통 메서드 전달
                                    modalContext: context, // 수정된 부분
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              key: ValueKey('detail'),
                              children: [
                                HeaderReplySub(
                                  onBack: () async {
                                    setState(() {
                                      root = ReplyTemplateRoot.list;
                                    });
                                    final String noticeId =
                                        ref.read(noticeIdProvider.notifier).state;
                                    final String sortOrder = ref.read(sortOrderProvider);

                                    // 댓글 목록 새로고침
                                    await ref.read(commentRepliesProvider.notifier).clearReplies();
                                    await ref.read(commentProvider.notifier).clearComments();
                                  },
                                ),
                                Expanded(
                                  child: ReplyDetailTemplate(
                                    scaffoldKey: _replyDetailScaffoldKey, // 고유한 키 전달
                                    scrollController: scrollController,
                                    commentId: selectCommentId,
                                    writerId: selectedWriterId,
                                    onPressMenu: _handlePressMenu,
                                    modalContext: context,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // getAccusationValue 메서드 구현 (이미 제공됨)
  String getAccusationValue(int reportContentsId) {
    // 해당 id와 일치하는 객체 찾기
    final accusation = selectList.firstWhere(
      (element) => element.id == reportContentsId,
      orElse: () => AccusationModel(id: 0, value: "알 수 없음"), // 일치하는 id가 없을 경우
    );
    return accusation.value; // 해당 객체의 value 반환
  }

  // 공통 팝업 메서드 통합
  void onCompletePopup(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PopupBasic(
          title: title,
          content: content,
          buttonTextFirst: "확인",
          onPressFirst: () {
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void onEditCompletePopup() {
    // 댓글이 수정되었습니다 토스트메시지
    onCompletePopup("댓글 수정 완료", "댓글이 성공적으로 수정되었습니다.");
  }
}
