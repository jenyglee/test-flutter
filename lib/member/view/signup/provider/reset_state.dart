// lib/utils/reset_state.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/provider/timer_provider.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';

import '../../../../sales/provider/sales_provider.dart';
import 'auth_email_number.dart'; // BtnAuthType 등의 상수 정의

class ResetState {
  /// 전화번호 인증 관련 상태를 초기화합니다.
  static void resetPhoneCertificationState(WidgetRef ref) {
    ref.read(phoneProvider.notifier).state = "";
    ref.read(phoneAuthNumberProvider.notifier).state = "";
    ref.read(isPhoneCertifiedProvider.notifier).state = false;
    ref.read(isEnableInputCertificationPhoneNumberProvider.notifier).state = false;
    ref.read(isSendPhoneProvider.notifier).state = false;
    ref.read(authNumberErrorMessage.notifier).state = "";
    ref.read(btnPhoneCertificationProvider.notifier).state = false;
    ref.read(btnAuthTypeProvider.notifier).state = BtnAuthType.IDLE;
    ref.read(btnConfrimProvider.notifier).state = false;
    ref.read(authEmailNumberProvider.notifier).setAuthNumber("");
    ref.read(phoneProvider.notifier).state = "";
    // 만약 추가 초기화가 필요하다면 여기에 작성합니다.
  }
}
