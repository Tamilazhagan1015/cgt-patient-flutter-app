import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SplashScreenController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    securelyStoredCredentials();
    navigateToNextScreen();
  }

  void securelyStoredCredentials() async {
    var storedSecuredEmail = await appSecuredPreferences.retrieveEmailAddress();
    var storedSecuredPassword = await appSecuredPreferences.retrievePassword();

    debugPrint("Splash Screen Stored Secured Email: $storedSecuredEmail");
    debugPrint("Splash Screen Stored Secured Password: $storedSecuredPassword");
  }

  void navigateToNextScreen() {
    var isUserLoggedIn = appPreferences.getUserLoggedInStatus();
    debugPrint("User Logged In Status: $isUserLoggedIn");

    var environmentId = appPreferences.getEnvironmentID();
    ApiConstants.setBaseUrlCustom(environmentId ?? 0);

    print("Base url: ${ApiConstants.baseUrlCustom}");

    Future.delayed(
      Duration(seconds: 2),
          () async {
        if (isUserLoggedIn == true) {
          // Get.offAllNamed(AppRoutes.addonsScreen);
          Get.offAllNamed(AppRoutes.botNavBar);
          // await Get.put(HomeScreenController()).fetchHomescreen();
        } else {
          Get.offAllNamed(AppRoutes.onboardingScreen);
        }
      },
    );
  }
}

