import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

class StaticData {
  static const List<String> bankList = [
    "국민은행",
    "카카오뱅크",
    "신한은행",
    "농협",
    "토스뱅크",
    "지역농축협",
    "하나은행",
    "우리은행",
    "기업은행",
    "케이뱅크",
    "새마을금고",
    "우체국",
    "신협중앙회",
    "SC제일은행",
    "대구은행",
    "부산은행",
    "경남은행",
    "광주은행",
    "전북은행",
    "수협중앙회",
    "씨티은행",
    "제주은행",
    "산업은행",
  ];
  static const List<String> mbtiList = [
    "ISTJ",
    "ISFJ",
    "INFJ",
    "INTJ",
    "ISTP",
    "ISFP",
    "INFP",
    "INTP",
    "ESTP",
    "ESFP",
    "ENFP",
    "ENTP",
    "ESTJ",
    "ESFJ",
    "ENFJ",
    "ENTJ",
    "선택안함",
  ];

  static const List<String> enquiryList = [
    "가맹 관리", // "FRANCHISE_MANAGEMENT"
    "양도 양수", //  "TRANSFER",
    "신규 출점", // "NEW_STORE_OPENING"
    "상권 분석", //  "COMMERCIAL_AREA_ANALYSIS",
    "지점 관리", //  "BRANCH_MANAGEMENT",
    "매뉴얼", //   "MANUAL",
    "디자이너", //   "DESIGNER",
    "기타 문의" //   "OTHER_INQUIRIES"
  ];

  // 한글 문의 유형을 영어 코드로 매핑하는 Map
  static const Map<String, String> enquiryTypeMap = {
    "가맹 관리": "FRANCHISE_MANAGEMENT",
    "양도 양수": "TRANSFER",
    "신규 출점": "NEW_STORE_OPENING",
    "상권 분석": "COMMERCIAL_AREA_ANALYSIS",
    "지점 관리": "BRANCH_MANAGEMENT",
    "매뉴얼": "MANUAL",
    "디자이너": "DESIGNER",
    "기타 문의": "OTHER_INQUIRIES",
  };

  // 영어 문의 유형을 한글로 매핑하는 역방향 Map
  static final Map<String, String> enquiryTypeReverseMap = {
    for (var entry in enquiryTypeMap.entries) entry.value: entry.key
  };

  static const List<String> enquiryPositionChange = [
    "디테일리프트", // "DETAIL_LIFT"
    "심플러", //  "SIMPLER",
    "콘스템", // "CONSTEM"
  ];

  // 가격표 타입을 영어 코드로 매핑하는 Map
  static const Map<String, String> priceTableTypeMap = {
    "디테일리프트": "DETAIL_LIFT",
    "심플러": "SIMPLER",
    "콘스템": "CONSTEM",
  };

// 한글 문의 유형을 영어 코드로 매핑하는 Map
  static const Map<String, String> enquiryPositionChangeMap = {
    "헤어 큐레이터\n(경력 2년 미만, 초급 및 카이키키)": "A_DESIGNER", // "FRANCHISE_MANAGEMENT"
    "탑 큐레이터\n(경력 2년 이상)": "B_DESIGNER", //  "TRANSFER",
    "실장": "C_TYPE", // "NEW_STORE_OPENING"
    "점장": "D_TYPE", //  "COMMERCIAL_AREA_ANALYSIS",
    "부원장\n(지분투자자)": "E_TYPE", //  "BRANCH_MANAGEMENT",
    "원장": "F_TYPE"
  };

  // 한글 문의 유형을 영어 코드로 매핑하는 Map
  static const Map<String, String> enquiryPositionChangeHistoryMap = {
    "헤어 큐레이터": "A_DESIGNER", // "FRANCHISE_MANAGEMENT"
    "탑 큐레이터": "B_DESIGNER", //  "TRANSFER",
    "실장": "C_TYPE", // "NEW_STORE_OPENING"
    "점장": "D_TYPE", //  "COMMERCIAL_AREA_ANALYSIS",
    "부원장": "E_TYPE", //  "BRANCH_MANAGEMENT",
    "원장": "F_TYPE"
  };

  // 영어 -> 한글 맵 (역방향)
  static final Map<String, String> enquiryPositionChangeReverseMap = {
    for (var entry in enquiryPositionChangeHistoryMap.entries) entry.value: entry.key
  };

  static const List<String> enquiryResortHanwhaList = [
    "거제",
    "경주",
    "대천 파로스",
    "백암온천",
    "산정호수 안시",
    "싸이판 월드리조트",
    "설악 쏘라노",
    "양평",
    "여수벨메르",
    "용인",
    "제주",
    "해운대 티볼리",
    "휘닉스파크",
  ];

  static const List<String> enquiryResortDaeMyeongList = [
    "델피노",
    "비발디파크",
    "소노문 단양",
    "소노벨 경주",
    "소노벨 변산",
    "소노벨 제주",
    "소노벨 천안",
    "소노벨 청송",
    "소노캄 거제",
    "소노캄 고양",
    "소노캄 여수",
    "소노캄 제주",
    "소노휴 양평",
    "솔비치 양양",
    "솔비치 삼척",
    "솔비치 진도",
  ];

  // 한글 문의 유형을 영어 코드로 매핑하는 Map
  static const Map<String, String> applyHistory = {
    "전체": "ALL", // "ALL"
    "매장 방문 요청": "STORE_VISIT", // "NEW_STORE_OPENING"
    "로이드밤 타이틀 신청": "TOP_DESIGNER_PROMOTION", // "FRANCHISE_MANAGEMENT"
    "휴이엠 타이틀 신청": "POSITION_PROMOTION", //  "TRANSFER",
    "리조트 이용 혜택 신청": "RESORT_BENEFIT", //  "BRANCH_MANAGEMENT",
    "컴백 수당 신청": "COMEBACK_ALLOWANCE",
  };

  static Map<String, Color> statusMap = {
    "승인 대기": grey300,
    "신청 취소": grey600,
    "유선 안내": green500,
    "승인 완료": blue500,
    "방문 확정": blue500,
    "방문 완료": indigoa800,
    "승인 불가": pink300,
    "방문 보류": pink300,
  };
}
