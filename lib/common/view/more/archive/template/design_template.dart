import 'package:flutter/material.dart';
import 'package:plandar/common/components/info/card_board_grid.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';

class DesignTemplate extends StatelessWidget {
  final List<ArchiveModel> models;
  final void Function(int id, String categoryName) onPress;

  const DesignTemplate({
    super.key,
    required this.onPress,
    required this.models,
  });

  @override
  Widget build(BuildContext context) {
    loggerNoStack.d("DesignTemplate build length :: ${models.length}");
    models.forEach((model) {
      loggerNoStack.d("Model ID: ${model.archiveId}, Title: ${model.title}");
    });
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        itemCount: models.length, // 리스트의 길이로 설정
        shrinkWrap: true, // 부모 스크롤뷰에 맞게 크기 조정
        physics: const NeverScrollableScrollPhysics(), // 내부 스크롤 비활성화
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5, // 한 행에 두 개의 아이템 배치
          crossAxisSpacing: 8.0, // 아이템 간 가로 간격
          mainAxisSpacing: 4.0, // 아이템 간 세로 간격
          childAspectRatio: 3 / 4, // 아이템의 가로 세로 비율
        ),
        itemBuilder: (context, index) {
          final archive = models[index]; // 리스트에서 해당 인덱스의 아이템 가져오기
          loggerNoStack.d("Building item at index $index: ${archive.title}");
          return CardBoardGrid(
            key: ValueKey(archive.archiveId), // 고유 키 부여 (선택 사항)
            title: archive.title, // 실제 데이터 사용
            imgUrl: archive.thumbnailUrl ?? "", // 실제 데이터 사용
            categoryName: archive.categoryName, // 실제 데이터 사용
            id: archive.archiveId, // 실제 데이터 사용
            onPress: onPress, // 외부에서 전달된 onPress 콜백 사용
          );
        },
      ),
    );
  }
}
