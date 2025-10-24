class CustomerLogoutModel {
  dynamic argumentErrors;
  int? errorCode;
  dynamic errorMessage;
  bool? isSuccess;

  CustomerLogoutModel(
      {this.argumentErrors, this.errorCode, this.errorMessage, this.isSuccess});

  CustomerLogoutModel.fromJson(Map<String, dynamic> json) {
    argumentErrors = json['ArgumentErrors'];
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
    isSuccess = json['IsSuccess'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ArgumentErrors'] = argumentErrors;
    data['ErrorCode'] = errorCode;
    data['ErrorMessage'] = errorMessage;
    data['IsSuccess'] = isSuccess;
    return data;
  }
}