import 'package:app_settings/app_settings.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_switch.dart';
import 'package:plandar/common/components/info/divide_title.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/model/push_setting_model.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/permission_utils.dart';

final emailProvider = StateProvider<bool>((ref) => false);
final smsProvider = StateProvider<bool>((ref) => false);
final pushProvider = StateProvider<bool>((ref) => false);

class MoreNotificationsScreen extends ConsumerStatefulWidget {
  const MoreNotificationsScreen({super.key});

  @override
  ConsumerState<MoreNotificationsScreen> createState() => _MoreNotificationsScreenState();
}

class _MoreNotificationsScreenState extends ConsumerState<MoreNotificationsScreen> {
  final dio = Dio();

  late Future<PushSettingModel?> future;
  late bool email = ref.watch(emailProvider);
  late bool sms = ref.watch(smsProvider);
  late bool push = ref.watch(pushProvider);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("여기 데이터 뭔데");
    setState(() {
      future = getPushSetting();
    });
  }

  Future<PushSettingModel> getPushSetting() async {
    print("여긴 오나");
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    dio.interceptors.add(CustomInterceptor(storage: storage));
    try {
      final response = await repository.getPushSetting();
      print(response);
      print(response.data);

      ref.read(emailProvider.notifier).state = response.data?.isEmailPush ?? false;
      ref.read(smsProvider.notifier).state = response.data?.isSmsPush ?? false;
      ref.read(pushProvider.notifier).state = response.data?.isAppPush ?? false;
      return response.data!;
    } on DioException catch (e) {
      print("푸시 설정 조회 에러 ${e.response!.data["message"]}");
      print("푸시 설정 조회 에러 ${e.response!.data["code"]}");
      return PushSettingModel(
        isEmailPush: false,
        isSmsPush: false,
        isAppPush: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final emailOnOffValue = ref.watch(emailProvider);
    final smsOnOffValue = ref.watch(smsProvider);
    final pushOnOffValue = ref.watch(pushProvider);

    void onChangeEmail(bool bool) async {
      ref.read(emailProvider.notifier).state = bool;
      // final response = await repository.print("이메일 : $bool");
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        final response = await repository.setAdSetting(isAd: bool);
        print("response.data : ${response.code}");
        if (response.code == "S200") {
          print("광고 메일 완료");
        }
      } on DioException catch (e) {
        print("MBTI 수정 에러 ${e.response!.data["message"]}");
      }
    }

    void onChangeSms(bool bool) async {
      ref.read(smsProvider.notifier).state = bool;

      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        final response = await repository.setSmsSetting(isSms: bool);
        print("response.data : ${response.code}");
        if (response.code == "S200") {
          print("SMS 셋팅 완료");
        }
      } on DioException catch (e) {
        print("MBTI 수정 에러 ${e.response!.data["message"]}");
      }

      print("SMS : $bool");
    }

    void onChangePush(bool bool) async {
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      // TODO :
      //  1. bool = true일 때
      if (bool == true) {
        //  2. 핸드폰 설정에서 플랜더 앱 알림이 꺼져있는지를 체크하고,
        print("알림권한 확인");
        final isPermission = await PermissionUtils.permissionNotificationCheck();
        if (isPermission == false) {
          print("알림권한 없음");
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return PopupBasic(
                    title: "알림 권한 허용",
                    content: "플랜더에서 경고, 사운드 및 알림에 접근할 수\n있도록 허용되어 있어야 합니다.",
                    buttonTextFirst: "예",
                    onPressFirst: () {
                      onChangePush(false);
                      Navigator.pop(context);
                      AppSettings.openAppSettings(type: AppSettingsType.notification);
                    });
              });
        } else {
          try {
            final response = await repository.setPushSetting(isPush: bool);
            print("response.data : ${response.code}");
            if (response.code == "S200") {
              print("PUSH 셋팅 완료");
            }
          } on DioException catch (e) {
            print("PUSH 발송 에러 ${e.response!.data["message"]}");
          }
          ref.read(pushProvider.notifier).state = bool;
        }
        //  3. 꺼져있다면 아래 팝업 노출
        print("PUSH : $bool");

        //4. 켜져있다면 PUSH 값 변경
      } else {
        // 5. 끄는건 자유
        try {
          final response = await repository.setPushSetting(isPush: bool);
          print("response.data : ${response.code}");
          if (response.code == "S200") {
            print("PUSH 셋팅 완료");
          }
        } on DioException catch (e) {
          print("PUSH 발송 에러 ${e.response!.data["message"]}");
        }
        ref.read(pushProvider.notifier).state = bool;
      }
    }

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "알림설정",
        onBack: () async {
          context.pop();
        },
      ),
      body: Column(
        children: [
          Gap(5.0),
          DivideTitle(content: "PUSH 설정 및 마케팅 수신 동의"),
          Gap(13.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "새로운 업데이트 소식 및"
                  "\n다양한 이벤트 · 혜택을 알려드릴게요.",
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey400),
                ),
                Gap(20.0),
                _SwitchComp(label: "이메일", isOnOff: emailOnOffValue, onChange: onChangeEmail),
                _SwitchComp(label: "SMS", isOnOff: smsOnOffValue, onChange: onChangeSms),
                _SwitchComp(label: "PUSH", isOnOff: pushOnOffValue, onChange: onChangePush),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchComp extends StatelessWidget {
  final String label;
  final bool isOnOff;
  final void Function(bool bool) onChange;

  const _SwitchComp({
    super.key,
    required this.isOnOff,
    required this.label,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body3),
        ),
        ButtonSwitch(
          isOnoff: isOnOff,
          onPress: onChange,
        ),
      ],
    );
  }
}
