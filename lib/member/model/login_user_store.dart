class LoginUserStore {
  final String memberName;
  final String email;
  final MemberRole memberRole;
  final String storeName;
  final String storeCode;

  LoginUserStore({
    required this.memberName,
    required this.email,
    required this.memberRole,
    required this.storeName,
    required this.storeCode,
  });

  // JSON에서 객체를 생성하는 팩토리 생성자
  factory LoginUserStore.fromJson(Map<String, dynamic> json) {
    return LoginUserStore(
      memberName: json['memberName'],
      email: json['email'],
      memberRole: MemberRole.values
          .firstWhere((role) => role.toString().split('.').last == json['memberRole']),
      storeName: json['storeName'],
      storeCode: json['storeCode'],
    );
  }

  // 객체를 JSON으로 변환하는 메서드
  Map<String, dynamic> toJson() {
    return {
      'memberName': memberName,
      'email': email,
      'memberRole': memberRole.toString().split('.').last,
      'storeName': storeName,
      'storeCode': storeCode,
    };
  }
}

// 역할을 나타내는 enum
enum MemberRole {
  OWNER,
  MANAGER,
  DESIGNER,
  GENERAL,
}
