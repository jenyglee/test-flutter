import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/stores/model/stores_certifications_model.dart';

class SelectStore extends StatelessWidget {
  const SelectStore({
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
    return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (BuildContext context, ThemeMode mode, Widget? child) {
          return GestureDetector(
            onTap: () {
              changeRadioValue.call(item.memberStoreId, item.storeName);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: blue500,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: Row(
                children: [
                  Semantics(
                    label: "체크",
                    child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/check_default.svg"),
                  ),
                  Gap(16.0),
                  Text(
                    item.storeName,
                    style: PlandarTextStyles.getTextStyle(PlandarTextStyle.button2, Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  )
                ],
              ),
            ),
          );
        });
  }
}
