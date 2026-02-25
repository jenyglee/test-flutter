import 'package:flutter_riverpod/flutter_riverpod.dart';

// 인증번호 상태를 관리하는 StateNotifier
class AuthNumberNotifier extends StateNotifier<String> {
  AuthNumberNotifier() : super('');

  void setAuthNumber(String authNumber) {
    state = authNumber;
  }

  void updateAuthNumber(String value) {
    state = value;
  }
}

// 인증번호 상태를 관리하는 StateNotifierProvider
final authNumberProvider = StateNotifierProvider<AuthNumberNotifier, String>((ref) {
  return AuthNumberNotifier();
});
