// providers/edit_comment_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditComment {
  final int commentId;
  final String initialText;

  EditComment({required this.commentId, required this.initialText});
}

final editCommentProvider = StateProvider<EditComment?>((ref) => null);
