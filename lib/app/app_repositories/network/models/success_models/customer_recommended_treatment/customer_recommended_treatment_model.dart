import 'dart:convert';

List<CustomerRecommendedTreatmentModel> customerRecommendedTreatmentModelFromJson(String str) => List<CustomerRecommendedTreatmentModel>.from(json.decode(str).map((x) => CustomerRecommendedTreatmentModel.fromJson(x)));

String customerRecommendedTreatmentModelToJson(List<CustomerRecommendedTreatmentModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CustomerRecommendedTreatmentModel {
  String? customerId;
  String? serviceId;
  String? serviceName;
  String? description;
  String? category;
  String? totalDuration;
  String? imageUrl;
  String? price;
  String? staffName;
  String? createdAt;

  CustomerRecommendedTreatmentModel({
    this.customerId,
    this.serviceId,
    this.serviceName,
    this.description,
    this.category,
    this.totalDuration,
    this.imageUrl,
    this.price,
    this.staffName,
    this.createdAt,
  });

  factory CustomerRecommendedTreatmentModel.fromJson(Map<String, dynamic> json) => CustomerRecommendedTreatmentModel(
    customerId: json["customerId"],
    serviceId: json["serviceId"],
    serviceName: json["serviceName"],
    description: json["description"],
    category: json["category"],
    totalDuration: json["totalDuration"],
    imageUrl: json["imageUrl"],
    price: json["price"],
    staffName: json["staffName"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "customerId": customerId,
    "serviceId": serviceId,
    "serviceName": serviceName,
    "description": description,
    "category": category,
    "totalDuration": totalDuration,
    "imageUrl": imageUrl,
    "price": price,
    "staffName": staffName,
    "createdAt": createdAt,
  };
}
