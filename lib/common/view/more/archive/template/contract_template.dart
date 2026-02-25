import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/card_board.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/view/more/archive/model/archive_model.dart';
import 'package:plandar/notice/model/notice_list_model.dart';

import '../../../../components/info/card_board_archive.dart';

class ContractTemplate extends StatelessWidget {
  final ArchiveModel model;
  final void Function(int id, String categoryName) onPress;

  const ContractTemplate({
    super.key,
    required this.model,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return CardBoardArchive.fromModel(
      model: model,
      onPress: onPress,
    );
  }
}
