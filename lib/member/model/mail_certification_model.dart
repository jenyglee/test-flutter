class MailCertificationRequest {
  final String email;
  final String certificationNumber;

  MailCertificationRequest({
    required this.email,
    required this.certificationNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'certificationNumber': certificationNumber,
    };
  }
}
