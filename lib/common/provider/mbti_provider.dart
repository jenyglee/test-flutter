import 'package:flutter_riverpod/flutter_riverpod.dart';

class MbtiStateNotifier extends StateNotifier<String> {
  MbtiStateNotifier() : super("false");

  void setMbti(String newMbti) {
    state = newMbti;
  }
}

final statusMbtiProvider = StateNotifierProvider<MbtiStateNotifier, String>(
  (ref) => MbtiStateNotifier(),
);
