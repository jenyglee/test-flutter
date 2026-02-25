import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/chat_message.dart';
import '../database/chat_database_helper.dart';
import 'package:uuid/uuid.dart';

class ChatResponse {
  final String response;
  final String conversationId;
  final List<String>? sources;

  ChatResponse({
    required this.response,
    required this.conversationId,
    this.sources,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      response: json['response'] as String,
      conversationId: json['conversation_id'] as String,
      sources: (json['sources'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }
}

class ChatService {
  static const String _baseUrl = 'https://plandar-chatbot-x3wuwcfeka-du.a.run.app';
  final ChatDatabaseHelper _dbHelper = ChatDatabaseHelper.instance;
  final http.Client _client = http.Client();
  final Uuid _uuid = Uuid();

  String? _conversationId;

  String get conversationId {
    _conversationId ??= _uuid.v4();
    return _conversationId!;
  }

  // 로컬 데이터베이스에서 모든 메시지 가져오기
  Future<List<ChatMessage>> getAllMessages() async {
    return await _dbHelper.getAllMessages();
  }

  // 메시지를 로컬 데이터베이스에 저장
  Future<ChatMessage> saveMessage(ChatMessage message) async {
    return await _dbHelper.insert(message);
  }

  // 서버 상태 확인
  Future<bool> checkHealth() async {
    try {
      final response = await _client.get(
        Uri.parse('$_baseUrl/health'),
      ).timeout(Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // 메시지 전송 및 응답 받기
  Future<ChatResponse> sendMessage(String message) async {
    try {
      final uri = Uri.parse('$_baseUrl/chat');

      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'message': message,
          'conversation_id': conversationId,
        }),
      ).timeout(Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return ChatResponse.fromJson(data);
      } else {
        throw Exception('Failed to send message: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error sending message: $e');
    }
  }

  // 대화 세션 초기화
  void resetConversation() {
    _conversationId = null;
  }

  // 모든 메시지 삭제
  Future<void> clearAllMessages() async {
    await _dbHelper.deleteAllMessages();
    resetConversation();
  }

  // 특정 메시지 삭제
  Future<void> deleteMessage(String id) async {
    await _dbHelper.deleteMessage(id);
  }

  // 메시지 업데이트
  Future<void> updateMessage(ChatMessage message) async {
    await _dbHelper.update(message);
  }

  void dispose() {
    _client.close();
  }
}