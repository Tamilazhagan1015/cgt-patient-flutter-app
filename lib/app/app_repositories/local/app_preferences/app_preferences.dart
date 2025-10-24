import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var appPreferences = AppPreferences.appPreferences;

class AppPreferences {
  AppPreferences._();

  static final AppPreferences appPreferences = AppPreferences._();

  SharedPreferences? sharedPreferences;

  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

// Clear All Preferences
  Future<void> clearAllPreferences() async {
    await sharedPreferences?.setString(_customerFirstNameKey, "Guest");
    await sharedPreferences?.setString(_customerLastNameKey, "User");
    await sharedPreferences?.setBool(_isUserLoggedKey, false);

    await sharedPreferences?.setBool(_isUserHasMembershipKey, false);
    await sharedPreferences?.setInt(_customerID, 0);
  }

  static const String _accessTokenKey = 'accessToken';
  static const String _guestLoginAccessTokenKey = 'guestLoginAccessTokenKey';
  static const String _loginRememberMeCheckboxKey =
      'loginRememberMeCheckboxKey';
  static const String _isUserLoggedKey = 'isUserLoggedKey';
  static const String _customerFirstNameKey = 'customerFirstNameKey';
  static const String _customerLastNameKey = 'customerLastNameKey';
  static const String _customerEmailKey = 'customerEmailKey';
  static const String _customerPhoneNumberKey = 'customerPhoneNumberKey';

  static const String _customerID = 'customerID';
  static const String _environmentID = 'environmentID';

  static const String _isUserHasMembershipKey = 'isUserHasMembershipKey';

  // Store Customer First Name
  Future<void> setCustomerFirstName({required String customerFirstName}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(
          _customerFirstNameKey, customerFirstName);
    }
  }

  // Get Customer First Name
  String? getCustomerFirstName() {
    return sharedPreferences?.getString(_customerFirstNameKey);
  }

  // Store Customer Last Name
  Future<void> setCustomerLastName({required String customerLastName}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(
          _customerLastNameKey, customerLastName);
    }
  }

  // Get Customer Last Name
  String? getCustomerLastName() {
    return sharedPreferences?.getString(_customerLastNameKey);
  }

  // Store Customer Email
  Future<void> setCustomerEmail({required String customerEmail}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(_customerEmailKey, customerEmail);
    }
  }

  // Get Customer Email
  String? getCustomerEmail() {
    return sharedPreferences?.getString(_customerEmailKey);
  }

// Store CustomerID
  Future<void> setCustomerID({required int customerID}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setInt(_customerID, customerID);
    }
  }

  // Get CustomerID
  int? getCustomerID() {
    return sharedPreferences?.getInt(_customerID);
  }

  // Store Environment Id
  Future<void> setEnvironmentID({required int environmentId}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setInt(_environmentID, environmentId);
    }
  }

  // Get Environment Id
  int? getEnvironmentID() {
    return sharedPreferences?.getInt(_environmentID);
  }

  // Store Customer Phone Number
  Future<void> setCustomerPhoneNumber(
      {required String customerPhoneNumber}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(
          _customerPhoneNumberKey, customerPhoneNumber);
    }
  }

  // Get Customer Phone Number
  String? getCustomerPhoneNumber() {
    return sharedPreferences?.getString(_customerPhoneNumberKey);
  }

  // Store Access Token
  Future<void> setAccessToken({required String accessToken}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(_accessTokenKey, accessToken);
    }
  }

  // Get Access Token
  String? getAccessToken() {
    return sharedPreferences?.getString(_accessTokenKey);
  }

  // Store Guest Login Access Token
  Future<void> setGuestLoginAccessToken(
      {required String guestLoginAccessToken}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(
          _guestLoginAccessTokenKey, guestLoginAccessToken);
    }
  }

  // Get Guest Login Access Token
  String? getGuestLoginAccessToken() {
    return sharedPreferences?.getString(_guestLoginAccessTokenKey);
  }

  // Store User Logged In Status
  Future<void> setUserLoggedInStatus({required bool isUserLoggedIn}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setBool(_isUserLoggedKey, isUserLoggedIn);
    }
  }

  // Get User Logged In Status
  bool? getUserLoggedInStatus() {
    return sharedPreferences?.getBool(_isUserLoggedKey);
  }

// Store User Membership Status
  Future<void> setUserMembershipStatus(
      {required bool isUserHasMembership}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setBool(
          _isUserHasMembershipKey, isUserHasMembership);
    }
  }

  // Get User Membership Status
  bool? getUserMembershipStatus() {
    return sharedPreferences?.getBool(_isUserHasMembershipKey);
  }

  // Store Login Remember Me Checkbox
  Future<void> setLoginRememberMeCheckbox(
      {required bool isRememberMeCheckboxChecked}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setBool(
          _loginRememberMeCheckboxKey, isRememberMeCheckboxChecked);
    }
  }

  // Get Login Remember Me Checkbox
  bool? getLoginRememberMeCheckbox() {
    return sharedPreferences?.getBool(_loginRememberMeCheckboxKey);
  }

//User data
// Add these methods to your AppPreferences class

  Future<void> setFontType({required String fontType}) async {
    await sharedPreferences?.setString('font_type', fontType);
  }

  Future<String?> getFontType() async {
    return sharedPreferences?.getString('font_type');
  }

  Future<void> setInitials({required String initials}) async {
    await sharedPreferences?.setString('initials', initials);
  }

  Future<String?> getInitials() async {
    return sharedPreferences?.getString('initials');
  }

  Future<void> setInitialFontType({required String initialFontType}) async {
    await sharedPreferences?.setString('initial_font_type', initialFontType);
  }

  Future<String?> getInitialFontType() async {
    return sharedPreferences?.getString('initial_font_type');
  }

  Future<void> setReferralCode({required String referralCode}) async {
    await sharedPreferences?.setString('referral_code', referralCode);
  }

  Future<String?> getReferralCode() async {
    return sharedPreferences?.getString('referral_code');
  }

  Future<void> setReferredBy({required String referredBy}) async {
    await sharedPreferences?.setString('referred_by', referredBy);
  }

  Future<String?> getReferredBy() async {
    return sharedPreferences?.getString('referred_by');
  }

// Add these missing methods to your AppPreferences class

// For customerName
  Future<void> setCustomerName({required String customerName}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString('customerName', customerName);
    }
  }

  String? getCustomerName() {
    return sharedPreferences?.getString('customerName');
  }

// For referredByCode
  Future<void> setReferredByCode({String? referredByCode}) async {
    if (sharedPreferences != null && referredByCode != null) {
      await sharedPreferences?.setString('referredByCode', referredByCode);
    }
  }

  String? getReferredByCode() {
    return sharedPreferences?.getString('referredByCode');
  }

// For rewardedPoints
  Future<void> setRewardedPoints({String? rewardedPoints}) async {
    if (sharedPreferences != null && rewardedPoints != null) {
      await sharedPreferences?.setString('rewardedPoints', rewardedPoints);
    }
  }

  String? getRewardedPoints() {
    return sharedPreferences?.getString('rewardedPoints');
  }

// For rewardPoints
  Future<void> setRewardPoints({required String rewardPoints}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString('rewardPoints', rewardPoints);
    }
  }

  String? getRewardPoints() {
    return sharedPreferences?.getString('rewardPoints');
  }

// For rewardDollars
  Future<void> setRewardDollars({required String rewardDollars}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString('rewardDollars', rewardDollars);
    }
  }

  String? getRewardDollars() {
    return sharedPreferences?.getString('rewardDollars');
  }

// For dollarToPointsRatio
  Future<void> setDollarToPointsRatio(
      {required String dollarToPointsRatio}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setString(
          'dollarToPointsRatio', dollarToPointsRatio);
    }
  }

  String? getDollarToPointsRatio() {
    return sharedPreferences?.getString('dollarToPointsRatio');
  }

  Future<void> clearUserData() async {
    await setCustomerID(customerID: 0);
    await setCustomerName(customerName: "");
    await setReferralCode(referralCode: "");
    await setReferredByCode(referredByCode: "");
    await setRewardedPoints(rewardedPoints: "");
    await setFontType(fontType: "");
    await setInitials(initials: "");
    await setInitialFontType(initialFontType: "");
    await setRewardPoints(rewardPoints: "");
    await setRewardDollars(rewardDollars: "");
    await setDollarToPointsRatio(dollarToPointsRatio: "");
  }
// Add any other methods for the fields you need to store
}
