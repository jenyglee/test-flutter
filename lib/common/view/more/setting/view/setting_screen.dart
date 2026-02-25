import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_area.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/splash/provider/app_version_provider.dart';
import 'package:plandar/splash/provider/more_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';



class SettingScreen extends ConsumerStatefulWidget {
  SettingScreen({super.key});

  @override
  ConsumerState<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends ConsumerState<SettingScreen> {
  String _version = '';
  String? brandType;
  String? applyWatingcount = '0';

  @override
  void initState() {
    super.initState();
    _loadVersionInfo();
    _initPackageInfo();

    Future.delayed(Duration.zero, () {
      ref.refresh(brandListProvider);
      _userBrandType();
    });
  }

  Future<void> _loadVersionInfo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _version = prefs.getString('appVersion') ?? '';
    });
  }

  Future<void> _userBrandType() async {
    final brandType = await ref.read(moreProvider.notifier).getMyBrandType();
    final applyWatingcount = await ref.read(moreProvider.notifier).getApplyHistoryCount();
    setState(() {
      this.brandType = brandType;
      this.applyWatingcount = applyWatingcount;
    });
  }

  Future<void> _initPackageInfo() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('appVersion', _version);
  }

  Future<void> _showPasswordDialog() async {
    final TextEditingController passwordController = TextEditingController();

    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('실험실 접근'),
          content: TextField(
            controller: passwordController,
            keyboardType: TextInputType.number,
            obscureText: true,
            decoration: InputDecoration(
              hintText: '비밀번호를 입력하세요',
              border: OutlineInputBorder(),
            ),
            maxLength: 4,
          ),
          actions: <Widget>[
            TextButton(
              child: Text('취소'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('확인'),
              onPressed: () {
                if (passwordController.text == '7979') {
                  Navigator.of(context).pop();
                  context.pushNamed(moreLabRouteName);
                } else {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('비밀번호가 올바르지 않습니다.')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appVersion = ref.watch(appVersionProvider);
    // 구독: 브랜드 리스트 데이터를 가져옴
    final brandListAsync = ref.watch(brandListProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "설정",
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: CustomThemeMode.themeMode,
          builder: (BuildContext context, ThemeMode mode, Widget? child) {
            return Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      ButtonArea(
                        isLeftIcon: true,
                        iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/my_info.svg',
                        semanticLabel: '내 정보',
                        title: "내 정보",
                        onPress: () {
                          context.pushNamed(moreMyInfoRouteName);
                        },
                      ),
                      ButtonArea(
                        isLeftIcon: true,
                        iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/my_store.svg',
                        semanticLabel: '내 매장',
                        title: "내 매장",
                        onPress: () {
                          context.pushNamed(moreMyStoreRouteName);
                        },
                      ),

                      ButtonArea(
                        isLeftIcon: true,
                        iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/notify_set.svg',
                        semanticLabel: '알림 설정',
                        title: "알림 설정",
                        onPress: () {
                          context.pushNamed(moreNotificationsRouteName);
                        },
                      ),
                      ButtonArea(
                        isLeftIcon: true,
                        iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/terms.svg',
                        semanticLabel: '이용약관',
                        title: "이용약관 보기",
                        onPress: () {
                          context.pushNamed(moreTermsRouteName);
                        },
                      ),
                      ButtonArea(
                        isLeftIcon: true,
                        iconAsset:
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/version.svg',
                        semanticLabel: '버전 정보',
                        title: "버전 정보 $_version",
                        btnClick: () {
                          loggerNoStack.i('현재 값의 버전상태');
                          TargetPlatform.iOS == Theme.of(context).platform
                              ? _launchURL(
                              'https://apps.apple.com/kr/app/%ED%94%8C%EB%9E%9C%EB%8D%94%EC%98%A4%EB%84%88/id6478004914')
                              : _launchURL(
                              'https://play.google.com/store/apps/details?id=kr.co.huuimcm.plandarowner.plandar');
                        },
                        btnUpdate: appVersion,
                        onPress: () {},
                      ),
                      SizedBox(height: 60),
                    ],
                  ),
                ),
                Positioned(
                  right: 16,
                  bottom: 16,
                  child: TextButton(
                    onPressed: _showPasswordDialog,
                    child: Text(
                      '실험실',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

void _launchURL(String url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}
