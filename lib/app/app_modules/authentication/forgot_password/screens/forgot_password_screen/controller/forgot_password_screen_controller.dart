import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_forgot_password_model/customer_forgot_password_model.dart';

class ForgotPasswordScreenController extends GetxController {
  var firstnameFieldTextEditingController = TextEditingController().obs;
  var emailFieldTextEditingController = TextEditingController().obs;

  var firstnameFieldFocusNode = FocusNode().obs;
  var emailFieldFocusNode = FocusNode().obs;

  var firstnameErrorMessage = "".obs;
  var emailErrorMessage = "".obs;

  void backIconTapAction() {
    Get.back();
  }

  void sendButtonTapAction() {
    validateFirstname();
    validateEmail();
    if (firstnameErrorMessage.value.isEmpty &&
        emailErrorMessage.value.isEmpty) {
      // Do API Call HERE
      forgotPassword(context: Get.context!);
    }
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

  Future<void> loginGuestUserAndFetchAccessToken(
      {required BuildContext context}) async {
    try {
      appLoadingController.showLoading2();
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
      appLoadingController.hideLoading2();
      update();
    }
  }

  void forgotPassword({required BuildContext context}) async {
    try {
      appLoadingController.showLoading2();
      update();

      await loginGuestUserAndFetchAccessToken(context: context);

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var email = emailFieldTextEditingController.value.text.trim();
      var firstName = firstnameFieldTextEditingController.value.text.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      String baseUrlOfHost = "https://go.booker.com/location/CGTAesthetics/update-password";
      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.forgotPassword,
        headers: {
          "Cache-Control": "no-cache",
          "Ocp-Apim-Subscription-Key": subscriptionKey,//"97a37fedb4c540e3931f4c3455a08f54"
        },
        contentType: "application/json",
        credentials: {
          "Email": email,
          "Firstname": firstName,
          "LocationID": locationId,
          "BaseUrlOfHost": baseUrlOfHost,
          "SupressQueryString": true,
          "access_token": accessToken
        },
        successFromJson: (json) => ForgotPasswordResponseModel.fromJson(json),
      );

      if (context.mounted) {
        appLoadingController.hideLoading2();
        if (response.isSuccess ?? false) {
          Get.offAllNamed(AppRoutes.forgotPasswordSuccessScreen, arguments: [emailFieldTextEditingController.value.text]);
        }
        else {
          appCommonDialogWidget(
            context: context,
            content: response.errorMessage ?? "",
          );
        }
      }
    } catch (error) {
      appLoadingController.hideLoading2();
      if (context.mounted) {}
      debugPrint("Forgot Password Exception: $error");
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        appLoadingController.hideLoading2();
      });
      update();
    }
  }
}