class CustomerSignUpModel {
  dynamic argumentErrors;
  int? errorCode;
  dynamic errorMessage;
  bool? isSuccess;
  int? customerID;

  CustomerSignUpModel(
      {this.argumentErrors,
        this.errorCode,
        this.errorMessage,
        this.isSuccess,
        this.customerID});

  CustomerSignUpModel.fromJson(Map<String, dynamic> json) {
    argumentErrors = json['ArgumentErrors'];
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
    isSuccess = json['IsSuccess'];
    customerID = json['CustomerID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ArgumentErrors'] = argumentErrors;
    data['ErrorCode'] = errorCode;
    data['ErrorMessage'] = errorMessage;
    data['IsSuccess'] = isSuccess;
    data['CustomerID'] = customerID;
    return data;
  }
}