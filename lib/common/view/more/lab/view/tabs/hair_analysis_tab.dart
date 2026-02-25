import 'package:flutter/material.dart';

class HairAnalysisTab extends StatelessWidget {
  const HairAnalysisTab({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: 실제 데이터로 교체
    final mockAnalyses = List.generate(
      3,
      (index) => {
        'id': index,
        'date': DateTime.now().subtract(Duration(days: index)),
        'images': {
          'front': 'assets/images/placeholder.png',
          'right': 'assets/images/placeholder.png',
          'left': 'assets/images/placeholder.png',
          'back': 'assets/images/placeholder.png',
          'top': 'assets/images/placeholder.png',
        },
        'isGenerating': index == 0, // 첫 번째는 생성 중
      },
    );

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: mockAnalyses.length,
      itemBuilder: (context, index) {
        final analysis = mockAnalyses[index];
        final isGenerating = analysis['isGenerating'] as bool;

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.content_cut, color: Colors.blue[700]),
                    const SizedBox(width: 8),
                    Text(
                      '헤어스타일 분석 #${(analysis['id'] as int) + 1}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _formatDate(analysis['date'] as DateTime),
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (isGenerating)
                  Container(
                    padding: const EdgeInsets.all(32),
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          'AI가 헤어스타일을 분석하고 있습니다...',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Column(
                    children: [
                      _buildImageGrid(analysis['images'] as Map<String, String>),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () {
                          // TODO: 상세보기 구현
                        },
                        icon: const Icon(Icons.remove_red_eye),
                        label: const Text('상세보기'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageGrid(Map<String, String> images) {
    final imageLabels = {
      'front': '정면',
      'right': '오른쪽',
      'left': '왼쪽',
      'back': '뒷모습',
      'top': '윗모습',
    };

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        final key = images.keys.elementAt(index);
        final label = imageLabels[key]!;

        return Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    Icons.image,
                    size: 40,
                    color: Colors.grey[400],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }
}