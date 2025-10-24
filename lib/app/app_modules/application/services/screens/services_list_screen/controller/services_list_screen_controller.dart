import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import '../../../../../../app_repositories/network/models/success_models/customer_nonbookable_survey_model/customer_nonbookable_survey_model.dart';

class ServicesListScreenController extends GetxController
    with WidgetsBindingObserver {
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  final ScrollController scrollController = ScrollController();
  var selectedDepartment = 'Facial'.obs;
  var selectedTreatment = ''.obs;
  var customerTreatmentsModel = CustomerTreatmentsModel().obs;
  var customerTreatmentDepartmentsList = <Treatments>[].obs;
  var customerTreatmentsList = <Treatments>[].obs;
  var customerTreatmentsFullList = <Treatments>[].obs;
  var treatmentDepartmentId = 0.obs;

  var isLoading = false.obs;

  var searchQuery = ''.obs;
  var filteredTreatmentsList = <Treatments>[].obs;

  RxInt loadingTreatmentId = RxInt(0);
  RxBool isButtonLoading = false.obs;
  var homeScreenData = CustomerTreatmentsModel().obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    servicesScreenData();
    var email = await appSecuredPreferences.retrieveEmailAddress();
    var password = await appSecuredPreferences.retrievePassword();
    debugPrint(
        "ServicesListScreenController onInit Email: $email, ServicesListScreenController onInit Password:$password");
    await Future.wait([
      Get.put(ServicesListScreenController()).fetchCustomerFullTreatments(),
    ]);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void resetScroll() {
    scrollController.jumpTo(0);
    // Or smooth scroll:
    // _scrollController.animateTo(
    //   0,
    //   duration: Duration(milliseconds: 300),
    //   curve: Curves.easeOut,
    // );
  }

  void showNoInternetDialog() {
    appCommonDialogWidget(
      context: Get.context!,
      content: "No internet connection. Please check your WiFi or mobile data.",
      gotItBtnName: "Try Again",
      onActionTap: () {
        Get.back(); // Close dialog
        onInit();
      },
    );
  }

  void selectDepartment({
    required String department,
    required int categoryId,
  }) {
    selectedDepartment.value = department;
    debugPrint("Category ID: $categoryId");

    treatmentDepartmentId.value = categoryId;
    debugPrint("Treatment Department Id: ${treatmentDepartmentId.value}");
    searchQuery.value = '';

    filterCustomerTreatments(categoryId: categoryId);
    resetScroll();
    update();
  }

  // Before Addons flow
  Future<void> selectTreatment(
      {required String selectedTreatmentName,
      required int treatmentId,
      required String treatmentImage,
      required int treatmentDuration,
      required String treatmentPrice,
      required int availableInAdvance,
      required String availableInAdvanceType}) async {
    selectedTreatment.value = selectedTreatmentName;
    debugPrint(
      "Selected Treatment: ${selectedTreatment.value}, Treatment ID: $treatmentId, Treatment Image URL: $treatmentImage, TreatmentPrice: $treatmentPrice",
    );
    try {
      loadingTreatmentId.value = treatmentId; // Set the loading treatment ID
      isButtonLoading.value = true;
      await fetchSurvey(
          selectedTreatmentName: selectedTreatmentName,
          treatmentId: treatmentId,
          treatmentImage: treatmentImage,
          treatmentDuration: treatmentDuration,
          treatmentPrice: treatmentPrice,
          availableInAdvance: availableInAdvance,
          availableInAdvanceType: availableInAdvanceType);
      // await Future.delayed(const Duration(seconds: 1));
    } finally {
      loadingTreatmentId.value = 0; // Reset after operation
      isButtonLoading.value = false;
    }
  }

  Future<void> fetchSurvey(
      {required String selectedTreatmentName,
      required int treatmentId,
      required String treatmentImage,
      required int treatmentDuration,
      required String treatmentPrice,
      required int availableInAdvance,
      required String availableInAdvanceType}) async {
    try {
      isLoading.value = true;
      update();
      print("Fetch Survey Selected Treatment ID: $treatmentId");

      var response = await apiService.performCustomGetRequest(
        context: Get.context!,
        endpoint:
            "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetNonBookableTreatmentEndpoint}/$treatmentId",
        successFromJson: (json) => QuestionnaireItem.fromJson,
      );

      // You can do something with the `response` if needed here

      showNonBookableDialog(
        context: Get.context!,
        selectedTreatmentName: selectedTreatmentName,
        treatmentDuration: treatmentDuration,
        treatmentId: treatmentId,
        treatmentImage: treatmentImage,
        treatmentPrice: treatmentPrice,
        availableInAdvance: availableInAdvance,
        availableInAdvanceType: availableInAdvanceType
      );
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
      // 🔍 Check if error is related to 502
      if (error.toString().contains("500")) {
        debugPrint("500 error");
        debugPrint(treatmentId.toString());
        debugPrint(selectedTreatmentName);
        debugPrint(treatmentImage);
        debugPrint(treatmentDuration.toString());
        debugPrint(treatmentPrice);
        await fetchAddons(
            treatmentId: treatmentId,
            selectedTreatmentName: selectedTreatmentName,
            treatmentImage: treatmentImage,
            treatmentDuration: treatmentDuration,
            treatmentPrice: treatmentPrice,
            availableInAdvance: availableInAdvance,
            availableInAdvanceType: availableInAdvanceType);
      }
    } finally {
      isLoading.value = false;
      appLoadingController.hideLoading();
      update();
    }
  }

  Future<void> fetchAddons(
      {required int treatmentId,
      required String selectedTreatmentName,
      required String treatmentImage,
      required int treatmentDuration,
      required String treatmentPrice,
      required int availableInAdvance,
      required String availableInAdvanceType}) async {
    try {
      isLoading.value = true;
      update();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      // var accessToken = appPreferences.getAccessToken();

      var response = await apiService.performCustomGetRequest(
        context: Get.context!,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        endpoint:
            "${ApiConstants.baseUrl}${ApiConstants.addOns}/$treatmentId/addons?access_token=$accessToken",
        successFromJson: (json) {
          final model = CustomerTreatmentsModel.fromJson(json);
          homeScreenData.value = model;
          if (model.treatments == null || model.treatments!.isEmpty) {
            Future.delayed(Duration(milliseconds: 20), () {
              final cleanedPrice = cleanPriceString(treatmentPrice);
              final parsedPrice = double.tryParse(cleanedPrice);
              debugPrint("Treatment ID: $treatmentId");
              debugPrint("Treatment Name: $selectedTreatmentName");
              debugPrint("Treatment ImageUrl: $treatmentImage");
              debugPrint("Treatment Duration: $treatmentDuration");
              debugPrint(
                  "Treatment Price: ${parsedPrice?.toStringAsFixed(0) ?? '0'}");
              Get.toNamed(
                AppRoutes.staffSelectionScreenTwo,
                arguments: {
                  'mainTreatmentId': treatmentId,
                  'mainTreatmentName': selectedTreatmentName,
                  'mainTreatmentImageUrl': treatmentImage,
                  'mainTreatmentDuration': treatmentDuration,
                  'mainTreatmentPrice': parsedPrice?.toStringAsFixed(0) ?? '0',
                  'availableInAdvance': availableInAdvance,
                  'availableInAdvanceType': availableInAdvanceType
                },
              );

              // Get.toNamed(
              //   AppRoutes.staffSelectionScreenTwo,
              //   arguments: [
              //     treatmentId,
              //     selectedTreatmentName,
              //     treatmentImage,
              //     treatmentDuration,
              //     treatmentPrice,
              //   ],
              // );
            });
          } else {
            Future.delayed(Duration(milliseconds: 20), () {
              Get.toNamed(
                AppRoutes.addonsScreen,
                arguments: [
                  treatmentId,
                  selectedTreatmentName,
                  treatmentImage,
                  treatmentDuration,
                  treatmentPrice,
                  availableInAdvance,
                  availableInAdvanceType
                ],
              );
            });
          }
          return model;
        },
      );
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  String cleanPriceString(String value) {
    // Removes all characters except digits and the decimal point
    return value.replaceAll(RegExp(r'[^0-9.]'), '');
  }

  void showNonBookableDialog({
    required BuildContext context,
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
    required int availableInAdvance,
    required String availableInAdvanceType
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: screenUtils.width(context: context) / 16),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 500, // square shape
            height: isIOS ? 280 : 280,
            decoration: BoxDecoration(
              color: AppColor.appBackgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
                Row(
                  children: [
                    Spacer(),
                    Image.asset(
                      AppImages.nonBookableDialogImage,
                      scale: 4,
                    ),
                    Spacer(),
                  ],
                ),
                SizedBox(height: screenUtils.height(context: context) / 28),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenUtils.width(context: context) / 8),
                  width: screenUtils.width(context: context),
                  // color: Colors.green,
                  child: appTextWidget(
                    context: context,
                    text: AppStrings.nonBookableDialogTitleText,
                    fontFamily: AppFonts.primaryFont,
                    fontWeight: FontWeight.normal,
                    textSize: 16.0,
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    appOutlinedButtonWidget3(
                      foregroundColor:
                          AppColor.primaryColor.withValues(alpha: 0.1),
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 20,
                      context: context,
                      buttonName:
                          AppStrings.nonBookableDialogOutlinedButtonText,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    SizedBox(width: screenUtils.width(context: context) / 20),
                    appElevatedButtonWidget2(
                        borderRadius: 5,
                        textSize: 13,
                        horizontalPadding:
                            screenUtils.width(context: context) / 20,
                        context: context,
                        buttonName:
                            AppStrings.nonBookableDialogElevatedButtonText,
                        onPressed: () {
                          Get.back();
                          Get.toNamed(
                            AppRoutes.nonBookableScreen,
                            arguments: [
                              selectedTreatmentName,
                              treatmentId,
                              treatmentImage,
                              treatmentDuration,
                              treatmentPrice,
                              availableInAdvance,
                              availableInAdvanceType
                            ],
                          );
                        }),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 35,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void backIconTapAction() {
    Get.back();
  }

  void servicesScreenData() async {
    // Retrieve calendars (not awaited if it's a sync method, or await if async)
    Get.put(OnboardingScreenController()).retrieveCalendars();
    try {
      appLoadingController.showLoading();
      update();

      await initializeDepartmentAndTreatments();
      await fetchCustomerTreatments();
      // await fetchCustomerFullTreatments();
      update();
    } finally {
      appLoadingController.hideLoading();
      update();
    }

    debugPrint("All services screen data loaded.");
  }

  Future<void> checkInternetConnection() async {
    await networkUtils.initializeNetworkConnectivity();
  }

  Future<void> fetchCustomerTreatmentDepartments(
      {bool hasRetried = false}) async {
    try {
      // appLoadingController.showLoading();
      // update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      // var accessToken = appPreferences.getAccessToken();

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerTreatmentsEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "IsProfessional": false,
          "AddonsOnly": false,
          "ExcludeAddons": false,
          "UsePaging": false,
          "PageNumber": 0,
          "PageSize": 0,
          "access_token": accessToken,
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );

      debugPrint(
          "Is response.errorMessage for fetchCustomerTreatmentDepartments is invalid access token: ${response.errorMessage ?? ""}");

      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");
        if (response.errorMessage == "invalid access token" && !hasRetried) {
          debugPrint(
              "Invalid Access Token from fetchCustomerTreatmentDepartments API. Refreshing token...");
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
          // Retry after refreshing token
          return await fetchCustomerTreatmentDepartments(hasRetried: true);
        }
      } else {
        //    final seenDepartments = <String>{};

        // // 🔽 Deduplicate departments first
        // customerTreatmentDepartmentsList.value =
        //     (response.treatments ?? []).where((treatment) {
        //   String? departmentName = treatment.category?.name;
        //   if (departmentName != null &&
        //       !seenDepartments.contains(departmentName)) {
        //     seenDepartments.add(departmentName);
        //     return true;
        //   }
        //   return false;
        // }).toList()

        //   // 🔽 Then sort departments ASCENDING by category name
        //   ..sort((a, b) =>
        //       (a.category?.name ?? '').compareTo(b.category?.name ?? ''));

        debugPrint("Customer Treatment Department API Called Successfully");
        customerTreatmentsModel.value = response;
        // Removing the duplicate departments
        Set<String> seenDepartments = {};
        customerTreatmentDepartmentsList.value =
            (response.treatments ?? []).where((treatment) {
          String? departmentName = treatment.category?.name;
          if (departmentName != null &&
              !seenDepartments.contains(departmentName)) {
            seenDepartments.add(departmentName);
            return true;
          }
          return false;
        }).toList();

        for (var department in customerTreatmentDepartmentsList) {
          debugPrint("Department: ${department.category?.name ?? 'No Name'}");
        }

        // Set the first department as selected by default
        if (customerTreatmentDepartmentsList.isNotEmpty) {
          selectedDepartment.value =
              customerTreatmentDepartmentsList.first.category?.name ?? '';
        }
      }
    } catch (error) {
      debugPrint("Customer Treatment Department API Exception: $error");
    } finally {
      // appLoadingController.hideLoading();
      // update();
    }
  }

  Future<void> initializeDepartmentAndTreatments() async {
    debugPrint("Initializing departments and treatments...");

    // Step 1: Fetch departments
    debugPrint("Fetching customer treatment departments...");
    await fetchCustomerTreatmentDepartments();

    // Step 2: Check if any departments were returned
    if (customerTreatmentDepartmentsList.isNotEmpty) {
      debugPrint(
          "Departments fetched successfully. Selecting first department...");

      final firstDepartment = customerTreatmentDepartmentsList.first;
      final departmentName = firstDepartment.category?.name ?? '';
      final categoryId = firstDepartment.category?.iD ?? 0;

      debugPrint("First department name: $departmentName");
      debugPrint("First department category ID: $categoryId");

      // Step 3: Select department if values are valid
      if (departmentName.isNotEmpty && categoryId != 0) {
        debugPrint("Valid department found. Calling selectDepartment()...");
        selectDepartment(department: departmentName, categoryId: categoryId);
      } else {
        debugPrint(
            "Invalid department name or category ID. Skipping selection.");
      }
    } else {
      debugPrint("No customer treatment departments found.");
    }

    debugPrint("Initialization complete.");
  }

  Future<void> fetchCustomerTreatments({bool retrying = false}) async {
    try {
      // appLoadingController.showLoading();
      // update();
      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      // var accessToken = appPreferences.getAccessToken();
      debugPrint("Access Token => $accessToken");

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerTreatmentsEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "IsProfessional": false,
          "AddonsOnly": false,
          "ExcludeAddons": false,
          "UsePaging": false,
          "PageNumber": 0,
          "PageSize": 0,
          "access_token": accessToken,
          "CategoryID": treatmentDepartmentId.value,
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );

      debugPrint("API response error: ${response.errorMessage ?? 'No error'}");

      if (response.errorMessage != null) {
        if (response.errorMessage == "invalid access token" && !retrying) {
          debugPrint("Invalid Access Token. Refreshing...");
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
          // Retry after successful token refresh
          await fetchCustomerTreatments(retrying: true);
        } else {
          debugPrint("API Error: ${response.errorMessage}");
        }
      } else {
        debugPrint("Customer Treatments API Called Successfully");
        customerTreatmentsModel.value = response;
        customerTreatmentsList.value = response.treatments ?? [];
        debugPrint("Customer Treatment List: ${customerTreatmentsList.value}");
        customerTreatmentsList.value = (response.treatments ?? [])
          ..sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
        filteredTreatmentsList.value = customerTreatmentsList;

        // Print all treatments fetched:
        for (var treatment in customerTreatmentsList) {
          debugPrint("Treatment Name: ${treatment.name ?? 'No Name'}");
          debugPrint("Treatment ID: ${treatment.iD ?? 'No ID'}");
          debugPrint(
              "Treatment Category: ${treatment.category?.name ?? 'No Category'}");
        }
      }
    } catch (error) {
      debugPrint("Customer Treatment API Exception: $error");
    } finally {
      // appLoadingController.hideLoading();
      // update();
    }
  }

  Future<void> fetchCustomerFullTreatments({bool retrying = false}) async {
    try {
      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      // var accessToken = appPreferences.getAccessToken();
      debugPrint("Access Token => $accessToken");

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerTreatmentsEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "IsProfessional": false,
          "AddonsOnly": false,
          "ExcludeAddons": false,
          "UsePaging": false,
          "PageNumber": 0,
          "PageSize": 0,
          "access_token": accessToken,
          // "CategoryID": treatmentDepartmentId.value,
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );

      debugPrint("API response error: ${response.errorMessage ?? 'No error'}");

      if (response.errorMessage != null) {
        if (response.errorMessage == "invalid access token" && !retrying) {
          debugPrint("Invalid Access Token. Refreshing...");
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
          // Retry after successful token refresh
          await fetchCustomerFullTreatments(retrying: true);
        } else {
          debugPrint("API Error: ${response.errorMessage}");
        }
      } else {
        // debugPrint("Customer Treatments API Called Successfully");
        // customerTreatmentsModel.value = response;
        // customerTreatmentsFullList.value = response.treatments ?? [];
        // debugPrint(
        //     "Customer Treatment List: ${customerTreatmentsFullList.value}");
        customerTreatmentsFullList.value = (response.treatments ?? [])
          ..sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
      }
    } catch (error) {
      debugPrint("Customer Treatment API Exception: $error");
    } finally {}
  }

  Future<void> filterCustomerTreatments(
      {required int? categoryId, bool retrying = false}) async {
    try {
      appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      // var accessToken = appPreferences.getAccessToken();

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerTreatmentsEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "LocationID": locationId,
          "IsProfessional": false,
          "AddonsOnly": false,
          "ExcludeAddons": false,
          "UsePaging": false,
          "PageNumber": 0,
          "PageSize": 0,
          "access_token": accessToken,
          "CategoryID": categoryId,
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );

      debugPrint(
          "Is response.errorMessage for filterCustomerTreatments is invalid access token: ${response.errorMessage ?? ""}");

      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        if (response.errorMessage == "invalid access token" && !retrying) {
          debugPrint(
              "Invalid Access Token from filterCustomerTreatments API. Refreshing token...");

          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);

          // Retry after refreshing token
          await filterCustomerTreatments(
              categoryId: categoryId, retrying: true);
          return;
        }
      } else {
        // debugPrint("Customer Treatments API Called Successfully");
        // customerTreatmentsModel.value = response;
        // customerTreatmentsList.value = response.treatments ?? [];
        customerTreatmentsList.value = (response.treatments ?? [])
          ..sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
        filteredTreatmentsList.value = customerTreatmentsList;
      }
    } catch (error) {
      debugPrint("Customer Treatments API Exception: $error");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  void serviceListCardsTapAction(
      {required String selectedTreatmentName,
      required int treatmentId,
      required String treatmentImage,
      required int treatmentDuration,
      required String treatmentPrice,
      required int availableInAdvance,
        required String availableInAdvanceType}) {
    debugPrint("Selected Treatment Name: $selectedTreatmentName");
    debugPrint("Selected Treatment ID: $treatmentId");
    debugPrint("Selected Treatment Image: $treatmentImage");
    debugPrint("Selected Treatment Duration: $treatmentDuration");
    var screenName = "Services List Screen";
    Get.toNamed(AppRoutes.serviceDescriptionScreen, arguments: [
      treatmentId,
      selectedTreatmentName,
      treatmentImage,
      treatmentDuration,
      screenName,
      treatmentPrice,
      availableInAdvance,
      availableInAdvanceType
    ]);
  }

  void leadingButtonTapAction() {
    Get.toNamed(AppRoutes.homeScreen);
  }

  // void searchTreatments(String query) {
  //   searchQuery.value = query;
  //   if (query.isEmpty) {
  //     // If search is empty, show all treatments for the selected category
  //     filteredTreatmentsList.value = customerTreatmentsList;
  //   } else {
  //     // Filter treatments based on name containing the search query (case insensitive)
  //     filteredTreatmentsList.value = customerTreatmentsList
  //         .where((treatment) =>
  //             treatment.name?.toLowerCase().contains(query.toLowerCase()) ??
  //             false)
  //         .toList();
  //   }
  //   update();
  // }
}
