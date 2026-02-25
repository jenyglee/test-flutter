class SubmitComment {
  final String replyId;
  final String contents;

  SubmitComment({
    required this.replyId,
    required this.contents,
  });

  Map<String, dynamic> toJson() {
    return {
      'replyId': replyId,
      'contents': contents,
    };
  }
}
