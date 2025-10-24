class CustomerTreatmentsModel {
  List<String>? argumentErrors;
  int? errorCode;
  String? errorMessage;
  bool? isSuccess;
  List<Treatments>? treatments;
  int? totalResultsCount;

  CustomerTreatmentsModel({
    this.argumentErrors,
    this.errorCode,
    this.errorMessage,
    this.isSuccess,
    this.treatments,
    this.totalResultsCount,
  });

  CustomerTreatmentsModel.fromJson(Map<String, dynamic> json) {
    argumentErrors = json['ArgumentErrors'] != null
        ? List<String>.from(json['ArgumentErrors'])
        : null;
    errorCode = json['ErrorCode'] as int?;
    errorMessage = json['ErrorMessage'] as String?;
    isSuccess = json['IsSuccess'] as bool?;
    if (json['Treatments'] != null) {
      treatments = <Treatments>[];
      json['Treatments'].forEach((v) {
        treatments!.add(Treatments.fromJson(v));
      });
    }
    totalResultsCount = json['TotalResultsCount'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ArgumentErrors'] = argumentErrors;
    data['ErrorCode'] = errorCode;
    data['ErrorMessage'] = errorMessage;
    data['IsSuccess'] = isSuccess;
    if (treatments != null) {
      data['Treatments'] = treatments!.map((v) => v.toJson()).toList();
    }
    data['TotalResultsCount'] = totalResultsCount;
    return data;
  }
}

class Treatments {
  bool? allowCustomersToBookOnline;
  int? billableItemID;
  Category? category;
  DepositOptions? depositOptions;
  String? description;
  String? displayName;
  int? iD;
  bool? isActive;
  bool? isDeleted;
  String? name;
  Price? price;
  Category? subCategory;
  int? totalDuration;
  int? treatmentDuration;
  String? imageURL;
  Category? durationType;
  FlexiblePriceIncrementType? flexiblePriceIncrementType;
  bool? isBoundingService;
  bool? isFlexiblePrice;
  bool? isSharedService;
  int? maxTreatmentDuration;
  int? minTreatmentDuration;
  int? sharedRoomGuestCount;
  String? colorCode;
  bool? doesNotRequireStaff;
  bool? isForCouples;
  int? availableInAdvance;
  String? dateCreated;
  String? dateLastModified;
  Category? availableInAdvanceDateUnitType;
  FlexiblePriceIncrementType? customerRecordType;
  bool? isClass;
  int? customerTypeID;
  String? customerTypeName;
  bool? requiresTwoTechnicians;
  String? dateCreatedOffset;
  String? dateLastModifiedOffset;
  Category? onlineMenuType;
  bool? isVerifiedVisibleInOnlineBooking;
  List<dynamic>? employeeTreatments;

  Treatments({
    this.allowCustomersToBookOnline,
    this.billableItemID,
    this.category,
    this.depositOptions,
    this.description,
    this.displayName,
    this.iD,
    this.isActive,
    this.isDeleted,
    this.name,
    this.price,
    this.subCategory,
    this.totalDuration,
    this.treatmentDuration,
    this.imageURL,
    this.durationType,
    this.flexiblePriceIncrementType,
    this.isBoundingService,
    this.isFlexiblePrice,
    this.isSharedService,
    this.maxTreatmentDuration,
    this.minTreatmentDuration,
    this.sharedRoomGuestCount,
    this.colorCode,
    this.doesNotRequireStaff,
    this.isForCouples,
    this.availableInAdvance,
    this.dateCreated,
    this.dateLastModified,
    this.availableInAdvanceDateUnitType,
    this.customerRecordType,
    this.isClass,
    this.customerTypeID,
    this.customerTypeName,
    this.requiresTwoTechnicians,
    this.dateCreatedOffset,
    this.dateLastModifiedOffset,
    this.onlineMenuType,
    this.isVerifiedVisibleInOnlineBooking,
    this.employeeTreatments,
  });

  Treatments.fromJson(Map<String, dynamic> json) {
    allowCustomersToBookOnline = json['AllowCustomersToBookOnline'] as bool?;
    billableItemID = json['BillableItemID'] as int?;
    category = json['Category'] != null
        ? Category.fromJson(json['Category'])
        : null;
    depositOptions = json['DepositOptions'] != null
        ? DepositOptions.fromJson(json['DepositOptions'])
        : null;
    description = json['Description'] as String?;
    displayName = json['DisplayName'] as String?;
    iD = json['ID'] as int?;
    isActive = json['IsActive'] as bool?;
    isDeleted = json['IsDeleted'] as bool?;
    name = json['Name'] as String?;
    price = json['Price'] != null ? Price.fromJson(json['Price']) : null;
    subCategory = json['SubCategory'] != null
        ? Category.fromJson(json['SubCategory'])
        : null;
    totalDuration = json['TotalDuration'] as int?;
    treatmentDuration = json['TreatmentDuration'] as int?;
    imageURL = json['ImageURL'] as String?;
    durationType = json['DurationType'] != null
        ? Category.fromJson(json['DurationType'])
        : null;
    flexiblePriceIncrementType = json['FlexiblePriceIncrementType'] != null
        ? FlexiblePriceIncrementType.fromJson(json['FlexiblePriceIncrementType'])
        : null;
    isBoundingService = json['IsBoundingService'] as bool?;
    isFlexiblePrice = json['IsFlexiblePrice'] as bool?;
    isSharedService = json['IsSharedService'] as bool?;
    maxTreatmentDuration = json['MaxTreatmentDuration'] as int?;
    minTreatmentDuration = json['MinTreatmentDuration'] as int?;
    sharedRoomGuestCount = json['SharedRoomGuestCount'] as int?;
    colorCode = json['ColorCode'] as String?;
    doesNotRequireStaff = json['DoesNotRequireStaff'] as bool?;
    isForCouples = json['IsForCouples'] as bool?;
    availableInAdvance = json['AvailableInAdvance'] as int?;
    dateCreated = json['DateCreated'] as String?;
    dateLastModified = json['DateLastModified'] as String?;
    availableInAdvanceDateUnitType =
        json['AvailableInAdvanceDateUnitType'] != null
            ? Category.fromJson(json['AvailableInAdvanceDateUnitType'])
            : null;
    customerRecordType = json['CustomerRecordType'] != null
        ? FlexiblePriceIncrementType.fromJson(json['CustomerRecordType'])
        : null;
    isClass = json['IsClass'] as bool?;
    customerTypeID = json['CustomerTypeID'] as int?;
    customerTypeName = json['CustomerTypeName'] as String?;
    requiresTwoTechnicians = json['RequiresTwoTechnicians'] as bool?;
    dateCreatedOffset = json['DateCreatedOffset'] as String?;
    dateLastModifiedOffset = json['DateLastModifiedOffset'] as String?;
    onlineMenuType = json['OnlineMenuType'] != null
        ? Category.fromJson(json['OnlineMenuType'])
        : null;
    isVerifiedVisibleInOnlineBooking =
        json['IsVerifiedVisibleInOnlineBooking'] as bool?;
    employeeTreatments = json['EmployeeTreatments'] as List<dynamic>?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AllowCustomersToBookOnline'] = allowCustomersToBookOnline;
    data['BillableItemID'] = billableItemID;
    if (category != null) {
      data['Category'] = category!.toJson();
    }
    if (depositOptions != null) {
      data['DepositOptions'] = depositOptions!.toJson();
    }
    data['Description'] = description;
    data['DisplayName'] = displayName;
    data['ID'] = iD;
    data['IsActive'] = isActive;
    data['IsDeleted'] = isDeleted;
    data['Name'] = name;
    if (price != null) {
      data['Price'] = price!.toJson();
    }
    if (subCategory != null) {
      data['SubCategory'] = subCategory!.toJson();
    }
    data['TotalDuration'] = totalDuration;
    data['TreatmentDuration'] = treatmentDuration;
    data['ImageURL'] = imageURL;
    if (durationType != null) {
      data['DurationType'] = durationType!.toJson();
    }
    if (flexiblePriceIncrementType != null) {
      data['FlexiblePriceIncrementType'] = flexiblePriceIncrementType!.toJson();
    }
    data['IsBoundingService'] = isBoundingService;
    data['IsFlexiblePrice'] = isFlexiblePrice;
    data['IsSharedService'] = isSharedService;
    data['MaxTreatmentDuration'] = maxTreatmentDuration;
    data['MinTreatmentDuration'] = minTreatmentDuration;
    data['SharedRoomGuestCount'] = sharedRoomGuestCount;
    data['ColorCode'] = colorCode;
    data['DoesNotRequireStaff'] = doesNotRequireStaff;
    data['IsForCouples'] = isForCouples;
    data['AvailableInAdvance'] = availableInAdvance;
    data['DateCreated'] = dateCreated;
    data['DateLastModified'] = dateLastModified;
    if (availableInAdvanceDateUnitType != null) {
      data['AvailableInAdvanceDateUnitType'] =
          availableInAdvanceDateUnitType!.toJson();
    }
    if (customerRecordType != null) {
      data['CustomerRecordType'] = customerRecordType!.toJson();
    }
    data['IsClass'] = isClass;
    data['CustomerTypeID'] = customerTypeID;
    data['CustomerTypeName'] = customerTypeName;
    data['RequiresTwoTechnicians'] = requiresTwoTechnicians;
    data['DateCreatedOffset'] = dateCreatedOffset;
    data['DateLastModifiedOffset'] = dateLastModifiedOffset;
    if (onlineMenuType != null) {
      data['OnlineMenuType'] = onlineMenuType!.toJson();
    }
    data['IsVerifiedVisibleInOnlineBooking'] = isVerifiedVisibleInOnlineBooking;
    data['EmployeeTreatments'] = employeeTreatments;
    return data;
  }
}

class Category {
  int? iD;
  String? name;

  Category({this.iD, this.name});

  Category.fromJson(Map<String, dynamic> json) {
    iD = json['ID'] as int?;
    name = json['Name'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['Name'] = name;
    return data;
  }
}

class DepositOptions {
  double? amount;
  int? amountType;
  bool? enabled;
  bool? hasAmountType;
  int? percentage;

  DepositOptions({
    this.amount,
    this.amountType,
    this.enabled,
    this.hasAmountType,
    this.percentage,
  });

  DepositOptions.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'] as double?;
    amountType = json['AmountType'] as int?;
    enabled = json['Enabled'] as bool?;
    hasAmountType = json['HasAmountType'] as bool?;
    percentage = json['Percentage'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Amount'] = amount;
    data['AmountType'] = amountType;
    data['Enabled'] = enabled;
    data['HasAmountType'] = hasAmountType;
    data['Percentage'] = percentage;
    return data;
  }
}

class Price {
  double? amount;
  String? currencyCode;

  Price({this.amount, this.currencyCode});

  Price.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'] as double?;
    currencyCode = json['CurrencyCode'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Amount'] = amount;
    data['CurrencyCode'] = currencyCode;
    return data;
  }
}

class FlexiblePriceIncrementType {
  int? iD;
  String? name;

  FlexiblePriceIncrementType({this.iD, this.name});

  FlexiblePriceIncrementType.fromJson(Map<String, dynamic> json) {
    iD = json['ID'] as int?;
    name = json['Name'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['Name'] = name;
    return data;
  }
}

// class CustomerTreatmentsModel {
//   dynamic argumentErrors;
//   int? errorCode;
//   dynamic errorMessage;
//   bool? isSuccess;
//   List<Treatments>? treatments;
//   int? totalResultsCount;

//   CustomerTreatmentsModel(
//       {this.argumentErrors,
//         this.errorCode,
//         this.errorMessage,
//         this.isSuccess,
//         this.treatments,
//         this.totalResultsCount});

//   CustomerTreatmentsModel.fromJson(Map<String, dynamic> json) {
//     argumentErrors = json['ArgumentErrors'];
//     errorCode = json['ErrorCode'];
//     errorMessage = json['ErrorMessage'];
//     isSuccess = json['IsSuccess'];
//     if (json['Treatments'] != null) {
//       treatments = <Treatments>[];
//       json['Treatments'].forEach((v) {
//         treatments!.add(Treatments.fromJson(v));
//       });
//     }
//     totalResultsCount = json['TotalResultsCount'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['ArgumentErrors'] = argumentErrors;
//     data['ErrorCode'] = errorCode;
//     data['ErrorMessage'] = errorMessage;
//     data['IsSuccess'] = isSuccess;
//     if (treatments != null) {
//       data['Treatments'] = treatments!.map((v) => v.toJson()).toList();
//     }
//     data['TotalResultsCount'] = totalResultsCount;
//     return data;
//   }
// }

// class Treatments {
//   bool? allowCustomersToBookOnline;
//   int? billableItemID;
//   Category? category;
//   DepositOptions? depositOptions;
//   String? description;
//   String? displayName;
//   int? iD;
//   bool? isActive;
//   bool? isDeleted;
//   String? name;
//   Price? price;
//   Category? subCategory;
//   int? totalDuration;
//   int? treatmentDuration;
//   String? imageURL;
//   Category? durationType;
//   FlexiblePriceIncrementType? flexiblePriceIncrementType;
//   bool? isBoundingService;
//   bool? isFlexiblePrice;
//   bool? isSharedService;
//   dynamic maxTreatmentDuration;
//   dynamic minTreatmentDuration;
//   dynamic sharedRoomGuestCount;
//   dynamic colorCode;
//   bool? doesNotRequireStaff;
//   bool? isForCouples;
//   int? availableInAdvance;
//   String? dateCreated;
//   String? dateLastModified;
//   Category? availableInAdvanceDateUnitType;
//   FlexiblePriceIncrementType? customerRecordType;
//   bool? isClass;
//   int? customerTypeID;
//   String? customerTypeName;
//   bool? requiresTwoTechnicians;
//   String? dateCreatedOffset;
//   String? dateLastModifiedOffset;
//   Category? onlineMenuType;
//   bool? isVerifiedVisibleInOnlineBooking;
//   dynamic employeeTreatments;

//   Treatments(
//       {this.allowCustomersToBookOnline,
//         this.billableItemID,
//         this.category,
//         this.depositOptions,
//         this.description,
//         this.displayName,
//         this.iD,
//         this.isActive,
//         this.isDeleted,
//         this.name,
//         this.price,
//         this.subCategory,
//         this.totalDuration,
//         this.treatmentDuration,
//         this.imageURL,
//         this.durationType,
//         this.flexiblePriceIncrementType,
//         this.isBoundingService,
//         this.isFlexiblePrice,
//         this.isSharedService,
//         this.maxTreatmentDuration,
//         this.minTreatmentDuration,
//         this.sharedRoomGuestCount,
//         this.colorCode,
//         this.doesNotRequireStaff,
//         this.isForCouples,
//         this.availableInAdvance,
//         this.dateCreated,
//         this.dateLastModified,
//         this.availableInAdvanceDateUnitType,
//         this.customerRecordType,
//         this.isClass,
//         this.customerTypeID,
//         this.customerTypeName,
//         this.requiresTwoTechnicians,
//         this.dateCreatedOffset,
//         this.dateLastModifiedOffset,
//         this.onlineMenuType,
//         this.isVerifiedVisibleInOnlineBooking,
//         this.employeeTreatments});

//   Treatments.fromJson(Map<String, dynamic> json) {
//     allowCustomersToBookOnline = json['AllowCustomersToBookOnline'];
//     billableItemID = json['BillableItemID'];
//     category = json['Category'] != null
//         ? Category.fromJson(json['Category'])
//         : null;
//     depositOptions = json['DepositOptions'] != null
//         ? DepositOptions.fromJson(json['DepositOptions'])
//         : null;
//     description = json['Description'];
//     displayName = json['DisplayName'];
//     iD = json['ID'];
//     isActive = json['IsActive'];
//     isDeleted = json['IsDeleted'];
//     name = json['Name'];
//     price = json['Price'] != null ? Price.fromJson(json['Price']) : null;
//     subCategory = json['SubCategory'] != null
//         ? Category.fromJson(json['SubCategory'])
//         : null;
//     totalDuration = json['TotalDuration'];
//     treatmentDuration = json['TreatmentDuration'];
//     imageURL = json['ImageURL'];
//     durationType = json['DurationType'] != null
//         ? Category.fromJson(json['DurationType'])
//         : null;
//     flexiblePriceIncrementType = json['FlexiblePriceIncrementType'] != null
//         ? FlexiblePriceIncrementType.fromJson(
//         json['FlexiblePriceIncrementType'])
//         : null;
//     isBoundingService = json['IsBoundingService'];
//     isFlexiblePrice = json['IsFlexiblePrice'];
//     isSharedService = json['IsSharedService'];
//     maxTreatmentDuration = json['MaxTreatmentDuration'];
//     minTreatmentDuration = json['MinTreatmentDuration'];
//     sharedRoomGuestCount = json['SharedRoomGuestCount'];
//     colorCode = json['ColorCode'];
//     doesNotRequireStaff = json['DoesNotRequireStaff'];
//     isForCouples = json['IsForCouples'];
//     availableInAdvance = json['AvailableInAdvance'];
//     dateCreated = json['DateCreated'];
//     dateLastModified = json['DateLastModified'];
//     availableInAdvanceDateUnitType =
//     json['AvailableInAdvanceDateUnitType'] != null
//         ? Category.fromJson(json['AvailableInAdvanceDateUnitType'])
//         : null;
//     customerRecordType = json['CustomerRecordType'] != null
//         ? FlexiblePriceIncrementType.fromJson(json['CustomerRecordType'])
//         : null;
//     isClass = json['IsClass'];
//     customerTypeID = json['CustomerTypeID'];
//     customerTypeName = json['CustomerTypeName'];
//     requiresTwoTechnicians = json['RequiresTwoTechnicians'];
//     dateCreatedOffset = json['DateCreatedOffset'];
//     dateLastModifiedOffset = json['DateLastModifiedOffset'];
//     onlineMenuType = json['OnlineMenuType'] != null
//         ? Category.fromJson(json['OnlineMenuType'])
//         : null;
//     isVerifiedVisibleInOnlineBooking = json['IsVerifiedVisibleInOnlineBooking'];
//     employeeTreatments = json['EmployeeTreatments'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['AllowCustomersToBookOnline'] = allowCustomersToBookOnline;
//     data['BillableItemID'] = billableItemID;
//     if (category != null) {
//       data['Category'] = category!.toJson();
//     }
//     if (depositOptions != null) {
//       data['DepositOptions'] = depositOptions!.toJson();
//     }
//     data['Description'] = description;
//     data['DisplayName'] = displayName;
//     data['ID'] = iD;
//     data['IsActive'] = isActive;
//     data['IsDeleted'] = isDeleted;
//     data['Name'] = name;
//     if (price != null) {
//       data['Price'] = price!.toJson();
//     }
//     if (subCategory != null) {
//       data['SubCategory'] = subCategory!.toJson();
//     }
//     data['TotalDuration'] = totalDuration;
//     data['TreatmentDuration'] = treatmentDuration;
//     data['ImageURL'] = imageURL;
//     if (durationType != null) {
//       data['DurationType'] = durationType!.toJson();
//     }
//     if (flexiblePriceIncrementType != null) {
//       data['FlexiblePriceIncrementType'] =
//           flexiblePriceIncrementType!.toJson();
//     }
//     data['IsBoundingService'] = isBoundingService;
//     data['IsFlexiblePrice'] = isFlexiblePrice;
//     data['IsSharedService'] = isSharedService;
//     data['MaxTreatmentDuration'] = maxTreatmentDuration;
//     data['MinTreatmentDuration'] = minTreatmentDuration;
//     data['SharedRoomGuestCount'] = sharedRoomGuestCount;
//     data['ColorCode'] = colorCode;
//     data['DoesNotRequireStaff'] = doesNotRequireStaff;
//     data['IsForCouples'] = isForCouples;
//     data['AvailableInAdvance'] = availableInAdvance;
//     data['DateCreated'] = dateCreated;
//     data['DateLastModified'] = dateLastModified;
//     if (availableInAdvanceDateUnitType != null) {
//       data['AvailableInAdvanceDateUnitType'] =
//           availableInAdvanceDateUnitType!.toJson();
//     }
//     if (customerRecordType != null) {
//       data['CustomerRecordType'] = customerRecordType!.toJson();
//     }
//     data['IsClass'] = isClass;
//     data['CustomerTypeID'] = customerTypeID;
//     data['CustomerTypeName'] = customerTypeName;
//     data['RequiresTwoTechnicians'] = requiresTwoTechnicians;
//     data['DateCreatedOffset'] = dateCreatedOffset;
//     data['DateLastModifiedOffset'] = dateLastModifiedOffset;
//     if (onlineMenuType != null) {
//       data['OnlineMenuType'] = onlineMenuType!.toJson();
//     }
//     data['IsVerifiedVisibleInOnlineBooking'] =
//         isVerifiedVisibleInOnlineBooking;
//     data['EmployeeTreatments'] = employeeTreatments;
//     return data;
//   }
// }

// class Category {
//   int? iD;
//   String? name;

//   Category({this.iD, this.name});

//   Category.fromJson(Map<String, dynamic> json) {
//     iD = json['ID'];
//     name = json['Name'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['ID'] = iD;
//     data['Name'] = name;
//     return data;
//   }
// }

// class DepositOptions {
//   dynamic amount;
//   int? amountType;
//   bool? enabled;
//   bool? hasAmountType;
//   int? percentage;

//   DepositOptions(
//       {this.amount,
//         this.amountType,
//         this.enabled,
//         this.hasAmountType,
//         this.percentage});

//   DepositOptions.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'];
//     amountType = json['AmountType'];
//     enabled = json['Enabled'];
//     hasAmountType = json['HasAmountType'];
//     percentage = json['Percentage'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['Amount'] = amount;
//     data['AmountType'] = amountType;
//     data['Enabled'] = enabled;
//     data['HasAmountType'] = hasAmountType;
//     data['Percentage'] = percentage;
//     return data;
//   }
// }

// class Price {
//   double? amount;
//   String? currencyCode;

//   Price({this.amount, this.currencyCode});

//   Price.fromJson(Map<String, dynamic> json) {
//     amount = json['Amount'];
//     currencyCode = json['CurrencyCode'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['Amount'] = amount;
//     data['CurrencyCode'] = currencyCode;
//     return data;
//   }
// }

// class FlexiblePriceIncrementType {
//   dynamic iD;
//   dynamic name;

//   FlexiblePriceIncrementType({this.iD, this.name});

//   FlexiblePriceIncrementType.fromJson(Map<String, dynamic> json) {
//     iD = json['ID'];
//     name = json['Name'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['ID'] = iD;
//     data['Name'] = name;
//     return data;
//   }
// }