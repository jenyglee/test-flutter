import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/components/button/radio_custom.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/stores/model/stores_certifications_model.dart';

class RadioStore extends StatelessWidget {
  const RadioStore({
    super.key,
    required this.item,
    required this.isSelected,
    required this.changeRadioValue,
  });

  final StoresCertificationsModel item;
  final bool isSelected;
  final Function(int id, String storeName) changeRadioValue;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        changeRadioValue.call(item.memberStoreId, item.storeName);
      },
      child: Container(
        color: Colors.transparent,
        child: Row(
          children: [
            RadioCustom(
              id: item.memberStoreId,
              label: "",
              onSelect: (id) {
                changeRadioValue.call(id, item.storeName);
              },
              selected: isSelected,
            ),
            Gap(4.0),
            Text(
              item.storeName,
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.button2, grey300),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            )
          ],
        ),
      ),
    );
  }
}
