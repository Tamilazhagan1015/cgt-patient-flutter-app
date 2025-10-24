class StaffAvailableTimesModel {
  final int? locationId;
  final int? startTimeInterval;
  final String? usePreferredTimes;
  final List<Itinerary>? itineraryList;

  StaffAvailableTimesModel({
    this.locationId,
    this.startTimeInterval,
    this.usePreferredTimes,
    this.itineraryList,
  });

  factory StaffAvailableTimesModel.fromJson(Map<String, dynamic> json) {
    return StaffAvailableTimesModel(
      locationId: json['locationId'] as int?,
      startTimeInterval: json['startTimeInterval'] as int?,
      usePreferredTimes: json['usePreferredTimes'] as String?,
      itineraryList: (json['itineraryList'] as List<dynamic>?)
          ?.map((e) => Itinerary.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'locationId': locationId,
        'startTimeInterval': startTimeInterval,
        'usePreferredTimes': usePreferredTimes,
        'itineraryList': itineraryList?.map((e) => e.toJson()).toList(),
      };
}

class Itinerary {
  final String? itineraryGuid;
  final List<Availability>? availabilities;

  Itinerary({
    this.itineraryGuid,
    this.availabilities,
  });

  factory Itinerary.fromJson(Map<String, dynamic> json) {
    return Itinerary(
      itineraryGuid: json['itineraryGuid'] as String?,
      availabilities: (json['availabilities'] as List<dynamic>?)
          ?.map((e) => Availability.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'itineraryGuid': itineraryGuid,
        'availabilities': availabilities?.map((e) => e.toJson()).toList(),
      };
}

class Availability {
  final String? startDateTime;
  final List<AvailabilityItem>? availabilityItems;

  Availability({
    this.startDateTime,
    this.availabilityItems,
  });

  factory Availability.fromJson(Map<String, dynamic> json) {
    return Availability(
      startDateTime: json['startDateTime'] as String?,
      availabilityItems: (json['availabilityItems'] as List<dynamic>?)
          ?.map((e) => AvailabilityItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'startDateTime': startDateTime,
        'availabilityItems':
            availabilityItems?.map((e) => e.toJson()).toList(),
      };
}

class AvailabilityItem {
  final int? serviceId;
  final int? duration;
  final String? startDateTime;
  final int? employeeId;

  AvailabilityItem({
    this.serviceId,
    this.duration,
    this.startDateTime,
    this.employeeId,
  });

  factory AvailabilityItem.fromJson(Map<String, dynamic> json) {
    return AvailabilityItem(
      serviceId: json['serviceId'] as int?,
      duration: json['duration'] as int?,
      startDateTime: json['startDateTime'] as String?,
      employeeId: json['employeeId'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'serviceId': serviceId,
        'duration': duration,
        'startDateTime': startDateTime,
        'employeeId': employeeId,
      };
}

// class StaffAvailableTimesModel {
//   int? locationId;
//   int? startTimeInterval;
//   String? usePreferredTimes;
//   List<LocationHours>? locationHours;
//   List<ServiceCategoriesForTimes>? serviceCategories;

//   StaffAvailableTimesModel(
//       {this.locationId,
//         this.startTimeInterval,
//         this.usePreferredTimes,
//         this.locationHours,
//         this.serviceCategories});

//   StaffAvailableTimesModel.fromJson(Map<String, dynamic> json) {
//     locationId = json['locationId'];
//     startTimeInterval = json['startTimeInterval'];
//     usePreferredTimes = json['usePreferredTimes'];
//     if (json['locationHours'] != null) {
//       locationHours = <LocationHours>[];
//       json['locationHours'].forEach((v) {
//         locationHours!.add(LocationHours.fromJson(v));
//       });
//     }
//     if (json['serviceCategories'] != null) {
//       serviceCategories = <ServiceCategoriesForTimes>[];
//       json['serviceCategories'].forEach((v) {
//         serviceCategories!.add(ServiceCategoriesForTimes.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['locationId'] = locationId;
//     data['startTimeInterval'] = startTimeInterval;
//     data['usePreferredTimes'] = usePreferredTimes;
//     if (locationHours != null) {
//       data['locationHours'] =
//           locationHours!.map((v) => v.toJson()).toList();
//     }
//     if (serviceCategories != null) {
//       data['serviceCategories'] =
//           serviceCategories!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class LocationHours {
//   String? open;
//   String? close;

//   LocationHours({this.open, this.close});

//   LocationHours.fromJson(Map<String, dynamic> json) {
//     open = json['open'];
//     close = json['close'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['open'] = open;
//     data['close'] = close;
//     return data;
//   }
// }

// class ServiceCategoriesForTimes {
//   int? serviceCategoryId;
//   String? serviceCategoryName;
//   List<Services>? services;

//   ServiceCategoriesForTimes(
//       {this.serviceCategoryId, this.serviceCategoryName, this.services});

//   ServiceCategoriesForTimes.fromJson(Map<String, dynamic> json) {
//     serviceCategoryId = json['serviceCategoryId'];
//     serviceCategoryName = json['serviceCategoryName'];
//     if (json['services'] != null) {
//       services = <Services>[];
//       json['services'].forEach((v) {
//         services!.add(Services.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['serviceCategoryId'] = serviceCategoryId;
//     data['serviceCategoryName'] = serviceCategoryName;
//     if (services != null) {
//       data['services'] = services!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class Services {
//   int? serviceId;
//   String? serviceName;
//   double? duration;
//   double? price;
//   bool? requiresStaff;
//   List<Availability>? availability;

//   Services(
//       {this.serviceId,
//         this.serviceName,
//         this.duration,
//         this.price,
//         this.requiresStaff,
//         this.availability});

//   Services.fromJson(Map<String, dynamic> json) {
//     serviceId = json['serviceId'];
//     serviceName = json['serviceName'];
//     duration = json['duration'];
//     price = json['price'];
//     requiresStaff = json['requiresStaff'];
//     if (json['availability'] != null) {
//       availability = <Availability>[];
//       json['availability'].forEach((v) {
//         availability!.add(Availability.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['serviceId'] = serviceId;
//     data['serviceName'] = serviceName;
//     data['duration'] = duration;
//     data['price'] = price;
//     data['requiresStaff'] = requiresStaff;
//     if (availability != null) {
//       data['availability'] = availability!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class Availability {
//   String? startDateTime;
//   String? endDateTime;
//   List<int>? employees;

//   Availability({this.startDateTime, this.endDateTime, this.employees});

//   Availability.fromJson(Map<String, dynamic> json) {
//     startDateTime = json['startDateTime'];
//     endDateTime = json['endDateTime'];
//     employees = json['employees'].cast<int>();
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['startDateTime'] = startDateTime;
//     data['endDateTime'] = endDateTime;
//     data['employees'] = employees;
//     return data;
//   }
// }
