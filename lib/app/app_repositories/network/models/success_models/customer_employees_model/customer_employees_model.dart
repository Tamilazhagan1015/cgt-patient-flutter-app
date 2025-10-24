class CustomerEmployeesModel {
  dynamic argumentErrors;
  int? errorCode;
  dynamic errorMessage;
  bool? isSuccess;
  int? totalResultsCount;
  List<Results>? results;

  CustomerEmployeesModel(
      {this.argumentErrors,
        this.errorCode,
        this.errorMessage,
        this.isSuccess,
        this.totalResultsCount,
        this.results});

  CustomerEmployeesModel.fromJson(Map<String, dynamic> json) {
    argumentErrors = json['ArgumentErrors'];
    errorCode = json['ErrorCode'];
    errorMessage = json['ErrorMessage'];
    isSuccess = json['IsSuccess'];
    totalResultsCount = json['TotalResultsCount'];
    if (json['Results'] != null) {
      results = <Results>[];
      json['Results'].forEach((v) {
        results!.add(Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ArgumentErrors'] = argumentErrors;
    data['ErrorCode'] = errorCode;
    data['ErrorMessage'] = errorMessage;
    data['IsSuccess'] = isSuccess;
    data['TotalResultsCount'] = totalResultsCount;
    if (results != null) {
      data['Results'] = results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Results {
  String? displayName;
  String? firstName;
  Gender? gender;
  int? iD;
  String? lastName;
  int? locationID;
  String? photo;
  String? profileDescription;
  dynamic rank;
  int? type;

  Results(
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

  Results.fromJson(Map<String, dynamic> json) {
    displayName = json['DisplayName'];
    firstName = json['FirstName'];
    gender =
    json['Gender'] != null ? Gender.fromJson(json['Gender']) : null;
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

class Gender {
  int? iD;
  String? name;

  Gender({this.iD, this.name});

  Gender.fromJson(Map<String, dynamic> json) {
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