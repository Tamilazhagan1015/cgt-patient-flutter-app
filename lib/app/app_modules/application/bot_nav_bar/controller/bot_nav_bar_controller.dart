import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/controller/transformation_images_screen_controller.dart';

class BotNavBarController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  var selectedIndex = 0.obs;
  var name = ''.obs;
  var lastName = ''.obs;
  var loggedIn = false.obs;
  var isLoading = false.obs;
  var customerId = 0.obs;

  var isProfileLoaded = false.obs;

  var scaffoldKey = GlobalKey<ScaffoldState>();

  var drawerIconsList = [
    // AppIcons.drawerProductsIcon,
  //  AppIcons.referAFriendIcon,
  //  AppIcons.recommendationsIcon,
    AppIcons.loyaltyPointsIcon,
    AppIcons.outlinedGiftIcon,
 //   AppIcons.transformationImagesIcon,
  ].obs;

  var drawerTitlesList = [
    // AppStrings.productsText,
  //  AppStrings.referAFriendText,
  //  AppStrings.recommendationsText,
    AppStrings.loyaltyPointsText,
    AppStrings.giftCardText,
 //   AppStrings.transformationImagesText,
  ].obs;

  var isDropDownOpened = false.obs;
  var isServiceScreenDataFetched = false.obs;
  var isHomeScreenDataFetched = false.obs;
  var isMembership = false.obs;

  final transformationImagesController =
      Get.put(TransformationImagesScreenController());

  @override
  Future<void> onInit() async {
    super.onInit();
    // tabController = TabController(vsync: this, length: 3);
    int initialTabIndex = Get.arguments ?? 0;
    tabController =
        TabController(vsync: this, length: 4, initialIndex: initialTabIndex);
    selectedIndex.value = initialTabIndex;
    final fetchedName = appPreferences.getCustomerFirstName();
    final fetchedLastName = appPreferences.getCustomerLastName();
    var isMember = appPreferences.getUserMembershipStatus() ?? false;
    isMembership.value = isMember;
    debugPrint("Fetched Name: $fetchedName");
    name.value = fetchedName ?? '';
    lastName.value = fetchedLastName ?? '';
    var isUserLoggedIn = appPreferences.getUserLoggedInStatus();
    debugPrint("User Logged In: $isUserLoggedIn");
    loggedIn.value = isUserLoggedIn ?? false;
    isProfileLoaded.value = true;
    customerId.value = await appPreferences.getCustomerID() ?? 0;
    debugPrint("Customer ID: ${customerId.value}");
    await Future.wait(
      [
        fetchHomeScreenDataOnce(),
        fetchServiceScreenDataOnce(),
        transformationImagesController.patientGallery(),
        // Get.put(TransformationImagesScreenController()).patientGallery(),
        // Get.put(AppointmentsHistoryScreenController()).appointmentHistoryScreenData(),
      ],
    );
    int galleryLength =
        transformationImagesController.patientGalleryList?.length ?? 0;
    debugPrint("📸 Patient Gallery Length: $galleryLength");
    // update();
  }

  void botNavBarsIconsTapAction({
    required int index,
  }) async {
    selectedIndex.value = index;
    switch (selectedIndex.value) {
      case 0:
        print("Home Bot Nav bar Tapped");
        break;
      case 1:
        // fetchServiceScreenDataOnce();
        break;
    }
  }

  void drawerListTapAction({required int index}) {
    switch (index) {
      // case 0:
      //   debugPrint("Products Tapped");
      //   fetchServiceScreenDataOnce();
      //   Get.toNamed(AppRoutes.productsWebViewScreen);
      //   break;
      // case 0:
      //   debugPrint("Refer a friend Tapped");
      //   if (index == 1 && loggedIn.value == false) {
      //     debugPrint("Please login to continue to use Refer a friend");
      //     appLogoutConfirmationDialogWidget(
      //       context: Get.context!,
      //       content: AppStrings.loginRequestToAccessReferAFriendFeatureText,
      //       yesButtonTapAction: () {
      //         Get.offAllNamed(AppRoutes.onboardingScreen);
      //       },
      //     );
      //   } else {
      //     Get.toNamed(AppRoutes.invitePolicyScreen);
      //   }
      //   break;
      // case 1:
      //   debugPrint("Recommendations Tapped");
      //   if (index == 2 && loggedIn.value == false) {
      //     debugPrint("Please login to continue to use Recommendations");
      //     appLogoutConfirmationDialogWidget(
      //       context: Get.context!,
      //       content: AppStrings.loginRequestToAccessRecommendationsFeatureText,
      //       yesButtonTapAction: () {
      //         Get.offAllNamed(AppRoutes.onboardingScreen);
      //       },
      //     );
      //   } else {
      //     recommendationsTextButtonTapAction();
      //   }
      //   break;
      case 0:
        debugPrint("Loyalty points Tapped");
        loyaltyPointDropDownIconTapAction();
        break;
      case 1:
        debugPrint("Gift Card Tapped");
        Get.toNamed(AppRoutes.giftCardScreen);
        break;
      // case 4:
      //   debugPrint("Transformation Images Tapped");
      //   Get.toNamed(AppRoutes.transformationImagesScreen);
      //   break;
    }
  }

  // dynamic signOutTextButtonTapAction() {
  //   debugPrint("Sign Out Tapped");
  //   Get.back();
  //   isDropDownOpened.value = false;
  //   return Future.delayed(
  //     Duration(milliseconds: 200),
  //     () {
  //       if (loggedIn.value == true) {
  //         appLogoutConfirmationDialogWidget(
  //           title: AppStrings.signOutText,
  //           context: Get.context!,
  //           content: AppStrings.loggingOutConfirmationText,
  //           yesButtonTapAction: () {
  //             logoutDialogYesButtonTapAction(context: Get.context!);
  //           },
  //         );
  //       } else {
  //         Get.lazyPut(() => OnboardingScreenController());
  //         Get.offAllNamed(AppRoutes.onboardingScreen);
  //       }

  //       // loggedIn.value == true
  //       //     ? appLogoutConfirmationDialogWidget(
  //       //         context: Get.context!,
  //       //         content: AppStrings.loggingOutConfirmationText,
  //       //         yesButtonTapAction: () {
  //       //           logoutDialogYesButtonTapAction(context: Get.context!);
  //       //         },
  //       //       )
  //       //     : () {
  //       //         Get.offAllNamed(AppRoutes.onboardingScreen);
  //       //         Get.lazyPut(() => OnboardingScreenController());
  //       //       }();
  //     },
  //   );
  // }

  dynamic signOutTextButtonTapAction({String? buttonText}) {
    debugPrint("Button Tapped with text: $buttonText");
    Get.back();
    isDropDownOpened.value = false;
    update();
    return Future.delayed(
      const Duration(milliseconds: 200),
      () {
        if (buttonText?.toLowerCase() == "login") {
          debugPrint("Login action triggered");
          Get.lazyPut(() => OnboardingScreenController());
          Get.offAllNamed(AppRoutes.onboardingScreen);
        } else {
          debugPrint("Sign Out action triggered");
          appLogoutConfirmationDialogWidget(
            title: AppStrings.signOutText,
            context: Get.context!,
            content: AppStrings.loggingOutConfirmationText,
            yesButtonTapAction: () {
              logoutDialogYesButtonTapAction(context: Get.context!);
            },
          );
        }
      },
    );
  }

  void loyaltyPointDropDownIconTapAction() {
    isDropDownOpened.toggle();
    update();
  }

  void recommendationsTextButtonTapAction() {
    Get.toNamed(AppRoutes.recommendationsScreen);
  }

  Future<void> logoutUser(
      {required BuildContext context,
      bool isRetryingAfterRefresh = false}) async {
    try {
      isLoading.value = true;
      update();

      // Update login status immediately
      appPreferences.setUserLoggedInStatus(isUserLoggedIn: false);
      var userLoggedIn = appPreferences.getUserLoggedInStatus();
      debugPrint("userLoggedIn: $userLoggedIn");

      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getAccessToken() ?? "No Access Token";
      debugPrint("Access Token: $accessToken");

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerLogoutEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
          "Cache-Control": "no-cache",
        },
        contentType: "application/json",
        queryParams: {
          "access_token": accessToken,
        },
        successFromJson: (json) => CustomerLogoutModel.fromJson(json),
      );

      debugPrint(
          "Is response.errorMessage for logoutUser is invalid access token: ${response.errorMessage ?? ""}");

      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        // Handle token refresh and retry logout
        if (response.errorMessage == "invalid access token" &&
            !isRetryingAfterRefresh) {
          debugPrint("Invalid Access Token from logoutUser API");
          if (context.mounted) {
            await Get.put(AlmostThereScreenController())
                .loginUserToRefreshLoginAccessToken(context: context);
          }

          // 🔁 Retry logout after refresh
          if (context.mounted) {
            await logoutUser(context: context, isRetryingAfterRefresh: true);
            return;
          }
        }
      } else {
        debugPrint("Logout Successful");
        appPreferences.clearAllPreferences();
        // sharedPreferences.clear();
        // appPreferences.clearAllPreferences();
        Get.lazyPut(() => OnboardingScreenController());
        Get.offAllNamed(AppRoutes.onboardingScreen);
        // Get.offAllNamed(AppRoutes.onboardingScreen);
        // Get.lazyPut(() => OnboardingScreenController());
      }
    } catch (error) {
      debugPrint("Logout API Exception: $error");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void logoutDialogYesButtonTapAction({required BuildContext context}) {
    Get.back();
    logoutUser(context: context);
  }

  Future<void> fetchServiceScreenDataOnce() async {
    if (!isServiceScreenDataFetched.value) {
      await Get.put(ServicesListScreenController())
          .fetchCustomerTreatmentDepartments();
      await Get.put(ServicesListScreenController()).fetchCustomerTreatments();
    }
    isServiceScreenDataFetched.value = true; // Set the flag to true
    debugPrint("Data fetched successfully.");
  }

  Future<void> fetchHomeScreenDataOnce() async {
    if (!isHomeScreenDataFetched.value) {
      await Get.put(HomeScreenController()).fetchHomescreen();
    }
    isHomeScreenDataFetched.value = true; // Set the flag to true
    debugPrint("Data fetched successfully.");
  }

  void profileIconTapAction() {
    debugPrint("Profile Icon Tap Action");
    Get.toNamed(AppRoutes.userProfileScreen);
  }

  void aspireProgramTextButtonTapAction() {
    Get.toNamed(AppRoutes.aspireWebViewScreen);
  }

  void alleProgramTextButtonTapAction() {
    Get.toNamed(AppRoutes.alleWebViewScreen);
  }
}
