import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/view/more/contacts/model/contacts_model.dart';
import 'package:plandar/common/view/more/contacts/repository/contacts_repository.dart';
import 'package:plandar/config/baseurl.dart';

final contactsRepositoryProvider = Provider<ContactsRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ContactsRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

final contactsProvider =
    AsyncNotifierProvider<ContactsNotifier, List<ContactsModel>?>(ContactsNotifier.new);

class ContactsNotifier extends AsyncNotifier<List<ContactsModel>?> {
  // 최초 1회: 자동 호출 (ref.watch 할 때)
  @override
  FutureOr<List<ContactsModel>?> build() async {
    debugPrint('🔥🔥 ContactsNotifier build() called');
    final repo = ref.read(contactsRepositoryProvider);
    final res = await repo.getContacts(page: 0);
    return res.data?.contents;
  }

  // 명시적으로 새로고침할 때만 사용!
  Future<void> refreshContacts() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(contactsRepositoryProvider);
      final res = await repo.getContacts(page: 0);
      return res.data?.contents;
    });
  }
}
