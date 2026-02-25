import 'package:flutter/material.dart';

class ModalReplyMenuItemModel {
  final String value;
  final Color color;
  final void Function() onPress;

  ModalReplyMenuItemModel({
    required this.value,
    required this.color,
    required this.onPress,
  });
}
