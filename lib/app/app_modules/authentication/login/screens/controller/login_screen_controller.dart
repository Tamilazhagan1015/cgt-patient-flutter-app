import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/user_data_model/user_data_model.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class LoginScreenController extends GetxController {
  var emailFieldTextEditingController = TextEditingController().obs;
  var passwordFieldTextEditingController = TextEditingController().obs;

  var emailFieldFocusNode = FocusNode().obs;
  var passwordFieldFocusNode = FocusNode().obs;

  var emailErrorMessage = "".obs;
  var passwordErrorMessage = "".obs;

  var isPasswordVisible = false.obs;
  var isRememberMeToggled = false.obs;

  var isComingFromAlmostThereScreen = false.obs;
  var fromAlmostThereScreen = "".obs;
  var customerName;

  @override
  Future<void> onInit() async {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      fromAlmostThereScreen.value = Get.arguments[0];
      debugPrint("fromAlmostThereScreen: ${fromAlmostThereScreen.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    if (Get.previousRoute == AppRoutes.almostThereScreen) {
      isComingFromAlmostThereScreen.value = true;
    } else {
      isComingFromAlmostThereScreen.value = false;
    }
    loginScreenData();
  }

  void loginScreenData() async {
    var storedRememberMeCheckboxState =
        appPreferences.getLoginRememberMeCheckbox();

    isRememberMeToggled.value = storedRememberMeCheckboxState ?? false;

    if (isRememberMeToggled.value) {
      var storedSecuredEmail =
          await appSecuredPreferences.retrieveEmailAddress();
      var storedSecuredPassword =
          await appSecuredPreferences.retrievePassword();

      emailFieldTextEditingController.value.text = storedSecuredEmail ?? "";
      passwordFieldTextEditingController.value.text =
          storedSecuredPassword ?? "";

      debugPrint("Email from secured local storage: $storedSecuredEmail");
      debugPrint("Password from secured local storage: $storedSecuredPassword");
    } else {
      emailFieldTextEditingController.value.text = "";
      passwordFieldTextEditingController.value.text = "";
    }
  }

  void passwordEyeIconTapAction() {
    isPasswordVisible.toggle();
    update();
  }

  Future<void> loginButtonTapAction({required BuildContext context}) async {
    var connectivityResults = await Connectivity().checkConnectivity();
    if (connectivityResults.isEmpty ||
        connectivityResults.contains(ConnectivityResult.none)) {
      showNoInternetDialog(context);
    } else {
      loginValidation(context: context);
    }
  }

  void showNoInternetDialog(BuildContext context) {
    appCommonDialogWidget(
      context: context,
      content: "You're offline. Please connect to the internet to log in.",
      gotItBtnName: "Try Again",
      onActionTap: () {
        Navigator.of(context).pop(); // Close dialog
        loginButtonTapAction(context: context); // Retry
      },
    );
  }

  void loginValidation({required BuildContext context}) {
    validateEmail();
    validatePassword();
    if (emailErrorMessage.value.isEmpty && passwordErrorMessage.value.isEmpty) {
      loginUser(context: context);
    }
  }

  void validateEmail() {
    String email = emailFieldTextEditingController.value.text.trim();

    if (email.isEmpty) {
      emailErrorMessage.value =
          AppStrings.loginScreenEmptyEmailFieldErrorMessageText;
      update();
      return;
    }

    var isValidEmail = appValidations.validateEmail(email: email);

    if (!isValidEmail) {
      emailErrorMessage.value =
          AppStrings.loginScreenWrongEmailErrorMessageText;
      update();
    } else {
      emailErrorMessage.value = "";
      emailFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validatePassword() {
    String password = passwordFieldTextEditingController.value.text.trim();

    if (password.isEmpty) {
      passwordErrorMessage.value =
          AppStrings.loginScreenEmptyPasswordFieldErrorMessageText;
      update();
      return;
    } else {
      passwordErrorMessage.value = "";
      passwordFieldFocusNode.value.unfocus();
      update();
    }
  }

  void loginUser({required BuildContext context}) async {
    try {
      appLoadingController.showLoading2();
      update();

      await loginGuestUserAndFetchAccessToken(context: context);

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var email = emailFieldTextEditingController.value.text.trim();
      var password = passwordFieldTextEditingController.value.text.trim();
      var clientId = BookerApiConfig.clientID.trim();
      var clientSecret = BookerApiConfig.clientSecret.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();

      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.customerLoginEndpoint,
        headers: {
          "Cache-Control": "no-cache",
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        credentials: {
          "LocationID": locationId,
          "Email": email,
          "Password": password,
          "client_id": clientId,
          "client_secret": clientSecret,
        },
        successFromJson: (json) => CustomerLoginModel.fromJson(json),
      );

      if (context.mounted) {
        if (response.error != null) {
          appLoadingController.hideLoading2();
          debugPrint(
              "Login Failed: ${response.error ?? response.errorDescription}");
          if (response.error ==
              "We're sorry, but we're unable to find a match for that email address and password. Please try again.") {
            appCommonDialogWidget(
              context: context,
              content:
                  "We couldn’t find an account with those credentials. Please try again.",
            );
          }

          if (response.error ==
              "This account has been temporarily locked.  You may attempt to sign in again in a few minutes.") {
            appCommonDialogWidget(
              context: context,
              content: "This account is temporarily locked. Try again shortly.",
              gotItBtnName: AppStrings.ok,
            );
          }

          if (response.error ==
              "We're sorry, but we're unable to find a match for that email address and password. This account will be temporarily locked after one more failed attempt.") {
            appCommonDialogWidget(
              context: context,
              content:
                  "Incorrect email or password. One more failed attempt will temporarily lock your account.",
              gotItBtnName: AppStrings.ok,
            );
          }
        } else {
          debugPrint(
              "Login Successful: ${response.customer?.customerDetails?.firstName ?? "User"}");
          await appSecuredPreferences.storeEmailAddress(
              loginEmailAddress: email);
          await appSecuredPreferences.storePassword(loginPassword: password);
          await appPreferences.setAccessToken(
              accessToken: response.accessToken ?? "No Access Token");
          await appPreferences.setCustomerFirstName(
              customerFirstName:
                  response.customer?.customerDetails?.firstName ??
                      "No Customer First Name");
          await appPreferences.setCustomerLastName(
              customerLastName: response.customer?.customerDetails?.lastName ??
                  "No Customer Last Name");
          await appPreferences.setCustomerID(
              customerID: response.customer?.customerID ?? "No Customer Id");
          await appPreferences.setCustomerEmail(
              customerEmail: response.customer?.customerDetails?.email ??
                  "No Customer Email");
          await appPreferences.setCustomerPhoneNumber(
              customerPhoneNumber:
                  response.customer?.customerDetails?.cellPhone ??
                      "No Customer Phone Number");
          await appPreferences.setUserMembershipStatus(
              isUserHasMembership:
                  response.customer?.customerDetails?.hasActiveMembership ??
                      false);
          await appPreferences.setUserLoggedInStatus(isUserLoggedIn: true);
          // if (response.customer?.customerID != null) {
          //   await fetchAndStoreUserData(
          //       context: context, customerId: response.customer!.customerID!);
          // }
          if (response.customer?.customerID != null) {
             String bookerCustomerId = response.customer!.customerID.toString();
            await fetchAndStoreUserData(
              context: context,
              customerId: response.customer!.customerID
                  .toString(), // Convert to string if needed
              customerName: response.customer?.customerDetails?.firstName,
            );
            OneSignal.login(bookerCustomerId);
          }
          if (fromAlmostThereScreen.value == "From Almost There Screen") {
            Get.back(result: true);
          } else {
            Get.offAllNamed(AppRoutes.botNavBar);
          }
        }
      }
    } catch (error) {
      appLoadingController.hideLoading2();
      if (context.mounted) {}
      debugPrint("Login Exception: $error");
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        appLoadingController.hideLoading2();
      });
      update();
    }
  }

  Future<void> loginGuestUserAndFetchAccessToken(
      {required BuildContext context}) async {
    try {
      appLoadingController.showLoading();
      update();

      var clientId = BookerApiConfig.clientID.trim();
      var clientSecret = BookerApiConfig.clientSecret.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var scope = BookerApiConfig.scope.trim();
      var grantType = BookerApiConfig.grantType.trim();

      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.customerGenerateAuthTokenForUnSignedUserEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/x-www-form-urlencoded",
        credentials: {
          "client_id": clientId,
          "client_secret": clientSecret,
          "scope": scope,
          "grant_type": grantType,
        },
        successFromJson: (json) => CustomerGuestUserLoginModel.fromJson(json),
      );

      if (context.mounted) {
        if (response.accessToken == null) {
          debugPrint("Login Failed Access Token: ${response.accessToken}");
          appToastMessageWidget(
            context: context,
            message:
                AppStrings.onboardingScreenGuestLoginAPIFailureResponseText,
            messageSize: 14,
          );
        } else {
          debugPrint("Login Success Access Token: ${response.accessToken}");

          await appPreferences.setGuestLoginAccessToken(
              guestLoginAccessToken:
                  response.accessToken ?? "No Access Guest Login Token");
        }
      }
    } catch (error) {
      if (context.mounted) {}
      debugPrint("Guest Login Exception: $error");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  Future<void> fetchAndStoreUserData({
    required BuildContext context,
    required String customerId,
    customerName,
  }) async {
    try {
      debugPrint("Fetching user data for customer ID: $customerId");
      final bool wasLoading = appLoadingController.isLoading.value;
      if (!wasLoading) {
        appLoadingController.showLoading();
      }
      update();
      await appPreferences.clearUserData();

      final String url =
          "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}";
      final Map<String, dynamic> payload = {
        "customerId": customerId,
        "customerName": customerName,
      };

      debugPrint("API Endpoint URL: $url");
      debugPrint("Payload: $payload");

      var response = await apiService.simplePostRequest(
        endpoint: url,
        payload: payload,
        successFromJson: (json) async {
          debugPrint("UserData API Response: ${json.toString()}");

          // Store customerId
          if (json['customerId'] != null) {
            await appPreferences.setCustomerID(
                customerID: int.parse(json['customerId']));
          }

          // Store customerName
          if (json['customerName'] != null) {
            await appPreferences.setCustomerName(
                customerName: json['customerName']);
          }

          // Store referralCode
          if (json['referralCode'] != null) {
            await appPreferences.setReferralCode(
                referralCode: json['referralCode']);
          }

          // Store referredByCode
          if (json['referredByCode'] != null) {
            await appPreferences.setReferredByCode(
                referredByCode: json['referredByCode']);
          }

          // Store rewardedPoints
          if (json['rewardedPoints'] != null) {
            await appPreferences.setRewardedPoints(
                rewardedPoints: json['rewardedPoints']);
          }

          // Store fontType
          if (json['fontType'] != null) {
            await appPreferences.setFontType(fontType: json['fontType']);
          }

          // Store initials
          if (json['initials'] != null) {
            await appPreferences.setInitials(initials: json['initials']);
          }

          // Store initialFontType
          if (json['initialFontType'] != null) {
            await appPreferences.setInitialFontType(
                initialFontType: json['initialFontType']);
          }

          // Store rewardPoints
          if (json['rewardPoints'] != null) {
            await appPreferences.setRewardPoints(
                rewardPoints: json['rewardPoints']);
          }

          // Store rewardDollars
          if (json['rewardDollars'] != null) {
            await appPreferences.setRewardDollars(
                rewardDollars: json['rewardDollars']);
          }

          // Store dollarToPointsRatio
          if (json['dollarToPointsRatio'] != null) {
            await appPreferences.setDollarToPointsRatio(
                dollarToPointsRatio: json['dollarToPointsRatio']);
          }

          return json;
        },
      );

      debugPrint("Successfully fetched and stored user data");
    } catch (error) {
      debugPrint("User Data API Exception: $error");
    } finally {
      if (appLoadingController.isLoading.value) {
        appLoadingController.hideLoading();
      }
      update();
    }
  }

  // Future<void> fetchAndStoreUserData({
  //   required BuildContext context,
  //   required String customerId,
  // }) async {
  //   try {
  //     debugPrint("Fetching user data for customer ID: $customerId");
  //     final bool wasLoading = appLoadingController.isLoading.value;
  //     if (!wasLoading) {
  //       appLoadingController.showLoading();
  //     }
  //     update();

  //     final String url =
  //         "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}";
  //     final Map<String, dynamic> payload = {"customerId": customerId};

  //     debugPrint("API Endpoint URL: $url");
  //     debugPrint("Payload: $payload");

  //     var response = await apiService.simplePostRequest(
  //       endpoint: url,
  //       payload: payload,
  //       successFromJson: (json) async {
  //         debugPrint("UserData API Response: ${json.toString()}");

  //         // Store each field in SharedPreferences using your existing methods
  //         if (json['customerId'] != null) {
  //           // Convert to int if your method expects int (based on your AppPreferences class)
  //           await appPreferences.setCustomerID(
  //               customerID: int.parse(json['customerId']));
  //         }

  //         if (json['fontType'] != null) {
  //           await appPreferences.setFontType(fontType: json['fontType']);
  //         }

  //         if (json['initials'] != null) {
  //           await appPreferences.setInitials(initials: json['initials']);
  //         }

  //         if (json['initialFontType'] != null) {
  //           await appPreferences.setInitialFontType(
  //               initialFontType: json['initialFontType']);
  //         }

  //         if (json['referralCode'] != null) {
  //           await appPreferences.setReferralCode(
  //               referralCode: json['referralCode']);
  //         }

  //         if (json['referredBy'] != null) {
  //           await appPreferences.setReferredBy(referredBy: json['referredBy']);
  //         }

  //         return json;
  //       },
  //     );

  //     debugPrint("Successfully fetched and stored user data");
  //   } catch (error) {
  //     debugPrint("User Data API Exception: $error");
  //   } finally {
  //     if (appLoadingController.isLoading.value) {
  //       appLoadingController.hideLoading();
  //     }
  //     update();
  //   }
  // }

  void backIconTapAction() {
    Get.back();
  }

  void signUpTextButtonTapAction() {
    debugPrint('Navigate to Sign Up screen');
    Get.toNamed(AppRoutes.signUpScreen);
  }

  void loginTextButtonTapAction() {
    debugPrint('Login Tapped');
    Get.toNamed(AppRoutes.serviceListScreen);
  }

  void rememberMeTextButtonTapAction({required bool value}) async {
    debugPrint("remember me toggle state: $value");
    isRememberMeToggled.value = value;
    await appPreferences.setLoginRememberMeCheckbox(
        isRememberMeCheckboxChecked: value);
    update();
  }

  void forgotPasswordTextButtonTapAction() {
    Get.toNamed(AppRoutes.forgotPasswordScreen);
  }
}
