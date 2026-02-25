class AccusationContents {
  final String accusationContents;

  AccusationContents({
    required this.accusationContents,
  });

  Map<String, dynamic> toJson() {
    return {
      'accusationContents': accusationContents,
    };
  }
}
