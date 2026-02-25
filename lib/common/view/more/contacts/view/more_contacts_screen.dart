import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/contacts/provider/contacts_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:plandar/common/layout/header.dart';

class MoreContactsScreen extends ConsumerStatefulWidget {
  const MoreContactsScreen({super.key});

  @override
  ConsumerState<MoreContactsScreen> createState() => _MoreContactsScreenState();
}

class _MoreContactsScreenState extends ConsumerState<MoreContactsScreen> {
  @override
  void initState() {
    super.initState();
  }

  void _onCall(String phoneNumber, BuildContext context) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("전화 걸기에 실패했습니다.")),
      );
    }
  }

  void _onSms(String phoneNumber, BuildContext context) async {
    final Uri launchUri = Uri(scheme: 'sms', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("문자 보내기에 실패했습니다.")),
      );
    }
  }

  void _onEmail(String email, BuildContext context) async {
    final Uri mailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(mailUri)) {
      await launchUrl(mailUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("메일 앱을 실행할 수 없습니다.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactsAsync = ref.watch(contactsProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "부서별 연락처",
        onBack: () async => context.pop(),
      ),
      body: contactsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => const Center(child: Text('연락처를 불러오지 못했습니다.')),
        data: (contactsList) {
          final contacts = contactsList ?? [];
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            itemCount: contacts.length,
            separatorBuilder: (_, __) => Gap(16),
            itemBuilder: (context, idx) {
              final c = contacts[idx];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                decoration: BoxDecoration(
                  color: backColor2,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    // Title & time (left)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.title,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head2, white),
                          ),
                          const Gap(4),
                          Text(
                            c.contents,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey300),
                          ),
                        ],
                      ),
                    ),
                    // Action icons (right)
                    if (c.departmentInquiryType == 'PHONE_NUMBER') ...[
                      IconButton(
                        iconSize: 24,
                        icon: const Icon(Icons.phone_outlined, color: Color(0xFF3587F2)),
                        onPressed: () => _onCall(c.target, context),
                        tooltip: "전화걸기 아이콘 버튼: ${c.target}",
                      ),
                      IconButton(
                        iconSize: 24,
                        icon: const Icon(Icons.sms_outlined, color: Color(0xFF3587F2)),
                        onPressed: () => _onSms(c.target, context),
                        tooltip: "문자보내기 아이콘 버튼: ${c.target}",
                      ),
                    ] else if (c.departmentInquiryType == 'EMAIL') ...[
                      IconButton(
                        iconSize: 24,
                        icon: const Icon(Icons.mail_outline, color: Color(0xFF3587F2)),
                        onPressed: () => _onEmail(c.target, context),
                        tooltip: "이메일보내기 아이콘 버튼: ${c.target}",
                      ),
                    ]
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
