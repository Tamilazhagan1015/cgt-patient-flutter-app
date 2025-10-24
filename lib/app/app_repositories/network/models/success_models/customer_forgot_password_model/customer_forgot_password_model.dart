import 'dart:convert';

ForgotPasswordResponseModel forgotPasswordResponseModelFromJson(String str) => ForgotPasswordResponseModel.fromJson(json.decode(str));

String forgotPasswordResponseModelToJson(ForgotPasswordResponseModel data) => json.encode(data.toJson());

class ForgotPasswordResponseModel {
  int? errorCode;
  String? errorMessage;
  bool? isSuccess;

  ForgotPasswordResponseModel({
    this.errorCode,
    this.errorMessage,
    this.isSuccess,
  });

  factory ForgotPasswordResponseModel.fromJson(Map<String, dynamic> json) => ForgotPasswordResponseModel(
    errorCode: json["ErrorCode"],
    errorMessage: json["ErrorMessage"],
    isSuccess: json["IsSuccess"],
  );

  Map<String, dynamic> toJson() => {
    "ErrorCode": errorCode,
    "ErrorMessage": errorMessage,
    "IsSuccess": isSuccess,
  };
}