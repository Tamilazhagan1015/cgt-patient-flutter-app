// To parse this JSON data, do
//
//     final patientGalleryResponseModel = patientGalleryResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_transformation_images_model/customer_transformation_images_model.dart';

PatientGalleryResponseModel patientGalleryResponseModelFromJson(String str) => PatientGalleryResponseModel.fromJson(json.decode(str));

String patientGalleryResponseModelToJson(PatientGalleryResponseModel data) => json.encode(data.toJson());

class PatientGalleryResponseModel {
  List<GalleryOutput>? results;
  int? totalElements;
  int? totalPages;
  int? currentPage;
  int? currentPageSize;
  String? nextToken;
  bool? hasMore;

  PatientGalleryResponseModel({
    this.results,
    this.totalElements,
    this.totalPages,
    this.currentPage,
    this.currentPageSize,
    this.nextToken,
    this.hasMore,
  });

  factory PatientGalleryResponseModel.fromJson(Map<String, dynamic> json) =>
      PatientGalleryResponseModel(
        results: json["results"] == null
            ? []
            : List<GalleryOutput>.from(
                json["results"].map((x) => GalleryOutput.fromJson(x))),
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        currentPage: json["currentPage"],
        currentPageSize: json["currentPageSize"],
        nextToken: json["nextToken"],
        hasMore: json["hasMore"],
      );

  Map<String, dynamic> toJson() => {
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
        "totalElements": totalElements,
        "totalPages": totalPages,
        "currentPage": currentPage,
        "currentPageSize": currentPageSize,
        "nextToken": nextToken,
        "hasMore": hasMore,
      };
}
