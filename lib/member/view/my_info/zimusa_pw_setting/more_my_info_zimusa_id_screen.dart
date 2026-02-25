import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/card_zimusa_id_info.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/my_info/model/zimusa_id_list.dart';
import '../provider/zimusa_provider.dart'; // zimusaProvider import

class MoreMyInfoZimusaIDScreen extends ConsumerStatefulWidget {
  const MoreMyInfoZimusaIDScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<MoreMyInfoZimusaIDScreen> createState() => _MoreMyInfoZimusaIDScreen();
}

class _MoreMyInfoZimusaIDScreen extends ConsumerState<MoreMyInfoZimusaIDScreen> {
  @override
  void initState() {
    super.initState();
    // 화면 뜨자마자 한 번만 호출
    Future.microtask(
      () => ref.read(zimusaIDListProvider.notifier).getIdList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(zimusaIDListProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_info,
        title: "지무사 계정 정보",
        onBack: () => context.pop(),
        infoType: InfoType.zimusa_account,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(37.0),

            // 로딩 상태
            if (state.isLoading) const Center(child: CircularProgressIndicator()),

            // 에러 상태
            if (state.error != null)
              Center(
                child: Text(
                  '오류가 발생했습니다:\n${state.error}',
                  style: TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),

            // 데이터 바인딩
            if (!state.isLoading && state.error == null)
              Expanded(
                child: state.idList == null || state.idList!.isEmpty
                    ? const Center(child: Text('등록된 지무사 계정이 없습니다.'))
                    : ListView.separated(
                        itemCount: state.idList!.length,
                        separatorBuilder: (_, __) => const Gap(16),
                        itemBuilder: (context, i) {
                          final model = state.idList![i];
                          return ZimusaInfoCard(
                            storeValue: model.storeName,
                            idValue: model.id,
                            onPasswordTap: () async {
                              loggerNoStack.w("🟢onPasswordTap :: ${model.id}");
                              model.isSettingPassword
                                  ? context.pushNamed(
                                      zimusaPWSettingRouteName,
                                      queryParameters: {
                                        "zimusaId": model.id,
                                      },
                                    )
                                  : context.pushNamed(
                                      zimusaPWChangeRouteName,
                                      queryParameters: {
                                        "zimusaId": model.id,
                                      },
                                    );
                            },
                          );
                        },
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
