class CustomerLoginModel {
  String? accessToken;
  dynamic error;
  dynamic errorDescription;
  String? expiresIn;
  Customer? customer;
  dynamic locationID;

  CustomerLoginModel(
      {this.accessToken,
        this.error,
        this.errorDescription,
        this.expiresIn,
        this.customer,
        this.locationID});

  CustomerLoginModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    error = json['error'];
    errorDescription = json['error_description'];
    expiresIn = json['expires_in'];
    customer = json['Customer'] != null
        ? Customer.fromJson(json['Customer'])
        : null;
    locationID = json['LocationID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_token'] = accessToken;
    data['error'] = error;
    data['error_description'] = errorDescription;
    data['expires_in'] = expiresIn;
    if (customer != null) {
      data['Customer'] = customer!.toJson();
    }
    data['LocationID'] = locationID;
    return data;
  }
}

class Customer {
  CustomerDetails? customerDetails;
  dynamic customerID;

  Customer({this.customerDetails, this.customerID});

  Customer.fromJson(Map<String, dynamic> json) {
    customerDetails = json['Customer'] != null
        ? CustomerDetails.fromJson(json['Customer'])
        : null;
    customerID = json['CustomerID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (customerDetails != null) {
      data['Customer'] = customerDetails!.toJson();
    }
    data['CustomerID'] = customerID;
    return data;
  }
}

class CustomerDetails {
  CustomerAddress? customerAddress;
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
  Country? customerRecordType;
  String? dateCreatedOffset;
  String? dateLastModifiedOffset;
  dynamic preferredTipAmount;
  Country? gender;
  dynamic mobilePhoneCarrierID;
  Country? preferredCommunicationMethod;
  dynamic customerFieldValues;
  dynamic bookingAlert;
  dynamic checkInAlert;
  dynamic checkOutAlert;
  Country? preferredStaffGender;
  dynamic preferredStaffMemberID;
  dynamic loyaltyPoints;
  dynamic loyaltyRewards;
  String? dateOfBirth;
  String? dateOfBirthOffset;

  CustomerDetails(
      {this.customerAddress,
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

  CustomerDetails.fromJson(Map<String, dynamic> json) {
    customerAddress =
    json['Address'] != null ? CustomerAddress.fromJson(json['Address']) : null;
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
        ? Country.fromJson(json['CustomerRecordType'])
        : null;
    dateCreatedOffset = json['DateCreatedOffset'];
    dateLastModifiedOffset = json['DateLastModifiedOffset'];
    preferredTipAmount = json['PreferredTipAmount'];
    gender =
    json['Gender'] != null ? Country.fromJson(json['Gender']) : null;
    mobilePhoneCarrierID = json['MobilePhoneCarrierID'];
    preferredCommunicationMethod = json['PreferredCommunicationMethod'] != null
        ? Country.fromJson(json['PreferredCommunicationMethod'])
        : null;
    customerFieldValues = json['CustomerFieldValues'];
    bookingAlert = json['BookingAlert'];
    checkInAlert = json['CheckInAlert'];
    checkOutAlert = json['CheckOutAlert'];
    preferredStaffGender = json['PreferredStaffGender'] != null
        ? Country.fromJson(json['PreferredStaffGender'])
        : null;
    preferredStaffMemberID = json['PreferredStaffMemberID'];
    loyaltyPoints = json['LoyaltyPoints'];
    loyaltyRewards = json['LoyaltyRewards'];
    dateOfBirth = json['DateOfBirth'];
    dateOfBirthOffset = json['DateOfBirthOffset'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (customerAddress != null) {
      data['Address'] = customerAddress!.toJson();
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

class CustomerAddress {
  String? city;
  Country? country;
  String? state;
  String? street1;
  String? street2;
  String? zip;

  CustomerAddress(
      {this.city,
        this.country,
        this.state,
        this.street1,
        this.street2,
        this.zip});

  CustomerAddress.fromJson(Map<String, dynamic> json) {
    city = json['City'];
    country =
    json['Country'] != null ? Country.fromJson(json['Country']) : null;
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

class CustomerAddressCountry {
  dynamic iD;
  String? name;

  CustomerAddressCountry({this.iD, this.name});

  CustomerAddressCountry.fromJson(Map<String, dynamic> json) {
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

class DetailedCreditCard {
  dynamic address;
  String? billingZip;
  String? expirationDate;
  String? expirationDateOffset;
  bool? isObfuscated;
  String? nameOnCard;
  String? number;
  dynamic securityCode;
  Country? type;
  dynamic iDynamoSwipeData;

  DetailedCreditCard(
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

  DetailedCreditCard.fromJson(Map<String, dynamic> json) {
    address = json['Address'];
    billingZip = json['BillingZip'];
    expirationDate = json['ExpirationDate'];
    expirationDateOffset = json['ExpirationDateOffset'];
    isObfuscated = json['IsObfuscated'];
    nameOnCard = json['NameOnCard'];
    number = json['Number'];
    securityCode = json['SecurityCode'];
    type = json['Type'] != null ? Country.fromJson(json['Type']) : null;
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
  CreditCard? creditCard;
  dynamic creditCardID;
  dynamic customerID;
  dynamic iD;
  bool? isCloverCardReAuthenticated;
  bool? isDefault;
  dynamic spaID;

  CustomerCreditCards(
      {this.creditCard,
        this.creditCardID,
        this.customerID,
        this.iD,
        this.isCloverCardReAuthenticated,
        this.isDefault,
        this.spaID});

  CustomerCreditCards.fromJson(Map<String, dynamic> json) {
    creditCard = json['CreditCard'] != null
        ? CreditCard.fromJson(json['CreditCard'])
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
    if (creditCard != null) {
      data['CreditCard'] = creditCard!.toJson();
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

class CreditCard {
  Address? address;
  String? expirationDate;
  String? expirationDateOffset;
  bool? isObfuscated;
  String? nameOnCard;
  String? number;
  dynamic securityCode;
  Country? type;
  dynamic iDynamoSwipeData;

  CreditCard(
      {this.address,
        this.expirationDate,
        this.expirationDateOffset,
        this.isObfuscated,
        this.nameOnCard,
        this.number,
        this.securityCode,
        this.type,
        this.iDynamoSwipeData});

  CreditCard.fromJson(Map<String, dynamic> json) {
    address =
    json['Address'] != null ? Address.fromJson(json['Address']) : null;
    expirationDate = json['ExpirationDate'];
    expirationDateOffset = json['ExpirationDateOffset'];
    isObfuscated = json['IsObfuscated'];
    nameOnCard = json['NameOnCard'];
    number = json['Number'];
    securityCode = json['SecurityCode'];
    type = json['Type'] != null ? Country.fromJson(json['Type']) : null;
    iDynamoSwipeData = json['iDynamoSwipeData'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (address != null) {
      data['Address'] = address!.toJson();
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

class Address {
  dynamic city;
  Country? country;
  dynamic state;
  dynamic street1;
  dynamic street2;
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
    json['Country'] != null ? Country.fromJson(json['Country']) : null;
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

class Country {
  dynamic iD;
  dynamic name;

  Country({this.iD, this.name});

  Country.fromJson(Map<String, dynamic> json) {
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