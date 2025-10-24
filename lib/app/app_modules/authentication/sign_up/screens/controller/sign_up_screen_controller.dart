import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class SignUpScreenController extends GetxController {
  var emailFieldTextEditingController = TextEditingController().obs;
  var passwordFieldTextEditingController = TextEditingController().obs;
  var confirmPasswordFieldTextEditingController = TextEditingController().obs;
  var firstnameFieldTextEditingController = TextEditingController().obs;
  var lastnameFieldTextEditingController = TextEditingController().obs;
  var phoneNumberFieldTextEditingController = TextEditingController().obs;
  var referralFieldTextEditingController = TextEditingController().obs;

  var emailFieldFocusNode = FocusNode().obs;
  var passwordFieldFocusNode = FocusNode().obs;
  var confirmPasswordFieldFocusNode = FocusNode().obs;
  var firstnameFieldFocusNode = FocusNode().obs;
  var lastnameFieldFocusNode = FocusNode().obs;
  var phoneNumberFieldFocusNode = FocusNode().obs;
  var referralFieldFocusNode = FocusNode().obs;

  var emailErrorMessage = "".obs;
  var passwordErrorMessage = "".obs;
  var confirmPasswordErrorMessage = "".obs;
  var firstnameErrorMessage = "".obs;
  var lastnameErrorMessage = "".obs;
  var phoneNumberErrorMessage = "".obs;

  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;

  var isComingFromAlmostThereScreen = false.obs;

  var customerName;

  @override
  Future<void> onInit() async {
    super.onInit();
    if (Get.previousRoute == AppRoutes.almostThereScreen) {
      isComingFromAlmostThereScreen.value = true;
    } else {
      isComingFromAlmostThereScreen.value = false;
    }
  }

  void passwordEyeIconTapAction() {
    isPasswordVisible.toggle();
    update();
  }

  Future<void> signUpButtonTapAction({required BuildContext context}) async {
    var connectivityResults = await Connectivity().checkConnectivity();
    if (connectivityResults.isEmpty ||
        connectivityResults.contains(ConnectivityResult.none)) {
      showNoInternetDialog(context);
    } else {
      signUpValidation(context: context);
    }
  }

  void showNoInternetDialog(BuildContext context) {
    appCommonDialogWidget(
      context: context,
      content: "You're offline. Please connect to the internet to sign up.",
      gotItBtnName: "Try Again",
      onActionTap: () {
        Navigator.of(context).pop(); // Close dialog
        signUpValidation(context: context);
      },
    );
  }

  void signUpValidation({required BuildContext context}) {
    validateFirstname();
    validateLastname();
    validatePhoneNumber();
    validateEmail();
    validatePassword();
    validateConfirmPassword();
    if (firstnameErrorMessage.value.isEmpty &&
        lastnameErrorMessage.value.isEmpty &&
        phoneNumberErrorMessage.value.isEmpty &&
        emailErrorMessage.value.isEmpty &&
        passwordErrorMessage.value.isEmpty &&
        confirmPasswordErrorMessage.value.isEmpty) {
      signUpUser(context: context);
    }
  }

  Future<void> loginUserAfterSignUp({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      appLoadingController.showLoading2();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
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
          debugPrint(
              "Login Failed: ${response.errorDescription ?? response.error}");
          appToastMessageWidget(
            context: context,
            message: response.error ?? response.errorDescription,
            messageSize: 14,
          );
        } else {
          debugPrint(
              "Login Successful: ${response.customer?.customerDetails?.firstName}");
          await appPreferences.clearUserData();
          await appSecuredPreferences.storeEmailAddress(
              loginEmailAddress: email);
          await appPreferences.setLoginRememberMeCheckbox(
              isRememberMeCheckboxChecked: false);
          await appSecuredPreferences.storePassword(loginPassword: password);
          await appPreferences.setUserMembershipStatus(
              isUserHasMembership:
                  response.customer?.customerDetails?.hasActiveMembership ??
                      false);
          await appPreferences.setAccessToken(
              accessToken: response.accessToken ?? "No Access Token");
          await appPreferences.setCustomerFirstName(
              customerFirstName:
                  response.customer?.customerDetails?.firstName ??
                      "No Customer First Name");
          await appPreferences.setCustomerLastName(
              customerLastName: response.customer?.customerDetails?.lastName ??
                  "No Customer Last Name");
          await appPreferences.setCustomerEmail(
              customerEmail: response.customer?.customerDetails?.email ??
                  "No Customer Email");
          await appPreferences.setCustomerID(
              customerID: response.customer?.customerID ?? "No Customer Id");
          await appPreferences.setCustomerPhoneNumber(
              customerPhoneNumber:
                  response.customer?.customerDetails?.cellPhone ??
                      "No Customer Phone Number");
          await appPreferences.setUserLoggedInStatus(isUserLoggedIn: true);
          await fetchAndStoreUserData(
            context: context,
            customerId: response.customer!.customerID.toString(),
            customerName: response.customer?.customerDetails
                ?.firstName, // Convert to string if needed
          );
          if (response.customer?.customerID != null) {
            String bookerCustomerId = response.customer!.customerID.toString();
            OneSignal.login(bookerCustomerId);
          }
          if (Get.previousRoute == AppRoutes.almostThereScreen) {
            Get.back(
                result:
                    true); // This will trigger the `.then()` block in almostThereScreen
          } else {
            Get.offAllNamed(AppRoutes.botNavBar); // Default behavior
          }
        }
      }
    } catch (error) {
      debugPrint("Login After Sign Up Exception: $error");
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        appLoadingController.hideLoading2();
      });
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
      final String url =
          "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}";
      final Map<String, dynamic> payload = {
        "customerId": customerId,
        "customerName": customerName,
        "referredByCode": referralFieldTextEditingController.value.text,
      };

      debugPrint("API Endpoint URL: $url");
      debugPrint("Payload: $payload");

      var response = await apiService.simplePostRequest(
        endpoint: url,
        payload: payload,
        successFromJson: (json) async {
          debugPrint("UserData API Response: ${json.toString()}");

          // Store customerId
          // if (json['customerId'] != null) {
          //   await appPreferences.setCustomerID(
          //       customerID: int.parse(json['customerId']));
          // }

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

  void signUpUser({required BuildContext context}) async {
    try {
      appLoadingController.showLoading();
      update();
      if (context.mounted) {
        await loginGuestUserAndFetchAccessToken(context: context);
      }
      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var email = emailFieldTextEditingController.value.text.trim();
      var password = passwordFieldTextEditingController.value.text.trim();
      var firstname = firstnameFieldTextEditingController.value.text.trim();
      var lastname = lastnameFieldTextEditingController.value.text.trim();
      var phoneNumber = phoneNumberFieldTextEditingController.value.text.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      /*
      Need to send this value in the API's key in future
      var referralCode = referralFieldTextEditingController.value.text.trim();
      */

      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.customerSignUpEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        credentials: {
          "LocationID": locationId,
          "Email": email,
          "Password": password,
          "FirstName": firstname,
          "LastName": lastname,
          "CellPhone": phoneNumber,
          "access_token": accessToken,
          "Address": {
            "Street1": "",
            "Street2": "",
            "City": "",
            "State": "",
            "Zip": "",
            "Country": {
              "ID": 1,
              "Name": "United States"
            }
          }
        },
        successFromJson: (json) => CustomerSignUpModel.fromJson(json),
      );

      if (context.mounted) {
        if (response.errorMessage != null) {
          debugPrint(
              "Sign Up Failed: ${response.errorMessage ?? response.errorCode}");
          if (response.errorMessage ==
              "The email entered is already registered. Log in or click Forgot Password to have your password emailed to you.") {
            appCommonDialogWidget(
                context: context,
                content:
                    "This email is already associated with an account. Please log in or use Forgot Password to reset your password.");
          }
        } else {
          debugPrint("Account created! Let’s get started!.");
          appLoadingController.showLoading();
          update();
          await loginUserAfterSignUp(
            context: context,
            email: email,
            password: password,
          );
        }
      }
    } catch (error) {
      debugPrint("Sign Up Exception: $error");
    } finally {
      appLoadingController.hideLoading();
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
          debugPrint(
              "Guest User or Login Access Token Fetched Successfully: ${response.accessToken}");
          await appPreferences.setAccessToken(
              accessToken: response.accessToken ?? "No Access Token");

          await appPreferences.setGuestLoginAccessToken(
              guestLoginAccessToken:
                  response.accessToken ?? "No Access Guest Login Token");
        }
      }
    } catch (error) {
      debugPrint("Guest Login Exception: $error");
    } finally {
      // appLoadingController.hideLoading();
      // update();
    }
  }

  void confirmPasswordEyeIconTapAction() {
    isConfirmPasswordVisible.toggle();
    update();
  }

  void validateEmail() {
    String email = emailFieldTextEditingController.value.text.trim();

    if (email.isEmpty) {
      emailErrorMessage.value =
          AppStrings.signUpScreenEmptyEmailFieldErrorMessageText;
      update();
      return;
    }

    var isValidEmail = appValidations.validateEmail(email: email);

    if (!isValidEmail) {
      emailErrorMessage.value =
          AppStrings.signUpScreenWrongEmailErrorMessageText;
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
          AppStrings.signUpScreenEmptyPasswordFieldErrorMessageText;
    } else if (password.length < 8 || password.length > 25) {
      passwordErrorMessage.value =
          "Password Must be between 8 and 25 characters.";
    } else if (!appValidations.validateStrongPassword(password: password)) {
      passwordErrorMessage.value =
          AppStrings.signUpScreenWrongPasswordErrorMessageText;
    } else {
      passwordErrorMessage.value = "";
      passwordFieldFocusNode.value.unfocus();
    }
    update();
  }

  void validateConfirmPassword() {
    String password = passwordFieldTextEditingController.value.text.trim();
    String confirmPassword =
        confirmPasswordFieldTextEditingController.value.text.trim();

    if (confirmPassword.isEmpty) {
      confirmPasswordErrorMessage.value =
          AppStrings.signUpScreenEmptyConfirmPasswordFieldErrorMessageText;
    } else if (password.isEmpty) {
      confirmPasswordErrorMessage.value =
          ""; // Don't show mismatch error when password is empty
    } else if (confirmPassword != password) {
      confirmPasswordErrorMessage.value =
          AppStrings.signUpScreenWrongConfirmPasswordErrorMessageText;
    } else {
      confirmPasswordErrorMessage.value = "";
      confirmPasswordFieldFocusNode.value.unfocus();
    }
    update();
  }

  void validateFirstname() {
    String firstname = firstnameFieldTextEditingController.value.text.trim();

    if (firstname.isEmpty) {
      firstnameErrorMessage.value =
          AppStrings.signUpScreenEmptyFirstnameFieldErrorMessageText;
      update();
      return;
    }

    var isValidUsername =
        appValidations.validateNormalText(normalText: firstname);

    if (!isValidUsername) {
      firstnameErrorMessage.value =
          AppStrings.signUpScreenWrongFirstnameErrorMessageText;
      update();
    } else {
      firstnameErrorMessage.value = "";
      firstnameFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validateLastname() {
    String lastname = lastnameFieldTextEditingController.value.text.trim();

    if (lastname.isEmpty) {
      lastnameErrorMessage.value =
          AppStrings.signUpScreenEmptyLastnameFieldErrorMessageText;
      update();
      return;
    }

    var isValidUsername =
        appValidations.validateNormalText(normalText: lastname);

    if (!isValidUsername) {
      lastnameErrorMessage.value =
          AppStrings.signUpScreenWrongLastnameErrorMessageText;
      update();
    } else {
      lastnameErrorMessage.value = "";
      lastnameFieldFocusNode.value.unfocus();
      update();
    }
  }

  void validatePhoneNumber() {
    String phoneNumber =
        phoneNumberFieldTextEditingController.value.text.trim();

    if (phoneNumber.isEmpty) {
      phoneNumberErrorMessage.value =
          AppStrings.signUpScreenEmptyPhoneNumberFieldErrorMessageText;
      update();
      return;
    }

    var isValidPhoneNumber =
        appValidations.validatePhoneNumber(usaPhoneNumber: phoneNumber);

    if (!isValidPhoneNumber) {
      phoneNumberErrorMessage.value =
          AppStrings.signUpScreenWrongPhoneNumberErrorMessageText;
      update();
    } else {
      phoneNumberErrorMessage.value = "";
      phoneNumberFieldFocusNode.value.unfocus();
      update();
    }
  }

  void backButtonTapAction() {
    Get.back();
  }

  void loginTextButtonTapAction() {
    Get.toNamed(AppRoutes.loginScreen);
  }
}
