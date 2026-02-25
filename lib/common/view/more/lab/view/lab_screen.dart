import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/layout/header.dart';
import 'tabs/chat_tab.dart';
import 'tabs/hair_analysis_tab.dart';
import 'tabs/skin_analysis_tab.dart';
import '../service/chat_service.dart';

class LabScreen extends StatefulWidget {
  const LabScreen({super.key});

  @override
  State<LabScreen> createState() => _LabScreenState();
}

class _LabScreenState extends State<LabScreen> {
  int _currentTabIndex = 0;
  final ChatService _chatService = ChatService();
  String _selectedCharacter = '휴이엠 AI';

  @override
  void dispose() {
    _chatService.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) async {
    if (index == 3) {
      // 카메라 탭 클릭 시 카메라 페이지로 이동
      final result = await context.pushNamed('lab-camera');

      // 촬영 완료 후 해당 탭으로 이동
      if (result != null && result is int) {
        setState(() {
          _currentTabIndex = result;
        });
      }
    } else {
      setState(() {
        _currentTabIndex = index;
      });
    }
  }


  void _onCharacterChanged(String character) {
    setState(() {
      _selectedCharacter = character;
    });
  }

  Future<void> _clearChat() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('대화 내역 삭제'),
        content: Text('모든 대화 내역을 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('취소'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('삭제', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _chatService.clearAllMessages();
      // 챗봇 탭을 새로고침하기 위해 상태 업데이트
      setState(() {});
    }
  }

  void _showCharacterSelector() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '캐릭터 선택',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...['휴이엠 AI', '스타일 어드바이저', '뷰티 컨설턴트', '헤어 전문가'].map(
                (character) => ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(character),
                  trailing: _selectedCharacter == character
                      ? const Icon(Icons.check, color: Colors.blue)
                      : null,
                  onTap: () {
                    _onCharacterChanged(character);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    if (_currentTabIndex == 0) {
      // 챗봇 탭: 커스텀 AppBar
      return AppBar(
        backgroundColor: Colors.blue[50],
        elevation: 0,
        foregroundColor: Colors.black87,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Icon(Icons.smart_toy, color: Colors.blue[700]),
            const SizedBox(width: 8),
            Text(
              _selectedCharacter,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: _showCharacterSelector,
            icon: const Icon(Icons.swap_horiz, size: 18),
            label: const Text('변경'),
            style: TextButton.styleFrom(
              foregroundColor: Colors.blue[700],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _clearChat,
            tooltip: '대화 내역 삭제',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.pop(),
            color: Colors.grey[700],
            tooltip: '나가기',
          ),
        ],
      );
    } else if (_currentTabIndex == 3) {
      // 카메라 탭: 뒤로가기 있는 Header
      return Header(
        type: HeaderType.back_with_center_title,
        title: _getTitle(),
        onBack: () => context.pop(),
      );
    } else {
      // 헤어/피부 탭: 뒤로가기 없는 AppBar
      return AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          _getTitle(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.pop(),
            color: Colors.grey[700],
            tooltip: '나가기',
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: IndexedStack(
          index: _currentTabIndex,
          children: [
            ChatTab(
              selectedCharacter: _selectedCharacter,
              onCharacterChanged: _onCharacterChanged,
            ),
            const HairAnalysisTab(),
            const SkinAnalysisTab(),
            // 카메라 탭은 별도 페이지로 이동하므로 placeholder
            const Center(child: Text('카메라')),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        onTap: _onTabChanged,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.grey[600],
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: '챗봇',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.content_cut),
            activeIcon: Icon(Icons.content_cut),
            label: '스타일',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.face_outlined),
            activeIcon: Icon(Icons.face),
            label: '케어',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt_outlined),
            activeIcon: Icon(Icons.camera_alt),
            label: '카메라',
          ),
        ],
      ),
    );
  }

  String _getTitle() {
    switch (_currentTabIndex) {
      case 0:
        return '휴이엠 AI';
      case 1:
        return '스타일 분석';
      case 2:
        return '두피 & 모발 분석';
      case 3:
        return '카메라';
      default:
        return '실험실';
    }
  }
}