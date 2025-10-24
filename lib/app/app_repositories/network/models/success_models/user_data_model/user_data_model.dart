class UserDataModel {
  final String? customerId;
  final String? customerName;
  final String? referralCode;
  final String? referredBy;
  final String? rewardedPoints;
  final String? fontType;
  final String? initials;
  final String? initialFontType;
  final String? rewardPoints;
  final String? rewardDollars;
  final String? dollarToPointsRatio;

  UserDataModel({
    this.customerId,
    this.customerName,
    this.referralCode,
    this.referredBy,
    this.rewardedPoints,
    this.fontType,
    this.initials,
    this.initialFontType,
    this.rewardPoints,
    this.rewardDollars,
    this.dollarToPointsRatio,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      customerId: json['customerId'],
      customerName: json['customerName'],
      referralCode: json['referralCode'],
      referredBy: json['referredBy'],
      rewardedPoints: json['rewardedPoints'],
      fontType: json['fontType'],
      initials: json['initials'],
      initialFontType: json['initialFontType'],
      rewardPoints: json['rewardPoints'],
      rewardDollars: json['rewardDollars'],
      dollarToPointsRatio: json['dollarToPointsRatio'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'customerId': customerId,
      'customerName': customerName,
      'referralCode': referralCode,
      'referredBy': referredBy,
      'rewardedPoints': rewardedPoints,
      'fontType': fontType,
      'initials': initials,
      'initialFontType': initialFontType,
      'rewardPoints': rewardPoints,
      'rewardDollars': rewardDollars,
      'dollarToPointsRatio': dollarToPointsRatio,
    };
  }
}