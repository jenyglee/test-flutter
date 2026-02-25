import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/utils/file_downloader.dart';
import 'package:plandar/common/view/more/archive/model/archive_filelist_model.dart';

class PopupDownload extends StatefulWidget {
  final ThemeMode mode;
  final List<ArchiveFileListModel> archiveFileListModel;
  final bool isMarketingorderDownload;

  const PopupDownload({
    super.key,
    required this.mode,
    required this.archiveFileListModel,
    required this.isMarketingorderDownload,
  });

  @override
  State<PopupDownload> createState() => _PopupDownloadState();
}

class _PopupDownloadState extends State<PopupDownload> {
  // 다운로드 상태를 관리하는 리스트
  late List<bool> isDownloading;
  // 각 파일의 다운로드 진행률(0.0 ~ 1.0)
  late List<double> downloadProgress;

  @override
  void initState() {
    super.initState();
    isDownloading = List.generate(widget.archiveFileListModel.length, (_) => false);
    downloadProgress = List.generate(widget.archiveFileListModel.length, (_) => 0.0);
  }

  Future<void> handleDownload(int index) async {
    setState(() {
      isDownloading[index] = true;
      downloadProgress[index] = 0.0;
    });

    int archiveFileId = widget.archiveFileListModel[index].archiveFileId;
    final FileDownloader fileDownloader =
        FileDownloader(storage: storage, isMarketingorderDownload: widget.isMarketingorderDownload);
    await fileDownloader.downloadFile(
      archiveFileId,
      onProgress: (progress) {
        setState(() {
          downloadProgress[index] = progress;
        });
      },
    );

    setState(() {
      isDownloading[index] = false;
      downloadProgress[index] = 0.0;
    });
    print('다운로드 완료: archiveFileId = $archiveFileId');
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: backColor2, // 배경색 설정
          borderRadius: BorderRadius.circular(15.0), // 라운드 처리
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 헤더 섹션
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 0.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '파일 다운로드',
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                  ),
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/${widget.mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg',
                      semanticsLabel: '닫기',
                      colorFilter: ColorFilter.mode(
                        grey300,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
            // 구분선
            Container(
              height: 1, // 선의 두께
              margin: const EdgeInsets.symmetric(horizontal: 8), // 좌우 여백
              color: grey700,
            ),
            // 리스트 섹션
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: widget.archiveFileListModel.length,
                separatorBuilder: (context, index) => Container(
                  height: 0.5, // 선의 두께
                  margin: const EdgeInsets.symmetric(horizontal: 8), // 좌우 여백
                  color: grey700, // 선의 색상
                ),
                itemBuilder: (context, index) {
                  final file = widget.archiveFileListModel[index];
                  return ListTile(
                    dense: true,
                    contentPadding: const EdgeInsets.only(
                      left: 22.0,
                      right: 5.0,
                    ),
                    title: Text(
                      file.archiveOriginalFileName,
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                    ),
                    trailing: Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      child: isDownloading[index]
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.0,
                                value: downloadProgress[index],
                                valueColor: AlwaysStoppedAnimation<Color>(blue500),
                              ),
                            )
                          : SvgPicture.asset(
                              'assets/icons/${widget.mode == ThemeMode.light ? "light" : "dark"}/download_default.svg',
                              semanticsLabel: '다운로드',
                              width: 48,
                              height: 48,
                              colorFilter: ColorFilter.mode(grey300, BlendMode.srcIn),
                            ),
                    ),
                    onTap: () {
                      if (!isDownloading[index]) {
                        handleDownload(index);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
