class CustomerGuestUserLoginModel {
  String? accessToken;
  int? expiresIn;
  String? tokenType;

  CustomerGuestUserLoginModel(
      {this.accessToken, this.expiresIn, this.tokenType});

  CustomerGuestUserLoginModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    expiresIn = json['expires_in'];
    tokenType = json['token_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_token'] = accessToken;
    data['expires_in'] = expiresIn;
    data['token_type'] = tokenType;
    return data;
  }
}