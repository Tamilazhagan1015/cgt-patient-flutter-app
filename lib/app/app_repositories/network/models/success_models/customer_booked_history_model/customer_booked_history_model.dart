class CustomerBookedHistoryModel {
  final bool isSuccess;
  final String errorCode;
  final String? errorMessage;
  final List<Booking>? results;
  final int? totalResultsCount;

  CustomerBookedHistoryModel({
    required this.isSuccess,
    required this.errorCode,
    this.errorMessage,
    required this.results,
    this.totalResultsCount,
  });

  factory CustomerBookedHistoryModel.fromJson(Map<String, dynamic> json) {
    return CustomerBookedHistoryModel(
      isSuccess: json['IsSuccess'],
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
      results: json['bookedAppointments'] != null
          ? (json['bookedAppointments'] as List)
              .map((item) => Booking.fromJson(item))
              .toList()
          : null,
      totalResultsCount: json['TotalResultsCount'],
    );
  }
}

/*class Booking {
  final int id;
  final bool? consentFormStatus;
  final bool? isConsentFormAvailable;
  final String? StartDateTimeOffset;
  final Status status;
  final List<AppointmentTreatment> appointmentTreatments;
  final Treatment treatment;
  // final Money? finalTotal;


  Booking({
    required this.id,
    required this.consentFormStatus,
    required this.isConsentFormAvailable,
    required this.StartDateTimeOffset,
    required this.status,
    required this.appointmentTreatments,
    required this.treatment,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['ID'],
      consentFormStatus: json['ConsentFormStatus'],
      isConsentFormAvailable: json['IsConsentFormAvailable'],
      StartDateTimeOffset: json['StartDateTimeOffset'],
      status: Status.fromJson(json['Status']),
      appointmentTreatments: (json['AppointmentTreatments'] as List)
          .map((e) => AppointmentTreatment.fromJson(e))
          .toList(),
      treatment: Treatment.fromJson(json['Treatment']),
    );
  }
}*/

class Booking {
  final int id;
  final bool? consentFormStatus;
  final bool? isConsentFormAvailable;
  final String? StartDateTimeOffset;
  final Status status;
  final List<AppointmentTreatment> appointmentTreatments;
  final Treatment treatment;
  final Money? finalTotal; // Add this line
  final List<AddOnItem>? addOnItems;

  Booking({
    required this.id,
    required this.consentFormStatus,
    required this.isConsentFormAvailable,
    required this.StartDateTimeOffset,
    required this.status,
    required this.appointmentTreatments,
    required this.treatment,
    this.finalTotal, // Add this line
    this.addOnItems, // Add this line
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['ID'],
      consentFormStatus: json['ConsentFormStatus'],
      isConsentFormAvailable: json['IsConsentFormAvailable'],
      StartDateTimeOffset: json['StartDateTimeOffset'],
      status: Status.fromJson(json['Status']),
      appointmentTreatments: (json['AppointmentTreatments'] as List)
          .map((e) => AppointmentTreatment.fromJson(e))
          .toList(),
      treatment: Treatment.fromJson(json['Treatment']),
      finalTotal: json['FinalTotal'] != null
          ? Money.fromJson(json['FinalTotal'])
          : null, // Safely parse if exists
      addOnItems: json['AddOnItems'] != null
          ? (json['AddOnItems'] as List)
              .map((e) => AddOnItem.fromJson(e))
              .toList()
          : [],
    );
  }
}

class AddOnItem {
  final int? itemId;
  final int? itemTypeId;
  final String? name;
  final int? quantity;
  final Money? tagPrice;
  final List<String>? notes;

  AddOnItem({
    this.itemId,
    this.itemTypeId,
    this.name,
    this.quantity,
    this.tagPrice,
    this.notes,
  });

  factory AddOnItem.fromJson(Map<String, dynamic> json) {
    return AddOnItem(
      itemId: json['ItemID'],
      itemTypeId: json['ItemTypeID'],
      name: json['Name'],
      quantity: json['Quantity'],
      tagPrice:
          json['TagPrice'] != null ? Money.fromJson(json['TagPrice']) : null,
      notes: json['Notes'] != null
          ? List<String>.from(json['Notes'].map((note) => note.toString()))
          : [],
    );
  }
}

class Money {
  final double amount;
  final String currencyCode;

  Money({
    required this.amount,
    required this.currencyCode,
  });

  factory Money.fromJson(Map<String, dynamic> json) {
    return Money(
      amount: (json['Amount'] as num).toDouble(),
      currencyCode: json['CurrencyCode'],
    );
  }
}

class Status {
  final int id;
  final String? name;

  Status({required this.id, this.name});

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(id: json['ID'], name: json['Name']);
  }
}

class AppointmentTreatment {
  final Employee employee;

  AppointmentTreatment({
    required this.employee,
  });

  factory AppointmentTreatment.fromJson(Map<String, dynamic> json) {
    return AppointmentTreatment(
      employee: Employee.fromJson(json['Employee']),
    );
  }
}

class Treatment {
  final String? imageUrl;
  final String? name;
  final int? treatmentId;
  final int? treatmentDuration;
  final String? subCategoryName;

  Treatment({
    this.imageUrl,
    this.name,
    this.subCategoryName,
    this.treatmentId,
    this.treatmentDuration,
  });

  factory Treatment.fromJson(Map<String, dynamic> json) {
    return Treatment(
      imageUrl: json['ImageURL'],
      name: json['Name'],
      subCategoryName: json['SubCategory']?['Name'],
      treatmentId: json['ID'],
      treatmentDuration: json['TreatmentDuration'],
    );
  }
}

class Employee {
  final String? displayName;

  Employee({
    this.displayName,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      displayName: json['DisplayName'],
    );
  }
}

// class CustomerBookedHistoryModel {
//   final bool isSuccess;
//   final int errorCode;
//   final String? errorMessage;
//   final List<Booking>? results;

//   CustomerBookedHistoryModel({
//     required this.isSuccess,
//     required this.errorCode,
//     this.errorMessage,
//     required this.results,
//   });

//   factory CustomerBookedHistoryModel.fromJson(Map<String, dynamic> json) {
//     return CustomerBookedHistoryModel(
//       isSuccess: json['IsSuccess'],
//       errorCode: json['ErrorCode'],
//       errorMessage: json['ErrorMessage'],
//       results: json['Results'] != null
//       ? (json['Results'] as List)
//           .map((item) => Booking.fromJson(item))
//           .toList()
//           : null,
//     );
//   }
// }

// class Booking {
//   final int id;
//   final bool? consentFormStatus;
//   final String? StartDateTimeOffset;
//   final Status status;
//   final List<AppointmentTreatment> appointmentTreatments;
//   final Treatment treatment;

//   Booking({
//     required this.id,
//     required this.consentFormStatus,
//     required this.StartDateTimeOffset,
//     required this.status,
//     required this.appointmentTreatments,
//     required this.treatment,
//   });

//   factory Booking.fromJson(Map<String, dynamic> json) {
//     return Booking(
//       id: json['ID'],
//       consentFormStatus: json['ConsentFormStatus'],
//       StartDateTimeOffset: json['StartDateTimeOffset'],
//       status: Status.fromJson(json['Status']),
//       appointmentTreatments: (json['AppointmentTreatments'] as List)
//           .map((e) => AppointmentTreatment.fromJson(e))
//           .toList(),
//       treatment: Treatment.fromJson(json['Treatment']),
//     );
//   }
// }

// class Status {
//   final int id;
//   final String? name;

//   Status({required this.id, this.name});

//   factory Status.fromJson(Map<String, dynamic> json) {
//     return Status(id: json['ID'], name: json['Name']);
//   }
// }

// class AppointmentTreatment {
//   final Employee employee;

//   AppointmentTreatment({
//     required this.employee,
//   });

//   factory AppointmentTreatment.fromJson(Map<String, dynamic> json) {
//     return AppointmentTreatment(
//       employee: Employee.fromJson(json['Employee']),
//     );
//   }
// }

// class Treatment {
//   final String? imageUrl;
//   final String? name;
//   final int? treatmentId;
//   final int? treatmentDuration;
//   final String? subCategoryName;

//   Treatment({
//     this.imageUrl,
//     this.name,
//     this.subCategoryName,
//     this.treatmentId,
//     this.treatmentDuration,
//   });

//   factory Treatment.fromJson(Map<String, dynamic> json) {
//     return Treatment(
//       imageUrl: json['ImageURL'],
//       name: json['Name'],
//       subCategoryName: json['SubCategory']?['Name'],
//       treatmentId: json['ID'],
//       treatmentDuration: json['TreatmentDuration'],
//     );
//   }
// }

// class Employee {
//   final String? displayName;

//   Employee({
//     this.displayName,
//   });

//   factory Employee.fromJson(Map<String, dynamic> json) {
//     return Employee(
//       displayName: json['DisplayName'],
//     );
//   }
// }
