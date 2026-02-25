import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/input/input_select.dart';
import 'package:plandar/common/const/StaticData.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/input_select_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/apply_history/view/apply_history_row.dart';
import 'package:plandar/common/view/more/apply_history/provider/apply_history_provider.dart'; // Provider 경로 확인

class ApplyHistoryScreen extends ConsumerStatefulWidget {
  const ApplyHistoryScreen({super.key});

  @override
  ConsumerState<ApplyHistoryScreen> createState() => _ApplyHistoryScreenState();
}

class _ApplyHistoryScreenState extends ConsumerState<ApplyHistoryScreen> {
  String? selectedEnquiry;
  final ScrollController _scrollController = ScrollController();
  bool _isInitialLoadComplete = false; // 초기 로딩 완료 여부

  @override
  void initState() {
    super.initState();
    // 초기 데이터 로드
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchApplyHistories(); // Await the initial fetch
      setState(() {
        _isInitialLoadComplete = true; // 초기 로딩 완료
      });
    });

    // 무한 스크롤을 위한 리스너 추가
    _scrollController.addListener(() {
      if (!_isInitialLoadComplete) return; // 초기 로딩이 완료되지 않으면 리스너 동작하지 않음

      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
          !ref.read(applyHistoryProvider).isLoading &&
          !ref.read(applyHistoryProvider).last) {
        final applicationType =
            selectedEnquiry != null ? StaticData.applyHistory[selectedEnquiry!] ?? "ALL" : "ALL";
        ref.read(applyHistoryProvider.notifier).loadMore(
              applicationType: applicationType,
            );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchApplyHistories() async {
    final applicationType = selectedEnquiry != null
        ? StaticData.applyHistory[selectedEnquiry!] ?? "ALL"
        : "ALL"; // 'ALL'은 전체를 의미하는 값으로 설정
    await ref.read(applyHistoryProvider.notifier).refresh(
          applicationType: applicationType,
        );
  }

  @override
  Widget build(BuildContext context) {
    final applyHistoryState = ref.watch(applyHistoryProvider);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "간편 서비스 신청 내역",
        onBack: () async {
          context.pop('success');
        },
      ),
      body: Column(
        children: [
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "신청유형",
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.body1,
                    white,
                  ),
                ),
                const Gap(5),
                InputSelect(
                  type: InputSelectType.contain,
                  selectList:
                      StaticData.applyHistory.keys.map((key) => InputSelectModel(key)).toList(),
                  hintText: "전체",
                  hintTextColor: white,
                  value: selectedEnquiry,
                  popUpTitle: "신청 유형을 선택하세요.",
                  onPress: (String value) {
                    setState(() {
                      selectedEnquiry = value;
                    });
                    _fetchApplyHistories(); // 필터 변경 시 데이터 다시 로드
                  },
                ),
                const Gap(10),
              ],
            ),
          ),
          // Expanded로 ListView를 감싸 부모 Column 내에서 적절한 공간을 차지하도록 함
          Expanded(
            child: _buildApplyHistory(applyHistoryState),
          ),
        ],
      ),
    );
  }

  Widget _buildApplyHistory(ApplyHistoryListState state) {
    if (state.isLoading && state.applyHistories.isEmpty) {
      // 초기 로딩 상태
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.error != null && state.applyHistories.isEmpty) {
      // 에러 상태
      return Center(
        child: Text(
          "오류가 발생했습니다: ${state.error}",
          style: TextStyle(
            color: Colors.red,
            fontSize: 14,
          ),
        ),
      );
    }

    // API에서 받아온 데이터만 표시
    return ListView.separated(
      controller: _scrollController,
      itemCount: state.applyHistories.length + (state.last ? 0 : 1),
      separatorBuilder: (context, index) => Divider(
        color: grey600, // 구분선 색상
        thickness: 0.3, // 구분선 두께
        indent: 15, // 왼쪽 여백
        endIndent: 15, // 오른쪽 여백
      ),
      itemBuilder: (context, index) {
        // 실제 데이터 표시
        if (index < state.applyHistories.length) {
          final applyHistory = state.applyHistories[index];
          return InkWell(
            splashColor: Colors.transparent, // 번짐 효과 제거
            highlightColor: Colors.transparent, // 강조 효과 제거
            onTap: () async {
              // 로그에 applicationType과 id를 출력
              debugPrint(
                "Application Type: ${applyHistory.applicationType}, ID: ${applyHistory.id}",
              );
              _moveToDetailScreen(
                id: applyHistory.id,
                applicationType: applyHistory.applicationType,
                status: applyHistory.status,
                date: applyHistory.date, // date 파라미터 추가
              );
            },
            child: ApplyHistoryRow(
              date: applyHistory.date,
              title: applyHistory.name, // 'name'이 맞는지 확인
              status: applyHistory.status,
            ),
          );
        } else {
          // 추가 데이터를 로드 중일 때 로딩 인디케이터 표시
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }

  // 날짜 기준으로 분기 처리하는 헬퍼 메서드
  bool _isAfterDecember25_2025(String dateStr) {
    try {
      // dateStr 형식: "2025.12.26" 또는 "2025-12-26" 등
      final date = DateTime.parse(dateStr.replaceAll('.', '-'));
      final cutoffDate = DateTime(2025, 12, 25);
      return date.isAfter(cutoffDate);
    } catch (e) {
      loggerNoStack.e("날짜 파싱 에러: $e");
      return false; // 파싱 실패 시 기본적으로 false (기존 화면으로)
    }
  }

  Future<void> _moveToDetailScreen({
    required int id,
    required String applicationType,
    required String status,
    required String date, // date 파라미터 추가
  }) async {
    switch (applicationType) {
      // (LO) 탑 트렌드 세터 신청 히스토리
      case "TOP_DESIGNER_PROMOTION":
        loggerNoStack.i("탑 트렌드 세터 신청 히스토리\n ID: $id, Status: $status, Date: $date");

        // 날짜 기준으로 분기
        final isNewVersion = _isAfterDecember25_2025(date);
        final routeName = isNewVersion
            ? applyTopDesignerHistory2RouteName
            : applyTopDesignerHistoryRouteName;

        loggerNoStack.i("라우트 선택: ${isNewVersion ? '신규 화면' : '기존 화면'}");

        final result = await context.pushNamed(routeName, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("탑 트렌드 세터 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      // (H) 직책 승급 신청 히스토리
      case "POSITION_PROMOTION":
        loggerNoStack.i("(H) 직책 승급 신청 히스토리\n ID: $id, Status: $status, Date: $date");

        // 날짜 기준으로 분기
        final isNewVersion = _isAfterDecember25_2025(date);
        final routeName = isNewVersion
            ? applyPositionChangeHistory2
            : applyPositionChangeHistory;

        loggerNoStack.i("라우트 선택: ${isNewVersion ? '신규 화면' : '기존 화면'}");

        final result = await context.pushNamed(routeName, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("(H) 직책 승급 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      // 스토어 방문 신청 히스토리
      case "STORE_VISIT":
        loggerNoStack.i("스토어 방문 신청 히스토리\n ID: $id, Status: $status");
        final result = await context.pushNamed(storeVisitHistory, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("스토어 방문 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      // 울트라팜 정산 신청 히스토리
      case "ULTRA_FARM_ADJUSTMENT":
        loggerNoStack.i("울트라팜 정산 신청 히스토리\n ID: $id, Status: $status");
        final result = await context.pushNamed(applyUltraFarmHistory, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("울트라팜 정산 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      // 리조트 이용 신청 히스토리
      case "RESORT_BENEFIT":
        loggerNoStack.i("리조트 이용 신청 히스토리\n ID: $id, Status: $status");
        final result = await context.pushNamed(applyResortHistory, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("리조트 이용 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      // 컴백 수당 신청 히스토리
      case "COMEBACK_ALLOWANCE":
        loggerNoStack.i("컴백 수당 신청 히스토리\n ID: $id, Status: $status");
        final result = await context.pushNamed(comebackAllowanceHistory, queryParameters: {
          "id": "$id",
          "status": status,
        });
        loggerNoStack.i("컴백 수당 신청 히스토리 이동 결과: $result");
        if (result == 'cancel') {
          // 'cancel'이 반환되면 데이터를 다시 불러오기
          _fetchApplyHistories();
        }
        break;
      default:
        loggerNoStack.w("히스토리 상세 이동 에러발생");
        loggerNoStack.e("Unknown application type: $applicationType");
    }
  }
}
