import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/pdf.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/input/input.dart';

import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'package:plandar/common/style/text_style.dart';

class ContractDetailScreen extends StatefulWidget {
  const ContractDetailScreen({super.key});

  @override
  State<ContractDetailScreen> createState() => _ContractDetailScreenState();
}

class _ContractDetailScreenState extends State<ContractDetailScreen> {
  String name = "";
  String birth = "";
  String _textFormFieldValue = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "계약서 상세",
        onBack: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              "assets/images/contracts/test.jpg",
              height: 400,
            ),
            Gap(10),
            Row(
              children: [
                Text(
                  "성함",
                  style: TextStyle(color: Colors.white),
                ),
                Gap(10),
                SizedBox(
                  width: 300,
                  child: Input(
                      design: InputDesign.contain,
                      hintText: "성함을 입력해주세요",
                      value: name,
                      onChange: (String value) {
                        setState(() {
                          name = value;
                        });
                      }),
                ),
              ],
            ),
            Gap(10),
            Row(
              children: [
                Text(
                  "생년월일",
                  style: TextStyle(color: Colors.white),
                ),
                Gap(10),
                SizedBox(
                  width: 300,
                  child: Input(
                      design: InputDesign.contain,
                      hintText: "생년월일을 입력해주세요",
                      value: birth,
                      onChange: (String value) {
                        setState(() {
                          birth = value;
                        });
                      }),
                ),
              ],
            ),
            Gap(10),
            Row(
              children: [
                Text(
                  "특약사항",
                  style: TextStyle(color: Colors.white),
                ),
                Gap(10),
                Container(
                  width: 300,
                  height: 150, // 높이를 150으로 설정
                  child: TextFormField(
                    maxLines: null, // Allows the field to expand to multiple lines
                    minLines: 6, // 최소 라인 수를 6으로 설정하여 더 넓은 영역 차지
                    autocorrect: false,
                    onChanged: (String value) {
                      setState(() {
                        _textFormFieldValue = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "특약사항을 입력해주세요.",
                      hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide(color: grey600),
                      ),
                    ),
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                    scrollPadding: EdgeInsets.all(20.0), // 스크롤 패딩 설정
                    cursorColor: white,
                  ),
                ),
              ],
            ),
            Gap(10),
            Row(
              children: [
                Text(
                  "서명",
                  style: TextStyle(color: Colors.white),
                ),
                Gap(10),
                GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text(
                              "서명해주세요",
                              style: PlandarTextStyles.getTextStyle(
                                  PlandarTextStyle.head3, Colors.white),
                            ),
                            backgroundColor: backColor2,
                            content: Container(
                              width: 200,
                              height: 100,
                              color: Colors.white,
                            ),
                          );
                        });
                  },
                  child: Container(
                    width: 200,
                    height: 100,
                    color: grey600,
                    child: Center(
                      child: Text(
                        "서명하려면 클릭!",
                        style: TextStyle(color: grey100),
                      ),
                    ),
                  ),
                )
              ],
            ),
            Gap(10),
            ButtonContainer(
                title: "다운로드",
                onPress: () {
                  // print("value $name");
                  _downloadPdfWithText(context);
                }),
            // ButtonContainer(title: "다운로드", onPress: () => _downloadPdf(context)),
            Gap(10),
            ButtonContainer(
              title: "PDF 열기",
              onPress: _openPdf,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadPdfWithText(BuildContext context) async {
    try {
      // 이미지 로드
      final ByteData bytes = await rootBundle.load('assets/images/contracts/test.jpg');
      final Uint8List imageBytes = bytes.buffer.asUint8List();

      // 한글을 지원하는 폰트 로드
      final ByteData fontData = await rootBundle.load('assets/fonts/Pretendard-Medium.ttf');
      final Uint8List fontBytes = fontData.buffer.asUint8List();
      final pdfFont = pw.Font.ttf(fontBytes.buffer.asByteData());

      // PDF 문서 생성
      final pdf = pw.Document();
      final image = pw.MemoryImage(imageBytes);

      // 이미지의 실제 크기 (1240 x 1753)
      const double imageWidth = 1240;
      const double imageHeight = 1753;

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(imageWidth, imageHeight),
          build: (pw.Context context) {
            return pw.Stack(
              children: [
                pw.Center(
                  child: pw.Image(image),
                ),
                pw.Positioned(
                  left: 300 * (imageWidth / 1240), // 픽셀 단위를 포인트 단위로 변환
                  top: 200 * (imageHeight / 1753), // 픽셀 단위를 포인트 단위로 변환
                  // left: 100,
                  // top: 200,
                  child: pw.Text(name, style: pw.TextStyle(font: pdfFont, fontSize: 20)),
                ),
                pw.Positioned(
                  left: 862 * (imageWidth / 1240), // 픽셀 단위를 포인트 단위로 변환
                  top: 176 * (imageHeight / 1753), // 픽셀 단위를 포인트 단위로 변환
                  // left: 100,
                  // top: 200,
                  child: pw.Text(birth, style: pw.TextStyle(font: pdfFont, fontSize: 20)),
                ),
                pw.Positioned(
                  left: 695 * (imageWidth / 1240), // 픽셀 단위를 포인트 단위로 변환
                  top: 1260 * (imageHeight / 1753), // 픽셀 단위를 포인트 단위로 변환
                  // left: 100,
                  // top: 200,
                  child: pw.Text(_textFormFieldValue,
                      style: pw.TextStyle(font: pdfFont, fontSize: 20)),
                ),
              ],
            );
          },
        ),
      );

      // 저장 경로 얻기
      final output = await getTemporaryDirectory();
      final file = File('${output.path}/contract_with_name.pdf');

      // PDF 파일 저장
      await file.writeAsBytes(await pdf.save());

      // 다운로드 완료 알림 (옵션)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF가 다운로드되었습니다: ${file.path}')),
      );
    } catch (e) {
      // 에러 처리
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF 다운로드에 실패했습니다: $e')),
      );
    }
  }

  Future<void> _downloadPdf(BuildContext context) async {
    // 이미지 로드
    final ByteData bytes = await rootBundle.load('assets/images/contracts/test.jpg');
    final Uint8List imageBytes = bytes.buffer.asUint8List();

    // PDF 문서 생성
    final pdf = pw.Document();
    final image = pw.MemoryImage(imageBytes);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Center(
            child: pw.Image(image),
          );
        },
      ),
    );

    // 저장 경로 얻기
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/contract.pdf');

    // PDF 파일 저장
    await file.writeAsBytes(await pdf.save());

    // 다운로드 완료 알림 (옵션)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('PDF가 다운로드되었습니다: ${file.path}')),
    );
  }

  Future<void> _openPdf() async {
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/contract_with_name.pdf');

    if (await file.exists()) {
      OpenFile.open(file.path);
    } else {
      print("PDF 파일이 존재하지 않습니다.");
    }
  }
}
