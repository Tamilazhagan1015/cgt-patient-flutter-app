class CustomerAppointmentBookingModel {
  dynamic argumentErrors;
  dynamic errorCode;
  dynamic errorMessage;
  bool? isSuccess;
  Appointment? appointment;

  CustomerAppointmentBookingModel(
      {this.argumentErrors,
        this.errorCode,
        this.errorMessage,
        this.isSuccess,
        this.appointment});

  CustomerAppointmentBookingModel.fromJson(Map<String, dynamic> json) {
    argumentErrors = json['ArgumentErrors'];
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
    isSuccess = json['IsSuccess'];
    appointment = json['Appointment'] != null
        ? Appointment.fromJson(json['Appointment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ArgumentErrors'] = argumentErrors;
    data['ErrorCode'] = errorCode;
    data['ErrorMessage'] = errorMessage;
    data['IsSuccess'] = isSuccess;
    if (appointment != null) {
      data['Appointment'] = appointment!.toJson();
    }
    return data;
  }
}

class Appointment {
  String? bookingNumber;
  bool? confirmable;
  String? endDateTime;
  FinalTotal? finalTotal;
  dynamic iD;
  bool? isCancelled;
  bool? isNoShow;
  dynamic locationID;
  String? startDateTime;
  Status? status;
  bool? canTakePayment;
  String? dateCreated;
  bool? belongsToEnrollment;
  dynamic orderID;
  String? startDateTimeOffset;
  String? endDateTimeOffset;
  String? dateCreatedOffset;
  AppointmentPayment? appointmentPayment;
  List<AppointmentTreatments>? appointmentTreatments;
  Customer? customer;
  dynamic invoiceID;
  Treatment? treatment;
  dynamic groupAppointmentID;
  String? bookedDateTime;
  List<dynamic>? addOnItems;
  dynamic child;
  String? bookedDateTimeOffset;

  Appointment(
      {this.bookingNumber,
        this.confirmable,
        this.endDateTime,
        this.finalTotal,
        this.iD,
        this.isCancelled,
        this.isNoShow,
        this.locationID,
        this.startDateTime,
        this.status,
        this.canTakePayment,
        this.dateCreated,
        this.belongsToEnrollment,
        this.orderID,
        this.startDateTimeOffset,
        this.endDateTimeOffset,
        this.dateCreatedOffset,
        this.appointmentPayment,
        this.appointmentTreatments,
        this.customer,
        this.invoiceID,
        this.treatment,
        this.groupAppointmentID,
        this.bookedDateTime,
        this.addOnItems,
        this.child,
        this.bookedDateTimeOffset});

  Appointment.fromJson(Map<String, dynamic> json) {
    bookingNumber = json['BookingNumber'];
    confirmable = json['Confirmable'];
    endDateTime = json['EndDateTime'];
    finalTotal = json['FinalTotal'] != null
        ? FinalTotal.fromJson(json['FinalTotal'])
        : null;
    iD = json['ID'];
    isCancelled = json['IsCancelled'];
    isNoShow = json['IsNoShow'];
    locationID = json['LocationID'];
    startDateTime = json['StartDateTime'];
    status =
    json['Status'] != null ? Status.fromJson(json['Status']) : null;
    canTakePayment = json['CanTakePayment'];
    dateCreated = json['DateCreated'];
    belongsToEnrollment = json['BelongsToEnrollment'];
    orderID = json['OrderID'];
    startDateTimeOffset = json['StartDateTimeOffset'];
    endDateTimeOffset = json['EndDateTimeOffset'];
    dateCreatedOffset = json['DateCreatedOffset'];
    appointmentPayment = json['AppointmentPayment'] != null
        ? AppointmentPayment.fromJson(json['AppointmentPayment'])
        : null;
    if (json['AppointmentTreatments'] != null) {
      appointmentTreatments = <AppointmentTreatments>[];
      json['AppointmentTreatments'].forEach((v) {
        appointmentTreatments!.add(AppointmentTreatments.fromJson(v));
      });
    }
    customer = json['Customer'] != null
        ? Customer.fromJson(json['Customer'])
        : null;
    invoiceID = json['InvoiceID'];
    treatment = json['Treatment'] != null
        ? Treatment.fromJson(json['Treatment'])
        : null;
    groupAppointmentID = json['GroupAppointmentID'];
    bookedDateTime = json['BookedDateTime'];
    if (json['AddOnItems'] != null) {
      addOnItems = json['AddOnItems'] is List ? json['AddOnItems'] : [];
    } else {
      addOnItems = [];
    }
    child = json['Child'];
    bookedDateTimeOffset = json['BookedDateTimeOffset'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BookingNumber'] = bookingNumber;
    data['Confirmable'] = confirmable;
    data['EndDateTime'] = endDateTime;
    if (finalTotal != null) {
      data['FinalTotal'] = finalTotal!.toJson();
    }
    data['ID'] = iD;
    data['IsCancelled'] = isCancelled;
    data['IsNoShow'] = isNoShow;
    data['LocationID'] = locationID;
    data['StartDateTime'] = startDateTime;
    if (status != null) {
      data['Status'] = status!.toJson();
    }
    data['CanTakePayment'] = canTakePayment;
    data['DateCreated'] = dateCreated;
    data['BelongsToEnrollment'] = belongsToEnrollment;
    data['OrderID'] = orderID;
    data['StartDateTimeOffset'] = startDateTimeOffset;
    data['EndDateTimeOffset'] = endDateTimeOffset;
    data['DateCreatedOffset'] = dateCreatedOffset;
    if (appointmentPayment != null) {
      data['AppointmentPayment'] = appointmentPayment!.toJson();
    }
    if (appointmentTreatments != null) {
      data['AppointmentTreatments'] =
          appointmentTreatments!.map((v) => v.toJson()).toList();
    }
    if (customer != null) {
      data['Customer'] = customer!.toJson();
    }
    data['InvoiceID'] = invoiceID;
    if (treatment != null) {
      data['Treatment'] = treatment!.toJson();
    }
    data['GroupAppointmentID'] = groupAppointmentID;
    data['BookedDateTime'] = bookedDateTime;
    if (addOnItems != null) {
      data['AddOnItems'] = addOnItems!.map((v) => v.toJson()).toList();
    }
    data['Child'] = child;
    data['BookedDateTimeOffset'] = bookedDateTimeOffset;
    return data;
  }
}

class FinalTotal {
  double? amount;
  String? currencyCode;

  FinalTotal({this.amount, this.currencyCode});

  FinalTotal.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    currencyCode = json['CurrencyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Amount'] = amount;
    data['CurrencyCode'] = currencyCode;
    return data;
  }
}

class Status {
  dynamic iD;
  String? name;

  Status({this.iD, this.name});

  Status.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    name = json['Name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['Name'] = name;
    return data;
  }
}

class AppointmentPayment {
  dynamic couponCode;
  dynamic paymentItem;

  AppointmentPayment({this.couponCode, this.paymentItem});

  AppointmentPayment.fromJson(Map<String, dynamic> json) {
    couponCode = json['CouponCode'];
    paymentItem = json['PaymentItem'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CouponCode'] = couponCode;
    data['PaymentItem'] = paymentItem;
    return data;
  }
}

class AppointmentTreatments {
  dynamic appointmentID;
  DynamicPrice? dynamicPrice;
  String? endDateTime;
  dynamic iD;
  String? startDateTime;
  dynamic fullStayGroupID;
  dynamic sharedRoomGroupID;
  dynamic childID;
  dynamic childName;
  String? startDateTimeOffset;
  String? endDateTimeOffset;
  bool? employeeWasRequested;
  dynamic genderPreferenceFemale;
  dynamic guest;
  Treatment? treatment;
  dynamic treatmentDuration;
  Employee? employee;
  dynamic employee2;

  AppointmentTreatments(
      {this.appointmentID,
        this.dynamicPrice,
        this.endDateTime,
        this.iD,
        this.startDateTime,
        this.fullStayGroupID,
        this.sharedRoomGroupID,
        this.childID,
        this.childName,
        this.startDateTimeOffset,
        this.endDateTimeOffset,
        this.employeeWasRequested,
        this.genderPreferenceFemale,
        this.guest,
        this.treatment,
        this.treatmentDuration,
        this.employee,
        this.employee2});

  AppointmentTreatments.fromJson(Map<String, dynamic> json) {
    appointmentID = json['AppointmentID'];
    dynamicPrice = json['DynamicPrice'] != null
        ? DynamicPrice.fromJson(json['DynamicPrice'])
        : null;
    endDateTime = json['EndDateTime'];
    iD = json['ID'];
    startDateTime = json['StartDateTime'];
    fullStayGroupID = json['FullStayGroupID'];
    sharedRoomGroupID = json['SharedRoomGroupID'];
    childID = json['ChildID'];
    childName = json['ChildName'];
    startDateTimeOffset = json['StartDateTimeOffset'];
    endDateTimeOffset = json['EndDateTimeOffset'];
    employeeWasRequested = json['EmployeeWasRequested'];
    genderPreferenceFemale = json['GenderPreferenceFemale'];
    guest = json['Guest'];
    treatment = json['Treatment'] != null
        ? Treatment.fromJson(json['Treatment'])
        : null;
    treatmentDuration = json['TreatmentDuration'];
    employee = json['Employee'] != null
        ? Employee.fromJson(json['Employee'])
        : null;
    employee2 = json['Employee2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AppointmentID'] = appointmentID;
    if (dynamicPrice != null) {
      data['DynamicPrice'] = dynamicPrice!.toJson();
    }
    data['EndDateTime'] = endDateTime;
    data['ID'] = iD;
    data['StartDateTime'] = startDateTime;
    data['FullStayGroupID'] = fullStayGroupID;
    data['SharedRoomGroupID'] = sharedRoomGroupID;
    data['ChildID'] = childID;
    data['ChildName'] = childName;
    data['StartDateTimeOffset'] = startDateTimeOffset;
    data['EndDateTimeOffset'] = endDateTimeOffset;
    data['EmployeeWasRequested'] = employeeWasRequested;
    data['GenderPreferenceFemale'] = genderPreferenceFemale;
    data['Guest'] = guest;
    if (treatment != null) {
      data['Treatment'] = treatment!.toJson();
    }
    data['TreatmentDuration'] = treatmentDuration;
    if (employee != null) {
      data['Employee'] = employee!.toJson();
    }
    data['Employee2'] = employee2;
    return data;
  }
}

  class DynamicPrice {
    FinalTotal? discount;
    FinalTotal? finalPrice;
    FinalTotal? originalPrice;
    List<dynamic>? specials;
    dynamic specialsSummary;
    bool? isFinalPriceOverriden;
    dynamic overrideReasonID;
    FinalTotal? receiptDisplayPrice;
    FinalTotal? originalTagPrice;
    TrackDynamicPrice? trackDynamicPrice;

    DynamicPrice(
        {this.discount,
          this.finalPrice,
          this.originalPrice,
          this.specials,
          this.specialsSummary,
          this.isFinalPriceOverriden,
          this.overrideReasonID,
          this.receiptDisplayPrice,
          this.originalTagPrice,
          this.trackDynamicPrice});

    DynamicPrice.fromJson(Map<String, dynamic> json) {
      discount = json['Discount'] != null
          ? FinalTotal.fromJson(json['Discount'])
          : null;
      finalPrice = json['FinalPrice'] != null
          ? FinalTotal.fromJson(json['FinalPrice'])
          : null;
      originalPrice = json['OriginalPrice'] != null
          ? FinalTotal.fromJson(json['OriginalPrice'])
          : null;
      if (json['Specials'] != null) {
        specials = json['Specials'].map((v) => v).toList();
      }
      specialsSummary = json['SpecialsSummary'];
      isFinalPriceOverriden = json['IsFinalPriceOverriden'];
      overrideReasonID = json['OverrideReasonID'];
      receiptDisplayPrice = json['ReceiptDisplayPrice'] != null
          ? FinalTotal.fromJson(json['ReceiptDisplayPrice'])
          : null;
      originalTagPrice = json['OriginalTagPrice'] != null
          ? FinalTotal.fromJson(json['OriginalTagPrice'])
          : null;
      trackDynamicPrice = json['TrackDynamicPrice'] != null
          ? TrackDynamicPrice.fromJson(json['TrackDynamicPrice'])
          : null;
    }

    Map<String, dynamic> toJson() {
      final Map<String, dynamic> data = <String, dynamic>{};
      if (discount != null) {
        data['Discount'] = discount!.toJson();
      }
      if (finalPrice != null) {
        data['FinalPrice'] = finalPrice!.toJson();
      }
      if (originalPrice != null) {
        data['OriginalPrice'] = originalPrice!.toJson();
      }
      if (specials != null) {
        data['Specials'] = specials!.map((v) => v.toJson()).toList();
      }
      data['SpecialsSummary'] = specialsSummary;
      data['IsFinalPriceOverriden'] = isFinalPriceOverriden;
      data['OverrideReasonID'] = overrideReasonID;
      if (receiptDisplayPrice != null) {
        data['ReceiptDisplayPrice'] = receiptDisplayPrice!.toJson();
      }
      if (originalTagPrice != null) {
        data['OriginalTagPrice'] = originalTagPrice!.toJson();
      }
      if (trackDynamicPrice != null) {
        data['TrackDynamicPrice'] = trackDynamicPrice!.toJson();
      }
      return data;
    }
  }

class TrackDynamicPrice {
  dynamic trackCampaignID;

  TrackDynamicPrice({this.trackCampaignID});

  TrackDynamicPrice.fromJson(Map<String, dynamic> json) {
    trackCampaignID = json['TrackCampaignID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TrackCampaignID'] = trackCampaignID;
    return data;
  }
}

class Treatment {
  bool? allowCustomersToBookOnline;
  dynamic billableItemID;
  Status? category;
  dynamic depositOptions;
  String? description;
  String? displayName;
  dynamic iD;
  bool? isActive;
  bool? isDeleted;
  String? name;
  FinalTotal? price;
  Status? subCategory;
  dynamic totalDuration;
  dynamic treatmentDuration;
  dynamic imageURL;
  Status? durationType;
  FlexiblePriceIncrementType? flexiblePriceIncrementType;
  bool? isBoundingService;
  bool? isFlexiblePrice;
  bool? isSharedService;
  dynamic maxTreatmentDuration;
  dynamic minTreatmentDuration;
  dynamic sharedRoomGuestCount;
  dynamic colorCode;
  bool? doesNotRequireStaff;
  bool? isForCouples;
  dynamic availableInAdvance;
  String? dateCreated;
  String? dateLastModified;
  Status? availableInAdvanceDateUnitType;
  FlexiblePriceIncrementType? customerRecordType;
  bool? isClass;
  dynamic customerTypeID;
  String? customerTypeName;
  bool? requiresTwoTechnicians;
  String? dateCreatedOffset;
  String? dateLastModifiedOffset;
  Status? onlineMenuType;
  bool? isVerifiedVisibleInOnlineBooking;
  dynamic employeeTreatments;

  Treatment(
      {this.allowCustomersToBookOnline,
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
        this.employeeTreatments});

  Treatment.fromJson(Map<String, dynamic> json) {
    allowCustomersToBookOnline = json['AllowCustomersToBookOnline'];
    billableItemID = json['BillableItemID'];
    category =
    json['Category'] != null ? Status.fromJson(json['Category']) : null;
    depositOptions = json['DepositOptions'];
    description = json['Description'];
    displayName = json['DisplayName'];
    iD = json['ID'];
    isActive = json['IsActive'];
    isDeleted = json['IsDeleted'];
    name = json['Name'];
    price =
    json['Price'] != null ? FinalTotal.fromJson(json['Price']) : null;
    subCategory = json['SubCategory'] != null
        ? Status.fromJson(json['SubCategory'])
        : null;
    totalDuration = json['TotalDuration'];
    treatmentDuration = json['TreatmentDuration'];
    imageURL = json['ImageURL'];
    durationType = json['DurationType'] != null
        ? Status.fromJson(json['DurationType'])
        : null;
    flexiblePriceIncrementType = json['FlexiblePriceIncrementType'] != null
        ? FlexiblePriceIncrementType.fromJson(
        json['FlexiblePriceIncrementType'])
        : null;
    isBoundingService = json['IsBoundingService'];
    isFlexiblePrice = json['IsFlexiblePrice'];
    isSharedService = json['IsSharedService'];
    maxTreatmentDuration = json['MaxTreatmentDuration'];
    minTreatmentDuration = json['MinTreatmentDuration'];
    sharedRoomGuestCount = json['SharedRoomGuestCount'];
    colorCode = json['ColorCode'];
    doesNotRequireStaff = json['DoesNotRequireStaff'];
    isForCouples = json['IsForCouples'];
    availableInAdvance = json['AvailableInAdvance'];
    dateCreated = json['DateCreated'];
    dateLastModified = json['DateLastModified'];
    availableInAdvanceDateUnitType =
    json['AvailableInAdvanceDateUnitType'] != null
        ? Status.fromJson(json['AvailableInAdvanceDateUnitType'])
        : null;
    customerRecordType = json['CustomerRecordType'] != null
        ? FlexiblePriceIncrementType.fromJson(json['CustomerRecordType'])
        : null;
    isClass = json['IsClass'];
    customerTypeID = json['CustomerTypeID'];
    customerTypeName = json['CustomerTypeName'];
    requiresTwoTechnicians = json['RequiresTwoTechnicians'];
    dateCreatedOffset = json['DateCreatedOffset'];
    dateLastModifiedOffset = json['DateLastModifiedOffset'];
    onlineMenuType = json['OnlineMenuType'] != null
        ? Status.fromJson(json['OnlineMenuType'])
        : null;
    isVerifiedVisibleInOnlineBooking = json['IsVerifiedVisibleInOnlineBooking'];
    employeeTreatments = json['EmployeeTreatments'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AllowCustomersToBookOnline'] = allowCustomersToBookOnline;
    data['BillableItemID'] = billableItemID;
    if (category != null) {
      data['Category'] = category!.toJson();
    }
    data['DepositOptions'] = depositOptions;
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
      data['FlexiblePriceIncrementType'] =
          flexiblePriceIncrementType!.toJson();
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
    data['IsVerifiedVisibleInOnlineBooking'] =
        isVerifiedVisibleInOnlineBooking;
    data['EmployeeTreatments'] = employeeTreatments;
    return data;
  }
}

class FlexiblePriceIncrementType {
  dynamic iD;
  dynamic name;

  FlexiblePriceIncrementType({this.iD, this.name});

  FlexiblePriceIncrementType.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    name = json['Name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['Name'] = name;
    return data;
  }
}

class Employee {
  String? displayName;
  String? firstName;
  Status? gender;
  dynamic iD;
  String? lastName;
  dynamic locationID;
  String? photo;
  dynamic profileDescription;
  dynamic rank;
  dynamic type;

  Employee(
      {this.displayName,
        this.firstName,
        this.gender,
        this.iD,
        this.lastName,
        this.locationID,
        this.photo,
        this.profileDescription,
        this.rank,
        this.type});

  Employee.fromJson(Map<String, dynamic> json) {
    displayName = json['DisplayName'];
    firstName = json['FirstName'];
    gender =
    json['Gender'] != null ? Status.fromJson(json['Gender']) : null;
    iD = json['ID'];
    lastName = json['LastName'];
    locationID = json['LocationID'];
    photo = json['Photo'];
    profileDescription = json['ProfileDescription'];
    rank = json['Rank'];
    type = json['Type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DisplayName'] = displayName;
    data['FirstName'] = firstName;
    if (gender != null) {
      data['Gender'] = gender!.toJson();
    }
    data['ID'] = iD;
    data['LastName'] = lastName;
    data['LocationID'] = locationID;
    data['Photo'] = photo;
    data['ProfileDescription'] = profileDescription;
    data['Rank'] = rank;
    data['Type'] = type;
    return data;
  }
}

class Customer {
  Address? address;
  bool? allowReceiveEmails;
  bool? allowReceivePromotionalEmails;
  bool? allowReceiveSMS;
  String? cellPhone;
  CreditCard? creditCard;
  List<CustomerCreditCards>? customerCreditCards;
  String? dateCreated;
  String? email;
  String? firstName;
  String? gUID;
  bool? hasActiveMembership;
  String? homePhone;
  dynamic iD;
  String? lastName;
  dynamic originationID;
  bool? requestedToBeForgotten;
  String? workPhone;
  String? dateLastModified;
  dynamic workPhoneExt;
  dynamic hasUnpaidAppointments;
  Address? shippingAddress;
  dynamic canBeDeleted;
  FlexiblePriceIncrementType? customerRecordType;
  String? dateCreatedOffset;
  String? dateLastModifiedOffset;
  dynamic preferredTipAmount;
  Status? gender;
  dynamic mobilePhoneCarrierID;
  Status? preferredCommunicationMethod;
  dynamic customerFieldValues;
  dynamic bookingAlert;
  dynamic checkInAlert;
  dynamic checkOutAlert;
  FlexiblePriceIncrementType? preferredStaffGender;
  dynamic preferredStaffMemberID;
  dynamic loyaltyPoints;
  dynamic loyaltyRewards;
  String? dateOfBirth;
  String? dateOfBirthOffset;

  Customer(
      {this.address,
        this.allowReceiveEmails,
        this.allowReceivePromotionalEmails,
        this.allowReceiveSMS,
        this.cellPhone,
        this.creditCard,
        this.customerCreditCards,
        this.dateCreated,
        this.email,
        this.firstName,
        this.gUID,
        this.hasActiveMembership,
        this.homePhone,
        this.iD,
        this.lastName,
        this.originationID,
        this.requestedToBeForgotten,
        this.workPhone,
        this.dateLastModified,
        this.workPhoneExt,
        this.hasUnpaidAppointments,
        this.shippingAddress,
        this.canBeDeleted,
        this.customerRecordType,
        this.dateCreatedOffset,
        this.dateLastModifiedOffset,
        this.preferredTipAmount,
        this.gender,
        this.mobilePhoneCarrierID,
        this.preferredCommunicationMethod,
        this.customerFieldValues,
        this.bookingAlert,
        this.checkInAlert,
        this.checkOutAlert,
        this.preferredStaffGender,
        this.preferredStaffMemberID,
        this.loyaltyPoints,
        this.loyaltyRewards,
        this.dateOfBirth,
        this.dateOfBirthOffset});

  Customer.fromJson(Map<String, dynamic> json) {
    address =
    json['Address'] != null ? Address.fromJson(json['Address']) : null;
    allowReceiveEmails = json['AllowReceiveEmails'];
    allowReceivePromotionalEmails = json['AllowReceivePromotionalEmails'];
    allowReceiveSMS = json['AllowReceiveSMS'];
    cellPhone = json['CellPhone'];
    creditCard = json['CreditCard'] != null
        ? CreditCard.fromJson(json['CreditCard'])
        : null;
    if (json['CustomerCreditCards'] != null) {
      customerCreditCards = <CustomerCreditCards>[];
      json['CustomerCreditCards'].forEach((v) {
        customerCreditCards!.add(CustomerCreditCards.fromJson(v));
      });
    }
    dateCreated = json['DateCreated'];
    email = json['Email'];
    firstName = json['FirstName'];
    gUID = json['GUID'];
    hasActiveMembership = json['HasActiveMembership'];
    homePhone = json['HomePhone'];
    iD = json['ID'];
    lastName = json['LastName'];
    originationID = json['OriginationID'];
    requestedToBeForgotten = json['RequestedToBeForgotten'];
    workPhone = json['WorkPhone'];
    dateLastModified = json['DateLastModified'];
    workPhoneExt = json['WorkPhoneExt'];
    hasUnpaidAppointments = json['HasUnpaidAppointments'];
    shippingAddress = json['ShippingAddress'] != null
        ? Address.fromJson(json['ShippingAddress'])
        : null;
    canBeDeleted = json['CanBeDeleted'];
    customerRecordType = json['CustomerRecordType'] != null
        ? FlexiblePriceIncrementType.fromJson(json['CustomerRecordType'])
        : null;
    dateCreatedOffset = json['DateCreatedOffset'];
    dateLastModifiedOffset = json['DateLastModifiedOffset'];
    preferredTipAmount = json['PreferredTipAmount'];
    gender =
    json['Gender'] != null ? Status.fromJson(json['Gender']) : null;
    mobilePhoneCarrierID = json['MobilePhoneCarrierID'];
    preferredCommunicationMethod = json['PreferredCommunicationMethod'] != null
        ? Status.fromJson(json['PreferredCommunicationMethod'])
        : null;
    customerFieldValues = json['CustomerFieldValues'];
    bookingAlert = json['BookingAlert'];
    checkInAlert = json['CheckInAlert'];
    checkOutAlert = json['CheckOutAlert'];
    preferredStaffGender = json['PreferredStaffGender'] != null
        ? FlexiblePriceIncrementType.fromJson(json['PreferredStaffGender'])
        : null;
    preferredStaffMemberID = json['PreferredStaffMemberID'];
    loyaltyPoints = json['LoyaltyPoints'];
    loyaltyRewards = json['LoyaltyRewards'];
    dateOfBirth = json['DateOfBirth'];
    dateOfBirthOffset = json['DateOfBirthOffset'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (address != null) {
      data['Address'] = address!.toJson();
    }
    data['AllowReceiveEmails'] = allowReceiveEmails;
    data['AllowReceivePromotionalEmails'] = allowReceivePromotionalEmails;
    data['AllowReceiveSMS'] = allowReceiveSMS;
    data['CellPhone'] = cellPhone;
    if (creditCard != null) {
      data['CreditCard'] = creditCard!.toJson();
    }
    if (customerCreditCards != null) {
      data['CustomerCreditCards'] =
          customerCreditCards!.map((v) => v.toJson()).toList();
    }
    data['DateCreated'] = dateCreated;
    data['Email'] = email;
    data['FirstName'] = firstName;
    data['GUID'] = gUID;
    data['HasActiveMembership'] = hasActiveMembership;
    data['HomePhone'] = homePhone;
    data['ID'] = iD;
    data['LastName'] = lastName;
    data['OriginationID'] = originationID;
    data['RequestedToBeForgotten'] = requestedToBeForgotten;
    data['WorkPhone'] = workPhone;
    data['DateLastModified'] = dateLastModified;
    data['WorkPhoneExt'] = workPhoneExt;
    data['HasUnpaidAppointments'] = hasUnpaidAppointments;
    if (shippingAddress != null) {
      data['ShippingAddress'] = shippingAddress!.toJson();
    }
    data['CanBeDeleted'] = canBeDeleted;
    if (customerRecordType != null) {
      data['CustomerRecordType'] = customerRecordType!.toJson();
    }
    data['DateCreatedOffset'] = dateCreatedOffset;
    data['DateLastModifiedOffset'] = dateLastModifiedOffset;
    data['PreferredTipAmount'] = preferredTipAmount;
    if (gender != null) {
      data['Gender'] = gender!.toJson();
    }
    data['MobilePhoneCarrierID'] = mobilePhoneCarrierID;
    if (preferredCommunicationMethod != null) {
      data['PreferredCommunicationMethod'] =
          preferredCommunicationMethod!.toJson();
    }
    data['CustomerFieldValues'] = customerFieldValues;
    data['BookingAlert'] = bookingAlert;
    data['CheckInAlert'] = checkInAlert;
    data['CheckOutAlert'] = checkOutAlert;
    if (preferredStaffGender != null) {
      data['PreferredStaffGender'] = preferredStaffGender!.toJson();
    }
    data['PreferredStaffMemberID'] = preferredStaffMemberID;
    data['LoyaltyPoints'] = loyaltyPoints;
    data['LoyaltyRewards'] = loyaltyRewards;
    data['DateOfBirth'] = dateOfBirth;
    data['DateOfBirthOffset'] = dateOfBirthOffset;
    return data;
  }
}

class Address {
  String? city;
  Status? country;
  String? state;
  String? street1;
  String? street2;
  String? zip;

  Address(
      {this.city,
        this.country,
        this.state,
        this.street1,
        this.street2,
        this.zip});

  Address.fromJson(Map<String, dynamic> json) {
    city = json['City'];
    country =
    json['Country'] != null ? Status.fromJson(json['Country']) : null;
    state = json['State'];
    street1 = json['Street1'];
    street2 = json['Street2'];
    zip = json['Zip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['City'] = city;
    if (country != null) {
      data['Country'] = country!.toJson();
    }
    data['State'] = state;
    data['Street1'] = street1;
    data['Street2'] = street2;
    data['Zip'] = zip;
    return data;
  }
}

class CreditCard {
  dynamic address;
  String? billingZip;
  String? expirationDate;
  String? expirationDateOffset;
  bool? isObfuscated;
  String? nameOnCard;
  String? number;
  dynamic securityCode;
  Status? type;
  dynamic iDynamoSwipeData;

  CreditCard(
      {this.address,
        this.billingZip,
        this.expirationDate,
        this.expirationDateOffset,
        this.isObfuscated,
        this.nameOnCard,
        this.number,
        this.securityCode,
        this.type,
        this.iDynamoSwipeData});

  CreditCard.fromJson(Map<String, dynamic> json) {
    address = json['Address'];
    billingZip = json['BillingZip'];
    expirationDate = json['ExpirationDate'];
    expirationDateOffset = json['ExpirationDateOffset'];
    isObfuscated = json['IsObfuscated'];
    nameOnCard = json['NameOnCard'];
    number = json['Number'];
    securityCode = json['SecurityCode'];
    type = json['Type'] != null ? Status.fromJson(json['Type']) : null;
    iDynamoSwipeData = json['iDynamoSwipeData'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Address'] = address;
    data['BillingZip'] = billingZip;
    data['ExpirationDate'] = expirationDate;
    data['ExpirationDateOffset'] = expirationDateOffset;
    data['IsObfuscated'] = isObfuscated;
    data['NameOnCard'] = nameOnCard;
    data['Number'] = number;
    data['SecurityCode'] = securityCode;
    if (type != null) {
      data['Type'] = type!.toJson();
    }
    data['iDynamoSwipeData'] = iDynamoSwipeData;
    return data;
  }
}

class CustomerCreditCards {
  CreditCard2? creditCard2;
  dynamic creditCardID;
  dynamic customerID;
  dynamic iD;
  bool? isCloverCardReAuthenticated;
  bool? isDefault;
  dynamic spaID;

  CustomerCreditCards(
      {this.creditCard2,
        this.creditCardID,
        this.customerID,
        this.iD,
        this.isCloverCardReAuthenticated,
        this.isDefault,
        this.spaID});

  CustomerCreditCards.fromJson(Map<String, dynamic> json) {
    creditCard2 = json['CreditCard'] != null
        ? CreditCard2.fromJson(json['CreditCard'])
        : null;
    creditCardID = json['CreditCardID'];
    customerID = json['CustomerID'];
    iD = json['ID'];
    isCloverCardReAuthenticated = json['IsCloverCardReAuthenticated'];
    isDefault = json['IsDefault'];
    spaID = json['SpaID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (creditCard2 != null) {
      data['CreditCard'] = creditCard2!.toJson();
    }
    data['CreditCardID'] = creditCardID;
    data['CustomerID'] = customerID;
    data['ID'] = iD;
    data['IsCloverCardReAuthenticated'] = isCloverCardReAuthenticated;
    data['IsDefault'] = isDefault;
    data['SpaID'] = spaID;
    return data;
  }
}

class CreditCard2 {
  Address2? address2;
  String? expirationDate;
  String? expirationDateOffset;
  bool? isObfuscated;
  String? nameOnCard;
  String? number;
  dynamic securityCode;
  Status? type;
  dynamic iDynamoSwipeData;

  CreditCard2(
      {this.address2,
        this.expirationDate,
        this.expirationDateOffset,
        this.isObfuscated,
        this.nameOnCard,
        this.number,
        this.securityCode,
        this.type,
        this.iDynamoSwipeData});

  CreditCard2.fromJson(Map<String, dynamic> json) {
    address2 =
    json['Address'] != null ? Address2.fromJson(json['Address']) : null;
    expirationDate = json['ExpirationDate'];
    expirationDateOffset = json['ExpirationDateOffset'];
    isObfuscated = json['IsObfuscated'];
    nameOnCard = json['NameOnCard'];
    number = json['Number'];
    securityCode = json['SecurityCode'];
    type = json['Type'] != null ? Status.fromJson(json['Type']) : null;
    iDynamoSwipeData = json['iDynamoSwipeData'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (address2 != null) {
      data['Address'] = address2!.toJson();
    }
    data['ExpirationDate'] = expirationDate;
    data['ExpirationDateOffset'] = expirationDateOffset;
    data['IsObfuscated'] = isObfuscated;
    data['NameOnCard'] = nameOnCard;
    data['Number'] = number;
    data['SecurityCode'] = securityCode;
    if (type != null) {
      data['Type'] = type!.toJson();
    }
    data['iDynamoSwipeData'] = iDynamoSwipeData;
    return data;
  }
}

class Address2 {
  dynamic city;
  Status? country;
  dynamic state;
  dynamic street1;
  dynamic street2;
  String? zip;

  Address2(
      {this.city,
        this.country,
        this.state,
        this.street1,
        this.street2,
        this.zip});

  Address2.fromJson(Map<String, dynamic> json) {
    city = json['City'];
    country =
    json['Country'] != null ? Status.fromJson(json['Country']) : null;
    state = json['State'];
    street1 = json['Street1'];
    street2 = json['Street2'];
    zip = json['Zip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['City'] = city;
    if (country != null) {
      data['Country'] = country!.toJson();
    }
    data['State'] = state;
    data['Street1'] = street1;
    data['Street2'] = street2;
    data['Zip'] = zip;
    return data;
  }
}