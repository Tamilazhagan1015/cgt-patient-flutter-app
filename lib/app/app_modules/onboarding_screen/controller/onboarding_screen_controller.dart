import 'dart:io';

import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class OnboardingScreenController extends GetxController {
  final DeviceCalendarPlugin deviceCalendarPlugin = DeviceCalendarPlugin();
  List<Calendar> calendars = [];
  int? selectedIndex = null; // -1 means not selected

  List<bool> isSelected = [true, false];
// int selectedIndex = 0;

  @override
  void onInit() {
    super.onInit();
    retrieveCalendars();
    checkInternetConnection();
  }

  // void toggleBaseUrl(int index) {
  //   selectedIndex = index; // Track selected segment
  //   ApiConstants.setBaseUrlCustom(index); // Update base URL
  //   update(); // Refresh UI
  // }

//  void toggleBaseUrl(int index) {
//     for (int i = 0; i < isSelected.length; i++) {
//       isSelected[i] = i == index;
//     }
//     ApiConstants.setBaseUrlCustom(index); // Dynamically switch URL
//     update(); // If using GetBuilder or similar
//   }

  void toggleBaseUrl(int index) {
    selectedIndex = index;
    ApiConstants.setBaseUrlCustom(index);
    appPreferences.setEnvironmentID(environmentId: index);
    update();
  }

  Future<void> checkInternetConnection() async {
    await networkUtils.initializeNetworkConnectivity();
  }

  void continueAsGuestButtonTapAction({required BuildContext context}) {
    // DataPasser.clear();
    // if (selectedIndex == null) {
    //   Get.snackbar(
    //       backgroundColor: AppColor.primaryColor,
    //       "Select Environment",
    //       "Please select an environment before continuing.");
    //   return;
    // }
    loginGuestUser(context: context);
  }

  void loginGuestUser({required BuildContext context}) async {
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
              "${AppStrings.onboardingScreenGuestLoginAPISuccessResponseText}${response.accessToken}");
          await appPreferences.setAccessToken(
              accessToken: response.accessToken ?? "No Access Token");
          await appPreferences.setGuestLoginAccessToken(
              guestLoginAccessToken:
                  response.accessToken ?? "No Guest Login Access Token");
          Get.offNamed(AppRoutes.botNavBar);
        }
      }
    } catch (error) {
      debugPrint("Guest Login Exception: $error");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  void signUpButtonTapAction() {
    // if (selectedIndex == null) {
    //   Get.snackbar(
    //       backgroundColor: AppColor.primaryColor,
    //       "Select Environment",
    //       "Please select an environment before continuing.");
    //   return;
    // }
    Get.toNamed(AppRoutes.signUpScreen);
  }

  void loginButtonTapAction() {
    // if (selectedIndex == null) {
    //   Get.snackbar(
    //       backgroundColor: AppColor.primaryColor,
    //       "Select Environment",
    //       "Please select an environment before continuing.");
    //   return;
    // }
    Get.toNamed(AppRoutes.loginScreen);
  }

  Future<void> retrieveCalendars() async {
    final status = await deviceCalendarPlugin.requestPermissions();
    debugPrint(
        "Permission Status - isSuccess: ${status.isSuccess}, data: ${status.data}");

    if (status.isSuccess && status.data == true) {
      final calendarsResult = await deviceCalendarPlugin.retrieveCalendars();
      calendars = calendarsResult.data ?? [];

      // Print calendars for debugging
      for (final calendar in calendars) {
        debugPrint('Calendar: ${calendar.name}, ID: ${calendar.id}');
      }
    } else {
      debugPrint("Calendar permission not granted.");
      Platform.isIOS
          ? appCommonDialogWidget(
              contentAlignment: TextAlign.center,
              title: AppStrings.enableCalendarAccess,
              barrierDismissible: false,
              context: Get.context!,
              content: "We respect your privacy. Calendar access is used only to enhance your experience. Tap Open Settings, go to Calendars, and set it to Full Access to continue.",
              onActionTap: () async {
                await openAppSettings();
              },
              buttonWidth: 125,
              gotItBtnName: "Open Settings",
            )
          : appCommonDialogWidget(
              contentAlignment: TextAlign.center,
              title: AppStrings.enableCalendarAccess,
              barrierDismissible: false,
              context: Get.context!,
              content:
                  "We respect your privacy. Calendar access is only used to enhance your experience. To proceed, tap Open Settings, then go to App Permissions > Calendar, and enable access.",
              onActionTap: () async {
                await openAppSettings();
                Get.offAllNamed(AppRoutes.splashScreen);
              },
              buttonWidth: 125,
              gotItBtnName: "Open Settings",
            );
    }
  }
}
