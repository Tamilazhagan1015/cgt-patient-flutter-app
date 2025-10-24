class CustomerUpdateProfile {
  final dynamic argumentErrors;
  final int errorCode;
  final String? errorMessage;
  final bool isSuccess;

  CustomerUpdateProfile({
    this.argumentErrors,
    required this.errorCode,
    this.errorMessage,
    required this.isSuccess,
  });

  factory CustomerUpdateProfile.fromJson(Map<String, dynamic> json) {
    return CustomerUpdateProfile(
      argumentErrors: json['ArgumentErrors'],
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
      isSuccess: json['IsSuccess'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ArgumentErrors': argumentErrors,
      'ErrorCode': errorCode,
      'ErrorMessage': errorMessage,
      'IsSuccess': isSuccess,
    };
  }
}
