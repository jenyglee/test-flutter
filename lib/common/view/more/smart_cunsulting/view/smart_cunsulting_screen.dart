import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../../../const/languages.dart';

class SmartConsultingScreen extends StatefulWidget {
  SmartConsultingScreen({super.key});
  @override
  State<SmartConsultingScreen> createState() => _SmartConsultingScreenState();
}

class _SmartConsultingScreenState extends State<SmartConsultingScreen> {
  late InAppWebViewController _webViewController;
  String _selectedLangCode = "ko";
  bool _soundEnabled = false;
  final FlutterTts tts = FlutterTts();
  String _webText = ""; // 결과 메시지(콘솔) 저장

  @override
  void initState() {
    super.initState();
    tts.setLanguage("ko-KR");
    tts.setSpeechRate(0.5);

    tts.getVoices.then((voices) {
      print("=== 사용가능한 Voices ===");
      for (var v in voices) {
        print(v);
      }
    });

    tts.setCompletionHandler(() {
      setState(() => _soundEnabled = false);
    });
    tts.setCancelHandler(() {
      setState(() => _soundEnabled = false);
    });
    tts.setErrorHandler((msg) {
      setState(() => _soundEnabled = false);
    });
  }

  Future<void> _speakText(String text) async {
    await tts.setVoice({"name": "ko-KR-Standard-B", "locale": "ko-KR"});
    await tts.speak(text);
  }

  Future<void> _stopTts() async {
    await tts.stop();
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Header(
        type: HeaderType.back_with_cunsulting,
        title: "",
        value: _selectedLangCode,
        onLanguageSelected: (langCode) async {
          String getTtsLocale(String code) {
            switch (code) {
              case "ko":
                return "ko-KR";
              case "ja":
                return "ja-JP";
              case "en":
                return "en-US";
              case "zh-CN":
                return "zh-CN";
              case "zh-TW":
                return "zh-TW";
              default:
                return "ko-KR";
            }
          }

          if (_selectedLangCode != langCode) {
            await _stopTts();
            setState(() => _soundEnabled = false);
          }
          await tts.setLanguage(getTtsLocale(langCode));
          setState(() => _selectedLangCode = langCode);
          final langObj = languages.firstWhere(
            (lang) => lang['code'] == langCode,
            orElse: () => {"code": langCode, "label": langCode},
          );
          final langJson = jsonEncode(langObj);
          _webViewController.evaluateJavascript(
            source: "window.appToWeb($langJson);",
          );
          loggerNoStack.f("🟢 언어 JSON 전달: $langJson");
        },
        disabled: !_soundEnabled,
        onTapHeadPhone: () async {
          if (!_soundEnabled) {
            setState(() => _soundEnabled = true);
            if (_webText.isNotEmpty) {
              await _speakText(_webText);
            }
          } else {
            setState(() => _soundEnabled = false);
            await _stopTts();
          }
        },
        onTap: () => _webViewController.loadUrl(
          urlRequest: URLRequest(url: WebUri('https://beauty-selling.web.app')),
        ),
        onBack: () async {
          await _stopTts();
          context.pop();
        },
      ),
      body: SafeArea(
        child: InAppWebView(
          initialUrlRequest: URLRequest(
            url: WebUri('https://beauty-selling.web.app'),
          ),
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            useShouldOverrideUrlLoading: true,
            mediaPlaybackRequiresUserGesture: false,
            allowsInlineMediaPlayback: true,
            javaScriptCanOpenWindowsAutomatically: true,
            transparentBackground: false,
            underPageBackgroundColor: Colors.white,
          ),
          onWebViewCreated: (controller) {
            _webViewController = controller;
          },
          onConsoleMessage: (controller, consoleMessage) async {
            final msg = consoleMessage.message ?? '';
            loggerNoStack.w('⚡️[WebView Console] ${consoleMessage.messageLevel}: $msg');
            await _stopTts();

            if (msg.startsWith('html :')) {
              // 결과 메시지 추출해서 저장
              final text = msg.replaceFirst('html :', '').trim();
              setState(() {
                _webText = text;
              });
            }
          },
          onLoadStop: (controller, url) async {
            await _stopTts();
            setState(() {
              _soundEnabled = false;
              _webText = "";
            });

            // 웹페이지에 Plandar 사용자 여부 전달
            Future.delayed(const Duration(milliseconds: 250), () {
              loggerNoStack.f("🟢 isPlandarUser(true) 호출");
              controller.evaluateJavascript(source: 'isPlandarUser(true);');
            });
          },
          shouldOverrideUrlLoading: (controller, action) async {
            final uri = action.request.url!;
            if (Platform.isIOS) {
              if (uri.scheme != 'http' && uri.scheme != 'https') {
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
                return NavigationActionPolicy.CANCEL;
              }
              return NavigationActionPolicy.ALLOW;
            } else {
              return NavigationActionPolicy.ALLOW;
            }
          },
        ),
      ),
    );
  }
}
