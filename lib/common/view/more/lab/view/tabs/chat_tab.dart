import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:plandar/common/logging/logger.dart';
import '../../model/chat_message.dart';
import '../../service/chat_service.dart';

class ChatTab extends StatefulWidget {
  final String selectedCharacter;
  final Function(String) onCharacterChanged;

  const ChatTab({
    super.key,
    required this.selectedCharacter,
    required this.onCharacterChanged,
  });

  @override
  State<ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends State<ChatTab> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();
  bool _isLoading = false;
  bool _isLoadingMessages = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  @override
  void didUpdateWidget(ChatTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 캐릭터가 변경되었을 때 첫 번째 메시지(웰컴 메시지) 업데이트
    if (oldWidget.selectedCharacter != widget.selectedCharacter && _messages.isNotEmpty) {
      _updateWelcomeMessage();
    }
  }

  Future<void> _updateWelcomeMessage() async {
    try {
      // 첫 번째 메시지가 AI 메시지이고 웰컴 메시지인 경우 업데이트
      if (_messages.isNotEmpty && !_messages[0].isUser) {
        final updatedMessage = ChatMessage(
          id: _messages[0].id,
          text: '안녕하세요! ${widget.selectedCharacter}입니다. 무엇을 도와드릴까요?',
          isUser: false,
          timestamp: _messages[0].timestamp,
        );

        // 메모리와 저장소 모두 업데이트
        setState(() {
          _messages[0] = updatedMessage;
        });

        // DB 업데이트
        await _chatService.updateMessage(updatedMessage);
      }
    } catch (e) {
      loggerNoStack.e('Error updating welcome message: $e');
    }
  }

  Future<void> _loadMessages() async {
    try {
      final messages = await _chatService.getAllMessages();

      if (messages.isEmpty) {
        // 저장된 메시지가 없으면 웰컴 메시지 추가
        final welcomeMessage = ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: '안녕하세요! ${widget.selectedCharacter}입니다. 무엇을 도와드릴까요?',
          isUser: false,
          timestamp: DateTime.now(),
        );
        await _chatService.saveMessage(welcomeMessage);
        setState(() {
          _messages.add(welcomeMessage);
        });
      } else {
        // 저장된 메시지 로드
        setState(() {
          _messages.addAll(messages);
        });
      }
    } catch (e) {
      loggerNoStack.e('Error loading messages: $e');
    } finally {
      setState(() {
        _isLoadingMessages = false;
      });
      _scrollToBottom();
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _chatService.dispose();
    super.dispose();
  }

  void _addMessage(ChatMessage message) {
    setState(() {
      _messages.add(message);
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _handleSubmit(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    await _chatService.saveMessage(userMessage);
    _addMessage(userMessage);
    _textController.clear();

    setState(() {
      _isLoading = true;
    });

    try {
      final chatResponse = await _chatService.sendMessage(text);

      String responseText = chatResponse.response;
      if (chatResponse.sources != null && chatResponse.sources!.isNotEmpty) {
        responseText += '\n\n📚 출처: ${chatResponse.sources!.join(', ')}';
      }

      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: responseText,
        isUser: false,
        timestamp: DateTime.now(),
      );

      await _chatService.saveMessage(aiMessage);
      _addMessage(aiMessage);
    } catch (e) {
      String errorText = '죄송합니다. 오류가 발생했습니다.';

      if (e is TimeoutException) {
        errorText = '서버 응답 시간이 초과되었습니다. 잠시 후 다시 시도해주세요.';
      } else if (e is SocketException) {
        errorText = '네트워크 연결을 확인해주세요.';
      } else if (e.toString().contains('404')) {
        errorText = 'API 엔드포인트를 찾을 수 없습니다.';
      } else if (e.toString().contains('500')) {
        errorText = '서버 오류가 발생했습니다. 잠시 후 다시 시도해주세요.';
      }

      loggerNoStack.e('Chat error: $e');

      final errorMessage = ChatMessage(
        id: _chatService.conversationId +
            '_' +
            DateTime.now().millisecondsSinceEpoch.toString(),
        text: errorText,
        isUser: false,
        timestamp: DateTime.now(),
      );

      await _chatService.saveMessage(errorMessage);
      _addMessage(errorMessage);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildMessage(ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: message.isUser ? Colors.blue[600] : Colors.grey[300],
          borderRadius: BorderRadius.circular(18),
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : Colors.black87,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -2),
            blurRadius: 4,
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: '${widget.selectedCharacter}에게 물어보세요...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: _handleSubmit,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.blue[600],
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.send, color: Colors.white),
              onPressed:
                  _isLoading ? null : () => _handleSubmit(_textController.text),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isLoadingMessages
        ? const Center(child: CircularProgressIndicator())
        : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    return _buildMessage(_messages[index]);
                  },
                ),
              ),
              _buildInputArea(),
            ],
          );
  }
}