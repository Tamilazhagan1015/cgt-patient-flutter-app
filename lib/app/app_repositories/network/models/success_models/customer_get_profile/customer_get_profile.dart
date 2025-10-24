class CustomerGetProfile {
  final List<String>? argumentErrors;
  final int? errorCode;
  final String? errorMessage;
  final dynamic isSuccess;
  final CustomerWrapper? customer;

  CustomerGetProfile({
    this.argumentErrors,
    this.errorCode,
    this.errorMessage,
    this.isSuccess,
    this.customer,
  });

  factory CustomerGetProfile.fromJson(Map<String, dynamic> json) => CustomerGetProfile(
        argumentErrors: json['ArgumentErrors'] is List // Check if it's a List
            ? (json['ArgumentErrors'] as List)
                .cast<String>() // Cast to List<String>
            : null, // Set to null if not a List
        errorCode: json['ErrorCode'] as int?,
        errorMessage: json['ErrorMessage'] as String?,
        isSuccess: json['IsSuccess'],
        customer: json['Customer'] != null
            ? CustomerWrapper.fromJson(json['Customer'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'ArgumentErrors': argumentErrors,
        'ErrorCode': errorCode,
        'ErrorMessage': errorMessage,
        'IsSuccess': isSuccess,
        'Customer': customer?.toJson(),
      };
}

class CustomerWrapper {
  final Customer? customer;
  final int? customerID;

  CustomerWrapper({
    this.customer,
    this.customerID,
  });

  factory CustomerWrapper.fromJson(Map<String, dynamic> json) =>
      CustomerWrapper(
        customer: json['Customer'] != null
            ? Customer.fromJson(json['Customer'])
            : null,
        customerID: json['CustomerID'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'Customer': customer?.toJson(),
        'CustomerID': customerID,
      };
}

class Customer {
  final Address? address;
  final String? cellPhone;
  final String? email;
  final String? firstName;
  final int? id;
  final String? lastName;
  final Gender? gender;
  final String? dateOfBirth;
  final String? dateOfBirthOffset;

  Customer({
    this.address,
    this.cellPhone,
    this.email,
    this.firstName,
    this.id,
    this.lastName,
    this.gender,
    this.dateOfBirth,
    this.dateOfBirthOffset,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        address:
            json['Address'] != null ? Address.fromJson(json['Address']) : null,
        cellPhone: json['CellPhone'] as String?,
        email: json['Email'] as String?,
        firstName: json['FirstName'] as String?,
        id: json['ID'] as int?,
        lastName: json['LastName'] as String?,
        gender: json['Gender'] != null ? Gender.fromJson(json['Gender']) : null,
        dateOfBirth: json['DateOfBirth'] as String?,
        dateOfBirthOffset: json['DateOfBirthOffset'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'Address': address?.toJson(),
        'CellPhone': cellPhone,
        'Email': email,
        'FirstName': firstName,
        'ID': id,
        'LastName': lastName,
        'Gender': gender?.toJson(),
        'DateOfBirth': dateOfBirth,
        'DateOfBirthOffset': dateOfBirthOffset,
      };
}

class Address {
  final String? city;
  final Country? country;
  final String? state;
  final String? street1;
  final String? street2;
  final String? zip;

  Address({
    this.city,
    this.country,
    this.state,
    this.street1,
    this.street2,
    this.zip,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        city: json['City'] as String?,
        country:
            json['Country'] != null ? Country.fromJson(json['Country']) : null,
        state: json['State'] as String?,
        street1: json['Street1'] as String?,
        street2: json['Street2'] as String?,
        zip: json['Zip'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'City': city,
        'Country': country?.toJson(),
        'State': state,
        'Street1': street1,
        'Street2': street2,
        'Zip': zip,
      };
}

class Country {
  final int? id;
  final String? name;

  Country({
    this.id,
    this.name,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        id: json['ID'] as int?,
        name: json['Name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'ID': id,
        'Name': name,
      };
}

class Gender {
  final int? id;
  final String? name;

  Gender({
    this.id,
    this.name,
  });

  factory Gender.fromJson(Map<String, dynamic> json) => Gender(
        id: json['ID'] as int?,
        name: json['Name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'ID': id,
        'Name': name,
      };
}
