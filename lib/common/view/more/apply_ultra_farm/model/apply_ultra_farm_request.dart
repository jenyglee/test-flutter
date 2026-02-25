class ApplyUltraFarmRequest {
  final String ultraFarmId;
  final String residentRegistrationFirstNumber;
  final String residentRegistrationSecondNumber;
  final String bankName;
  final String accountHolder;
  final String accountNumber;

  ApplyUltraFarmRequest({
    required this.ultraFarmId,
    required this.residentRegistrationFirstNumber,
    required this.residentRegistrationSecondNumber,
    required this.bankName,
    required this.accountHolder,
    required this.accountNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'ultraFarmId': ultraFarmId,
      'residentRegistrationFirstNumber': residentRegistrationFirstNumber,
      'residentRegistrationSecondNumber': residentRegistrationSecondNumber,
      'bankName': bankName,
      'accountHolder': accountHolder,
      'accountNumber': accountNumber,
    };
  }
}
