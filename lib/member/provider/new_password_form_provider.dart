// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// final newPasswordFormProvider =
//     StateNotifierProvider<NewPasswordFormProvider, NewPasswordFormProvider>((ref) {
//   final authRepository = ref.watch(authRepositoryProvider);
//
//   return NewPasswordFormProvider(authRepository: authRepository);
// });
//
// class NewPasswordFormProvider extends StateNotifier {
//   final AuthRepository _authRepository;
//
//   NewPasswordFormProvider({required AuthRepository authRepository})
//       : _authRepository = authRepository;
//
//   String _newPassword = '';
//   String _confirmPassword = '';
//   String _token = '';
//   bool _isSubmitting = false;
//   bool _isSuccess = false;
//   bool _isFailure = false;
//   String _errorMessage = '';
//
//   String get newPassword => _newPassword;
//   String get confirmPassword => _confirmPassword;
//   String get token => _token;
//   bool get isSubmitting => _isSubmitting;
//   bool get isSuccess => _isSuccess;
//   bool get isFailure => _isFailure;
//   String get errorMessage => _errorMessage;
//
//   void setNewPassword(String value) {
//     _newPassword = value;
//   }
//
//   void setConfirmPassword(String value) {
//     _confirmPassword = value;
//   }
//
//   void setToken(String value) {
//     _token = value;
//   }
//
//   Future<void> submit() async {
//     _isSubmitting = true;
// StateNotifier에서는 notifyListeners()를 호출하지 않아도 됩니다.
// notifyListeners();

// try {
//   await _authRepository.newPassword(
//     newPassword: _newPassword,
//     confirmPassword: _confirmPassword,
//     token: _token,
//   );
//   _isSuccess = true;
// } on Failure catch (f) {
//   _isFailure = true;
//   _errorMessage = f.message;
// }

//     _isSubmitting = false;
//     // notifyListeners();
//   }
// }
