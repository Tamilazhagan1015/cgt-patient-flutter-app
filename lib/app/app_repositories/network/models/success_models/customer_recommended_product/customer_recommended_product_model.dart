import 'dart:convert';

List<CustomerRecommendedProductModel> customerRecommendedProductModelFromJson(String str) => List<CustomerRecommendedProductModel>.from(json.decode(str).map((x) => CustomerRecommendedProductModel.fromJson(x)));

String customerRecommendedProductModelToJson(List<CustomerRecommendedProductModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CustomerRecommendedProductModel {
  String? customerId;
  String? productId;
  String? productName;
  String? description;
  String? brandName;
  String? imageUrl;
  String? price;
  String? staffName;
  String? createdAt;

  CustomerRecommendedProductModel({
    this.customerId,
    this.productId,
    this.productName,
    this.description,
    this.brandName,
    this.imageUrl,
    this.price,
    this.staffName,
    this.createdAt,
  });

  factory CustomerRecommendedProductModel.fromJson(Map<String, dynamic> json) => CustomerRecommendedProductModel(
    customerId: json["customerId"],
    productId: json["productId"],
    productName: json["productName"],
    description: json["description"],
    brandName: json["brandName"],
    imageUrl: json["imageUrl"],
    price: json["price"],
    staffName: json["staffName"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "customerId": customerId,
    "productId": productId,
    "productName": productName,
    "description": description,
    "brandName": brandName,
    "imageUrl": imageUrl,
    "price": price,
    "staffName": staffName,
    "createdAt": createdAt,
  };
}