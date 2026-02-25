import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:plandar/common/components/popup/popup_downlaod_marketing_order.dart';
import 'package:plandar/common/components/popup/popup_marketing_order_history_send_message.dart';
import 'package:plandar/common/components/popup/popup_marketing_order_send_message.dart';
import 'package:plandar/common/components/popup/popup_yes.dart';
import 'package:plandar/common/components/popup/popup_yesno.dart' show ButtonYesOrNo, PopupYesNo;
import 'package:plandar/common/components/snack/snackbar.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/utils/file_downloader.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/common/view/more/archive/model/archive_filelist_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_detail_model.dart';
import 'package:plandar/common/view/more/marketing_order/view/components/status_button.dart';
import 'package:plandar/reply/component/modal_reply_menu.dart';
import 'package:plandar/reply/model/modal_reply_menu_item_model.dart';

import '../../../../const/data.dart';
import '../provider/marketing_order_provider.dart';

class MarketingOrderDetail extends ConsumerStatefulWidget {
  final String id;

  const MarketingOrderDetail({
    required this.id,
    super.key,
  });

  @override
  ConsumerState<MarketingOrderDetail> createState() => _MarketingOrderDetailState();
}

class _MarketingOrderDetailState extends ConsumerState<MarketingOrderDetail> {
  bool _hasShownErrorDialog = false;
  bool _hasFetchedData = false;

  @override
  void initState() {
    super.initState();
    final marketingOrderId = int.tryParse(widget.id);
    if (marketingOrderId != null) {
      Future.microtask(() {
        ref
            .read(marketingOrderNotifierProvider.notifier)
            .fetchMarketingOrderDetail(marketingOrderId: marketingOrderId)
            .then((_) {
          // API 호출이 완료되면 플래그를 true로 변경
          if (mounted) {
            setState(() {
              _hasFetchedData = true;
            });
          }
        });
      });
    } else {
      loggerNoStack.e("Invalid marketingOrderId: ${widget.id}");
    }
  }

  Future<void> _clickHamburgerMenu(ThemeMode mode) async {
    loggerNoStack.d("햄버거 메뉴 클릭");

    final List<ModalReplyMenuItemModel> menuItems = [
      ModalReplyMenuItemModel(
        value: "수정",
        color: white,
        onPress: () async {
          loggerNoStack.d("수정 선택됨");
          loggerNoStack.d("marketingOrderEdit 클릭 :: ${widget.id}");
          context.pop();
          await context.pushNamed(
            marketingOrderEdit,
            pathParameters: {"id": widget.id},
          ).then((result) {
            if (result == "refresh") {
              // 상세 데이터를 새로 불러와 최신 상태로 갱신
              final marketingOrderId = int.tryParse(widget.id);
              if (marketingOrderId != null) {
                ref
                    .read(marketingOrderNotifierProvider.notifier)
                    .fetchMarketingOrderDetail(marketingOrderId: marketingOrderId);
              } else {
                loggerNoStack.e("Invalid marketingOrderId: ${widget.id}");
              }
            }
          });
        },
      ),
      ModalReplyMenuItemModel(
        value: "삭제",
        color: pink300,
        onPress: () async {
          loggerNoStack.d("삭제 선택됨");
          // 모달 닫기
          final parentContext = context;
          loggerNoStack.d("parentContext: $parentContext");
          Navigator.pop(parentContext);
          // 삭제 확인 다이얼로그 표시
          showDialog(
            context: parentContext,
            builder: (BuildContext dialogContext) {
              return PopupYesNo(
                title: "게시물 삭제",
                content: "게시물을 정말 삭제하시겠습니까?\n삭제된 내용은 복구가 불가능합니다.",
                actions: [
                  ButtonYesOrNo(
                    title: "예",
                    onPress: () async {
                      final marketingOrderId = int.tryParse(widget.id);
                      if (marketingOrderId != null) {
                        await ref
                            .read(marketingOrderNotifierProvider.notifier)
                            .deleteMarketingOrder(marketingOrderId: marketingOrderId);
                        // 먼저 다이얼로그(pop) 닫기
                        Navigator.pop(dialogContext);
                        // 그 다음 상위 페이지에서 pop('success') 호출하여 결과 전달
                        Navigator.pop(parentContext, 'success');
                      } else {
                        loggerNoStack.e("Invalid marketingOrderId: ${widget.id}");
                      }
                    },
                  ),
                  ButtonYesOrNo(
                    title: "아니오",
                    onPress: () async {
                      Navigator.pop(dialogContext);
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    ];

    await showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return ModalReplyMenu(
          title: "",
          selectList: menuItems,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        final marketingOrderState = ref.watch(marketingOrderNotifierProvider);
        final detail = marketingOrderState.detail;
        final isLoading = marketingOrderState.isLoading;

        // API 호출 결과가 끝났고 detail이 null이면 (삭제되었거나 존재하지 않음)
        // _hasShownErrorDialog 필드가 false일 경우에만 한 번 다이얼로그를 띄웁니다.
        loggerNoStack.w(
            "isLoading: $isLoading, detail: $detail, _hasShownErrorDialog: $_hasShownErrorDialog");
        if (_hasFetchedData && !isLoading && detail == null && !_hasShownErrorDialog) {
          _hasShownErrorDialog = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => PopupYes(
                content: "삭제되었거나 존재하지 않는 게시물입니다.",
                actions: [
                  ButtonYes(
                    title: "확인",
                    onPress: () {
                      Navigator.of(context).pop(); // 다이얼로그 닫기
                      Navigator.of(context).pop(); // 이전 화면으로 이동
                    },
                  ),
                ],
              ),
            );
          });
        }

        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: "마케팅 오더 요청",
            onBack: () => context.pop(),
          ),
          body: SafeArea(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : detail == null
                    ? Container()
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 17.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 상단 제목 및 정보
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        detail.title,
                                        style: PlandarTextStyles.getTextStyle(
                                            PlandarTextStyle.head2, white),
                                      ),
                                      const Gap(2),
                                      Text(
                                        "${detail.writeDate.split(' ')[0]}  ${detail.storeName}",
                                        style: PlandarTextStyles.getTextStyle(
                                            PlandarTextStyle.body11, grey400),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    loggerNoStack.d("햄버거 메뉴 클릭");
                                    _clickHamburgerMenu(mode);
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/hamburger_dot_new.svg',
                                  ),
                                ),
                              ],
                            ),
                            const Gap(6),
                            Divider(color: grey600, thickness: 0.5),
                            const Gap(12),
                            // 본문 내용
                            Text(
                              detail.contents,
                              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, white),
                            ),
                            const Gap(100),
                            // 댓글(답변) 목록이 있다면
                            if (detail.replies.isNotEmpty) ...[
                              const Gap(8),
                              ...detail.replies.map((reply) => _buildReplyItem(reply, mode)),
                            ],
                          ],
                        ),
                      ),
          ),
        );
      },
    );
  }

  /// 댓글 항목을 표시하는 위젯 (첨부파일 UI 포함 및 send_message 아이콘 추가)
  Widget _buildReplyItem(MarketingOrderReplyModel reply, ThemeMode mode) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: grey800.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 댓글 상단: 작성자, 작성일, 그리고 send_message 아이콘
          Row(
            children: [
              Expanded(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: reply.writer,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head5, white),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: TextUtils.commentTime(reply.writeDate),
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body9, grey400),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  loggerNoStack.d("마케팅 오더 메시지");
                  if (reply.isAnswered) {
                    loggerNoStack.d("이미 답변된 댓글입니다.");
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) {
                        return PopupMarketingOrderHistorySendMessage(
                          mode: CustomThemeMode.themeMode.value,
                          marketingOrderReplyId:
                              reply.replyId.toString(), // 상세 페이지의 id 사용 (필요에 따라 수정)
                        );
                      },
                    );
                  } else {
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) {
                        return PopupMarketingOrderSendMessage(
                          mode: CustomThemeMode.themeMode.value,
                          marketingOrderReplyId:
                              reply.replyId.toString(), // 상세 페이지의 id 사용 (필요에 따라 수정)
                        );
                      },
                    ).then((result) {
                      if (result == "refresh") {
                        // 상세 데이터를 새로 호출하여 최신 상태로 갱신
                        final marketingOrderId = int.tryParse(widget.id);
                        if (marketingOrderId != null) {
                          ref
                              .read(marketingOrderNotifierProvider.notifier)
                              .fetchMarketingOrderDetail(marketingOrderId: marketingOrderId);
                        } else {
                          loggerNoStack.e("Invalid marketingOrderId: ${widget.id}");
                        }
                      }
                    });
                  }
                },
                child: StatusButton(
                  status: reply.isAnswered ? "문의내역" : "문의하기",
                  statusColor: reply.isAnswered ? grey300 : backColor2,
                  textColor: reply.isAnswered ? grey300 : blue200,
                ),
              )
            ],
          ),
          const Gap(8),
          // 댓글 본문
          Text(
            reply.contents,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body4, white),
          ),
          // 첨부파일 다운로드 UI (파일이 있을 경우)
          if (reply.files.isNotEmpty) _buildFileList(reply.files, reply.fileType, mode),
        ],
      ),
    );
  }

  /// 첨부파일 UI
  /// 첨부파일 UI (파일이 있을 경우, 첫 번째 파일만 표시)
  Widget _buildFileList(List<FileData> files, String filetype, ThemeMode mode) {
    final firstFile = files.first;
    return Container(
      height: 48,
      margin: const EdgeInsets.only(top: 6),
      decoration: BoxDecoration(
        color: grey100,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.only(top: 6, left: 12, right: 0, bottom: 6),
      child: Row(
        children: [
          buildFileIcon(filetype, mode),
          const Gap(8),
          Expanded(
            child: Text(
              filetype == "MULTIPLE" ? "첨부파일 다운로드" : firstFile.originalFileName,
              maxLines: 2,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey900),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Gap(8),
          // 파일 타입이 MULTIPLE 이거나 파일이 2개 이상이면 팝업, 그렇지 않으면 단일 다운로드 버튼 사용
          filetype == "MULTIPLE" || files.length > 1
              ? GestureDetector(
                  onTap: () async {
                    await _showPopupDownload(context, mode, files);
                  },
                  child: SvgPicture.asset(
                    height: 48,
                    'assets/icons/${mode == ThemeMode.light ? "dark" : "light"}/download_default.svg',
                  ),
                )
              : SingleFileDownloadButton(
                  fileId: firstFile.fileId,
                  mode: mode,
                  downloader: FileDownloader(
                    storage: storage,
                    isMarketingorderDownload: true,
                  ),
                ),
        ],
      ),
    );
  }
}

// 단일 파일 다운로드 시 진행 상태 표시를 위한 StatefulWidget
class SingleFileDownloadButton extends StatefulWidget {
  final int fileId;
  final ThemeMode mode;
  final FileDownloader downloader;

  const SingleFileDownloadButton({
    Key? key,
    required this.fileId,
    required this.mode,
    required this.downloader,
  }) : super(key: key);

  @override
  _SingleFileDownloadButtonState createState() => _SingleFileDownloadButtonState();
}

class _SingleFileDownloadButtonState extends State<SingleFileDownloadButton> {
  bool isDownloading = false;
  double progress = 0.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (isDownloading) return;
        setState(() {
          isDownloading = true;
          progress = 0.0;
        });
        try {
          await widget.downloader.downloadFile(
            widget.fileId,
            onProgress: (p) {
              setState(() {
                progress = p;
              });
            },
          );
        } catch (e) {
          // 오류 처리 (예: SnackBar 등)
        } finally {
          setState(() {
            isDownloading = false;
            progress = 0.0;
          });
        }
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: isDownloading
            ? Padding(
                padding: const EdgeInsets.only(right: 7.0),
                child: SizedBox(
                  key: const ValueKey('downloading'),
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.0,
                    value: progress,
                    valueColor: AlwaysStoppedAnimation<Color>(green300),
                  ),
                ),
              )
            : SizedBox(
                key: const ValueKey('icon'),
                child: SvgPicture.asset(
                  'assets/icons/${widget.mode == ThemeMode.light ? "dark" : "light"}/download_default.svg',
                ),
              ),
      ),
    );
  }
}

/// 파일 타입에 따라 아이콘을 리턴하는 함수 (전역 모듈화 가능)
Widget buildFileIcon(String fileType, ThemeMode mode) {
  loggerNoStack.d("파일 타입: $fileType");

  String iconFileName;
  switch (fileType) {
    case 'IMAGE':
      iconFileName = 'filetype_img.svg';
      break;
    case 'FILE':
      iconFileName = 'filetype_text.svg';
      break;
    case 'MULTIPLE':
      iconFileName = 'clippaper.svg';
      break;
    default:
      iconFileName = 'clippaper.svg';
  }

  return SvgPicture.asset(
    'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/$iconFileName',
    width: 20,
    height: 20,
  );
}

// 수정된 _showPopupDownload 메서드: ThemeMode를 인자로 받음
Future<void> _showPopupDownload(
    BuildContext context, ThemeMode mode, List<FileData> fileList) async {
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => PopupDownloadMarketingOrder(
      mode: mode,
      archiveFileListModel: fileList,
    ),
  );
}
