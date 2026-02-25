class ZimusaLoginRequest {
  final String id;
  final String password;

  ZimusaLoginRequest({
    required this.id,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'password': password,
    };
  }
}
