import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/model/card_address_model.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/stores/model/stores_search_model.dart';

class CardAddress extends StatelessWidget {
  final StoresSearchModel value;
  final void Function(int id) onSelect;
  final bool selected;
  final bool disabled;

  const CardAddress({
    super.key,
    required this.value,
    required this.onSelect,
    required this.selected,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!disabled) {
          onSelect.call(value.storeId);
        }
      },
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(15.0),
            Row(
              mainAxisSize: MainAxisSize.min, // Row의 크기를 내부 위젯에 맞춤
              children: [
                Text(
                  value.name,
                  style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.head2,
                    disabled ? grey600 : (selected ? blue500 : white),
                  ),
                ),
                // disabled가 true일 때만 "승인대기" 표시
                if (disabled) ...[
                  SizedBox(width: 8.0), // 텍스트 간 간격
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: grey400, // 배경 색상 (원하는 색상으로 변경)
                      borderRadius: BorderRadius.circular(14.0), // 둥근 테두리
                    ),
                    child: Text(
                      '승인대기',
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body7,
                        backColor2, // 텍스트 색상
                      ),
                    ),
                  ),
                ],
              ],
            ),
            Gap(2.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: 30.0,
                    child: Text(
                      "주소",
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body4,
                        disabled ? grey600 : (selected ? blue500 : white),
                      ),
                    )),
                Expanded(
                  child: Text(
                    value.address,
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body4,
                      disabled ? grey600 : (selected ? blue500 : white),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Gap(15.0),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// class CardAddress extends ConsumerWidget {
//   final CardAddressModel value;
//   final void Function(String id, bool selected) onPress;
//   final bool disabled;
//
//   const CardAddress({
//     super.key,
//     required this.value,
//     required this.onPress,
//     this.disabled = false,
//   });
//
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Riverpod의 Provider를 통해 선택된 주소 목록을 가져옵니다.
//     final selectedList = ref.watch(selectedAddressProvider);
//
//     // 현재 주소가 선택된 주소 목록에 있는지 확인합니다.
//     final isSelected = selectedList.contains(value.id);
//
//     return GestureDetector(
//       onTap: () {
//         if (!disabled) {
//           // 선택 상태를 토글합니다.
//           onPress.call(value.id, !isSelected);
//         }
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("로이드밤 간석역점",
//               style: TextStyle(
//                   color: disabled
//                       ? grey600
//                       : (isSelected ? blue500 : Colors.white),
//                   fontSize: 15.0,
//                   fontWeight: FontWeight.w600)),
//           Gap(2.0),
//           Row(
//             children: [
//               Container(
//                   width: 30.0,
//                   child: Text(
//                     "주소",
//                     style: TextStyle(
//                         color: disabled
//                             ? grey600
//                             : (isSelected ? blue500 : Colors.white),
//                         fontSize: 14.0,
//                         fontWeight: FontWeight.w500),
//                   )),
//               Text(
//                 "인천시 미추홀구 석정로 351번길 12",
//                 style: TextStyle(
//                     color: disabled
//                         ? grey600
//                         : (isSelected ? blue500 : Colors.white),
//                     fontSize: 14.0,
//                     fontWeight: FontWeight.w500),
//               )
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }
//
