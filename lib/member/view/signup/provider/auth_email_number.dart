import 'package:flutter_riverpod/flutter_riverpod.dart';

// 인증번호 상태를 관리하는 StateNotifier
class AuthEmailNumberNotifier extends StateNotifier<String> {
  AuthEmailNumberNotifier() : super('');

  void setAuthNumber(String authNumber) {
    state = authNumber;
  }

  void updateAuthNumber(String value) {
    state = value;
  }
}

// 인증번호 상태를 관리하는 StateNotifierProvider
final authEmailNumberProvider = StateNotifierProvider<AuthEmailNumberNotifier, String>((ref) {
  return AuthEmailNumberNotifier();
});
