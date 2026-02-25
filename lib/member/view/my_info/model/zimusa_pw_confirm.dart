class ZimusaPWRequest {
  final String password;

  ZimusaPWRequest({
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'password': password,
    };
  }
}
