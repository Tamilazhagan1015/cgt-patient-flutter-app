class CustomerCompletedHistoryModel {
  final bool isSuccess;
  final String errorCode;
  final String? errorMessage;
  final List<Completed>? results;
  final int? totalResultsCount;

  CustomerCompletedHistoryModel({
    required this.isSuccess,
    required this.errorCode,
    this.errorMessage,
    required this.results,
    this.totalResultsCount,
  });

  factory CustomerCompletedHistoryModel.fromJson(Map<String, dynamic> json) {
    return CustomerCompletedHistoryModel(
      isSuccess: json['IsSuccess'],
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
      results: json['completedAppointments'] != null
          ? (json['completedAppointments'] as List)
              .map((item) => Completed.fromJson(item))
              .toList()
          : null,
      totalResultsCount: json['TotalResultsCount'],
    );
  }
}

class Completed {
  final int id;
  // final bool? consentFormStatus;
  // final bool? IsConsentFormAvailable;
  final String? StartDateTimeOffset;
  final Status? status;
  final List<AppointmentTreatment> appointmentTreatments;
  final Treatment treatment;
  final Money? finalTotal; // Add this line
  final List<AddOnItem>? addOnItems;

  Completed({
    required this.id,
    // required this.consentFormStatus,
    // required this.IsConsentFormAvailable,
    required this.StartDateTimeOffset,
    required this.status,
    required this.appointmentTreatments,
    required this.treatment,
    this.finalTotal,
    this.addOnItems,
  });

  factory Completed.fromJson(Map<String, dynamic> json) {
    return Completed(
      id: json['ID'],
      // consentFormStatus: json['ConsentFormStatus'],
      // IsConsentFormAvailable: json['IsConsentFormAvailable'],
      StartDateTimeOffset: json['StartDateTimeOffset'],
      // status: Status.fromJson(json['Status']),
      status: json['Status'] != null ? Status.fromJson(json['Status']) : null,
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
   Map<String, dynamic> toJson() {
    return {
      'Amount': amount,
      'CurrencyCode': currencyCode,
    };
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

class AppointmentTreatment {
  final Employee employee;
  final DynamicPrice? dynamicPrice;

  AppointmentTreatment({
    required this.employee,
    required this.dynamicPrice,
  });

  factory AppointmentTreatment.fromJson(Map<String, dynamic> json) {
    return AppointmentTreatment(
      employee: Employee.fromJson(json['Employee']),
      dynamicPrice: DynamicPrice.fromJson(json['DynamicPrice']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Employee': employee.toJson(),
      'DynamicPrice': dynamicPrice?.toJson(),
    };
  }
}

class DynamicPrice {
  final Money? originalPrice;

  DynamicPrice({
    required this.originalPrice,
  });

  factory DynamicPrice.fromJson(Map<String, dynamic> json) {
    return DynamicPrice(
      originalPrice: Money.fromJson(json['OriginalPrice']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'OriginalPrice': originalPrice?.toJson(),
    };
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

   Map<String, dynamic> toJson() {
    return {
      'DisplayName': displayName,
    };
  }
}
