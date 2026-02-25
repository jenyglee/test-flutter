class IncentiveRequest {
  final int rate;

  IncentiveRequest({
    required this.rate,
  });

  Map<String, dynamic> toJson() {
    return {
      'rate': rate,
    };
  }
}
