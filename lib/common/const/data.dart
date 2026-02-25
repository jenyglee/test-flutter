import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const ACCESS_TOKEN_KEY = "ACCESS_TOKEN";
const REFRESH_TOKEN_KEY = "REFRESH_TOKEN";
const AUTO_LOGIN_KEY = "AUTO_LOGIN"; // 자동 로그인 체크
const LOGIN_COMPLETE_KEY = "LOGIN_COMPLETE"; // 로그인이 최종완료 되어있는지
const LOGIN_CHANGE_KEY = "LOGIN_CHANGE"; // 지점 변경 아이콘 노출 여부
const CURRENT_STORE = "CURRENT_STORE"; // 현재 선택된 지점
const ILBAN_CHECKING = "ILBAN_CHECKING"; // 일반오너 채크

const LAST_LOGIN_USERID = "LAST_LOGIN_USERID"; // 유저의 비밀번호
const LAST_LOGIN_USERPW = "LAST_LOGIN_USERPW"; // 유저의 암호

const ZIMUSA_ACCESS_TOKEN_KEY = "ZIMUSA_ACCESS_TOKEN_KEY"; // 유저의 암호

const ZIMUSA_MANAGERID = "ZIMUSA_MANAGERID"; // 지무사 매니저 아이디
const ZIMUSA_MANGERPW = "ZIMUSA_MANGERPW"; // 지무사 매니저 비밀번호

final storage = FlutterSecureStorage();
