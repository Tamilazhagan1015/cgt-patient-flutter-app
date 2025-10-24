class StaffAvailableDatesModel {
  int? locationId;
  List<ServiceCategories>? serviceCategories;

  StaffAvailableDatesModel({this.locationId, this.serviceCategories});

  StaffAvailableDatesModel.fromJson(Map<String, dynamic> json) {
    locationId = json['locationId'];
    if (json['serviceCategories'] != null) {
      serviceCategories = <ServiceCategories>[];
      json['serviceCategories'].forEach((v) {
        serviceCategories!.add(ServiceCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['locationId'] = locationId;
    if (serviceCategories != null) {
      data['serviceCategories'] =
          serviceCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ServiceCategories {
  int? serviceCategoryId;
  String? serviceCategoryName;
  List<Services>? services;

  ServiceCategories(
      {this.serviceCategoryId, this.serviceCategoryName, this.services});

  ServiceCategories.fromJson(Map<String, dynamic> json) {
    serviceCategoryId = json['serviceCategoryId'];
    serviceCategoryName = json['serviceCategoryName'];
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(Services.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['serviceCategoryId'] = serviceCategoryId;
    data['serviceCategoryName'] = serviceCategoryName;
    if (services != null) {
      data['services'] = services!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Services {
  int? serviceId;
  String? serviceName;
  List<String>? availability;

  Services({this.serviceId, this.serviceName, this.availability});

  Services.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'];
    serviceName = json['serviceName'];
    availability = json['availability'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['serviceId'] = serviceId;
    data['serviceName'] = serviceName;
    data['availability'] = availability;
    return data;
  }
}