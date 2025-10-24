class CustomerReferralResponse {
  final List<CustomerReferral> results;
  final int totalElements;

  CustomerReferralResponse({
    required this.results,
    required this.totalElements,
  });

  factory CustomerReferralResponse.fromJson(Map<String, dynamic> json) {
    return CustomerReferralResponse(
      results: (json['results'] as List)
          .map((item) => CustomerReferral.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalElements: json['totalElements'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'results': results.map((referral) => referral.toJson()).toList(),
      'totalElements': totalElements
    };
  }
}

class CustomerReferral {
  final String? customerId;
  final String? customerName;
  final String? referralCustomerId;
  final String? referralCustomerName;
  final String? referralStatus;
  final String? createdAt;
  final String? modifiedAt;
  final String? rewardedPoints;

  CustomerReferral({
    this.customerId,
    this.customerName,
    this.referralCustomerId,
    this.referralCustomerName,
    this.referralStatus,
    this.createdAt,
    this.modifiedAt,
    this.rewardedPoints
  });

  factory CustomerReferral.fromJson(Map<String, dynamic> json) {
    return CustomerReferral(
      customerId: json['customerId'] as String?,
      customerName: json['customerName'] as String?,
      referralCustomerId: json['referralCustomerId'] as String?,
      referralCustomerName: json['referralCustomerName'] as String?,
      referralStatus: json['referralStatus'] as String?,
      createdAt: json['createdAt'] as String?,
      modifiedAt: json['modifiedAt'] as String?,
      rewardedPoints: json['rewardedPoints'] as String?
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customerId': customerId,
      'customerName': customerName,
      'referralCustomerId': referralCustomerId,
      'referralCustomerName': referralCustomerName,
      'referralStatus': referralStatus,
      'createdAt': createdAt,
      'modifiedAt': modifiedAt,
      'rewardedPoints': rewardedPoints
    };
  }
  
}