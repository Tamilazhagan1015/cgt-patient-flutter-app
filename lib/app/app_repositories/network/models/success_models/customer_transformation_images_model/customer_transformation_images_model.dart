// To parse this JSON data, do
//
//     final patientGalleryResponseModel = patientGalleryResponseModelFromJson(jsonString);

import 'dart:convert';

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

class GalleryResult {
    String? serviceName;
    String? createdDate;
    List<GalleryOutput>? galleryOutput;

    GalleryResult({
        this.serviceName,
        this.createdDate,
        this.galleryOutput,
    });

    factory GalleryResult.fromJson(Map<String, dynamic> json) => GalleryResult(
        serviceName: json["serviceName"],
        createdDate: json["createdDate"],
        galleryOutput: json["galleryOutput"] == null ? [] : List<GalleryOutput>.from(json["galleryOutput"]!.map((x) => GalleryOutput.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "serviceName": serviceName,
        "createdDate": createdDate,
        "galleryOutput": galleryOutput == null ? [] : List<dynamic>.from(galleryOutput!.map((x) => x.toJson())),
    };
}

class GalleryOutput {
    String? id;
    String? userId;
    String? userName;
    String? serviceId;
    String? serviceName;
    String? s3Url;
    String? preSignedUrl;
    String? createdBy;
    String? createdAt;
    DateTime? createdDate;
    String? pk;
    String? sk;
    String? gsi1Pk;
    String? gsi1Sk;
    String? gsi2Pk;
    String? gsi2Sk;
    String? gsi3Pk;
    String? gsi3Sk;

    GalleryOutput({
        this.id,
        this.userId,
        this.userName,
        this.serviceId,
        this.serviceName,
        this.s3Url,
        this.preSignedUrl,
        this.createdBy,
        this.createdAt,
        this.createdDate,
        this.pk,
        this.sk,
        this.gsi1Pk,
        this.gsi1Sk,
        this.gsi2Pk,
        this.gsi2Sk,
        this.gsi3Pk,
        this.gsi3Sk,
    });

    factory GalleryOutput.fromJson(Map<String, dynamic> json) => GalleryOutput(
        id: json["id"],
        userId: json["userId"],
        userName: json["userName"],
        serviceId: json["serviceId"],
        serviceName: json["serviceName"],
        s3Url: json["s3Url"],
        preSignedUrl: json["preSignedUrl"],
        createdBy: json["createdBy"],
        createdAt: json["createdAt"],
        createdDate: json["createdDate"] == null ? null : DateTime.parse(json["createdDate"]),
        pk: json["pk"],
        sk: json["sk"],
        gsi1Pk: json["gsi1Pk"],
        gsi1Sk: json["gsi1Sk"],
        gsi2Pk: json["gsi2Pk"],
        gsi2Sk: json["gsi2Sk"],
        gsi3Pk: json["gsi3Pk"],
        gsi3Sk: json["gsi3Sk"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "userName": userName,
        "serviceId": serviceId,
        "serviceName": serviceName,
        "s3Url": s3Url,
        "preSignedUrl": preSignedUrl,
        "createdBy": createdBy,
        "createdAt": createdAt,
        "createdDate": "${createdDate!.year.toString().padLeft(4, '0')}-${createdDate!.month.toString().padLeft(2, '0')}-${createdDate!.day.toString().padLeft(2, '0')}",
        "pk": pk,
        "sk": sk,
        "gsi1Pk": gsi1Pk,
        "gsi1Sk": gsi1Sk,
        "gsi2Pk": gsi2Pk,
        "gsi2Sk": gsi2Sk,
        "gsi3Pk": gsi3Pk,
        "gsi3Sk": gsi3Sk,
    };
}
