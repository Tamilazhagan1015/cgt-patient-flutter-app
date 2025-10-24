import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class StaffSelectionScreenTwoController extends GetxController {
  var customerEmployeesModel = CustomerEmployeesModel().obs;
  var results = <Results>[].obs;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  var treatmentImage = "".obs;
  var treatmentName = "".obs;
  var treatmentDuration = 0.obs;
  var treatmentId = 0.obs;
  var treatmentPrice = "".obs;
  var selectedEmployeeId = 0.obs;
  var availableInAdvance = 0.obs;
  var availableInAdvanceType = "".obs;
  var selectedToggleSwitchState = false.obs;
  var selectedStaffName = "".obs;

  RxList<Map<String, dynamic>> selectedAddOnsList =
      <Map<String, dynamic>>[].obs;

// To store employees for each add-on using add-on ID as key
  RxMap<int, List<Results>> addOnEmployeeMap = <int, List<Results>>{}.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    staffSelectedScreenTwoData();
    await fetchAllEmployees();
  }

  String formatPrice(String priceStr) {
    if (priceStr.endsWith('.0')) {
      return priceStr.replaceAll('.0', '');
    }
    return priceStr;
  }

  void staffSelectedScreenTwoData() {
    if (Get.arguments != null && Get.arguments is Map) {
      final args = Get.arguments as Map;

      treatmentName.value = args['mainTreatmentName'] ?? '';
      treatmentDuration.value = args['mainTreatmentDuration'] ?? 0;
      treatmentPrice.value = args['mainTreatmentPrice'] ?? '';
      treatmentImage.value = args['mainTreatmentImageUrl'] ?? '';
      treatmentId.value = args['mainTreatmentId'] ?? 0;
      availableInAdvance.value = args['availableInAdvance'] ?? 0;
      availableInAdvanceType.value = args['availableInAdvanceType'] ?? "";

      debugPrint(
          "Staff Selection Screen Treatment Name: ${treatmentName.value}");
      debugPrint(
          "Staff Selection Screen Treatment Duration: ${treatmentDuration.value}");
      debugPrint(
          "Staff Selection Screen Treatment Image: ${treatmentImage.value}");
      debugPrint(
          "Staff Selection Screen Treatment Price: ${treatmentPrice.value}");
      debugPrint("Staff Selection Screen Treatment ID: ${treatmentId.value}");
      final addOns = args['selectedAddOns'];
      if (addOns != null && addOns is List) {
        selectedAddOnsList.assignAll(List<Map<String, dynamic>>.from(addOns));
      }
    } else {
      debugPrint("Invalid or missing arguments");
    }
  }

  Future<void> fetchAllEmployees() async {
    appLoadingController.showLoading();
    update();

    // First: Call for main treatment
    final mainTreatmentResponse =
        await _fetchEmployeesForTreatment(treatmentId.value);

    if (mainTreatmentResponse != null) {
      customerEmployeesModel.value = mainTreatmentResponse;
      results.assignAll(mainTreatmentResponse.results ?? []);
    }

    // Second: Call for each add-on
    for (var addOn in selectedAddOnsList) {
      int? addOnId = addOn['id'];
      if (addOnId != null) {
        final addOnResponse = await _fetchEmployeesForTreatment(addOnId);
        if (addOnResponse != null) {
          addOnEmployeeMap[addOnId] = addOnResponse.results ?? [];
        }
      }
    }

    appLoadingController.hideLoading();
    update();
  }

  // Future<CustomerEmployeesModel?> _fetchEmployeesForTreatment(
  //     int treatmentID) async {
  //   try {
  //     var locationId = BookerApiConfig.cgtAestheticsLocationID;
  //     var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
  //     var accessToken = appPreferences.getGuestLoginAccessToken();

  //     var response = await apiService.performPostRequest(
  //       context: Get.context!,
  //       endpoint: ApiConstants.customerEmployeesEndpoint,
  //       headers: {
  //         "Ocp-Apim-Subscription-Key": subscriptionKey,
  //       },
  //       contentType: "application/json",
  //       payload: {
  //         "IgnoreFreelancers": true,
  //         "LocationID": locationId,
  //         "access_token": accessToken,
  //         "TreatmentID": treatmentID,
  //       },
  //       successFromJson: (json) => CustomerEmployeesModel.fromJson(json),
  //     );

  //     if (response.errorMessage != null) {
  //       if (response.errorMessage == "invalid access token") {
  //         await Get.put(GuestTokenManager())
  //             .loginGuestUserToRefreshGuestLoginToken(
  //           context: Get.context!,
  //         );
  //         return await _fetchEmployeesForTreatment(treatmentID); // Retry once
  //       }
  //       debugPrint("API Error: ${response.errorMessage}");
  //       return null;
  //     }

  //     return response;
  //   } catch (e) {
  //     debugPrint("Exception while fetching employees: $e");
  //     return null;
  //   }
  // }

Future<CustomerEmployeesModel?> _fetchEmployeesForTreatment(
    int treatmentID, {bool isRetrying = false}) async {
  try {
    var locationId = BookerApiConfig.cgtAestheticsLocationID;
    var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
    var accessToken = appPreferences.getGuestLoginAccessToken();

    var response = await apiService.performPostRequest(
      context: Get.context!,
      endpoint: ApiConstants.customerEmployeesEndpoint,
      headers: {
        "Ocp-Apim-Subscription-Key": subscriptionKey,
      },
      contentType: "application/json",
      payload: {
        "IgnoreFreelancers": true,
        "LocationID": locationId,
        "access_token": accessToken,
        "TreatmentID": treatmentID,
      },
      successFromJson: (json) => CustomerEmployeesModel.fromJson(json),
    );

    // ✅ Handle token expiry (only guest token refresh)
    if ((response.errorCode == 1000 ||
            response.errorMessage == "invalid access token") &&
        !isRetrying) {
      debugPrint("Guest access token expired. Refreshing and retrying...");

      if (Get.context != null && Get.context!.mounted) {
        await Get.put(GuestTokenManager())
            .loginGuestUserToRefreshGuestLoginToken(
          context: Get.context!,
        );

        // Retry once
        return await _fetchEmployeesForTreatment(
          treatmentID,
          isRetrying: true,
        );
      } else {
        debugPrint("Token refresh failed. Context not mounted.");
        return null;
      }
    }

    // Handle other API errors
    if (response.errorMessage != null) {
      debugPrint("API Error: ${response.errorMessage}");
      return null;
    }

    return response;
  } catch (e) {
    debugPrint("Exception while fetching employees: $e");
    return null;
  }
}

// List<Results> getCommonEmployeesAcrossAllTreatments() {
//   // Step 1: Create list of all sets
//   final List<Set<int>> allEmployeeIdSets = [];
//   // Main treatment employees
//   final mainIds = results.map((e) => e.iD).toSet();
//   allEmployeeIdSets.add(mainIds);
//   // Add-ons
//   for (var employeeList in addOnEmployeeMap.values) {
//     final ids = employeeList.map((e) => e.iD).whereType<int>().toSet();
//     allEmployeeIdSets.add(ids);
//   }
//   // Step 2: Find common employee IDs across all sets
//   final commonIds = allEmployeeIdSets.reduce((a, b) => a.intersection(b));
//   // Step 3: Filter full employee details from main list (or anywhere)
//   return results.where((e) => commonIds.contains(e.iD)).toList();
// }

  List<Results> getCommonEmployeesAcrossAllTreatments() {
    final List<Set<int>> allEmployeeIdSets = [];

    // Print all employee lists
    debugPrint("----- EMPLOYEE LISTS BEFORE FILTERING -----");

    // Main treatment employees (safe filtering)
    final mainIds =
        results.map((e) => e.iD).where((id) => id != null).cast<int>().toSet();
    allEmployeeIdSets.add(mainIds);

    debugPrint("Main Treatment Employees:");
    for (var emp in results) {
      debugPrint("Name: ${emp.displayName}, ID: ${emp.iD}");
    }

    // Add-on employees
    for (var entry in addOnEmployeeMap.entries) {
      final ids = entry.value
          .map((e) => e.iD)
          .where((id) => id != null)
          .cast<int>()
          .toSet();
      allEmployeeIdSets.add(ids);

      debugPrint("Add-On ID: ${entry.key} Employees:");
      for (var emp in entry.value) {
        debugPrint("Name: ${emp.displayName}, ID: ${emp.iD}");
      }
    }

    // Find common employee IDs
    final commonIds = allEmployeeIdSets.reduce((a, b) => a.intersection(b));
    debugPrint("----- COMMON EMPLOYEE IDs -----");
    debugPrint(commonIds.join(", "));

    // Filter employee objects
    final commonEmployees =
        results.where((e) => commonIds.contains(e.iD)).toList();

    debugPrint("----- FINAL COMMON EMPLOYEE OBJECTS -----");
    for (var emp in commonEmployees) {
      debugPrint("Name: ${emp.displayName}, ID: ${emp.iD}");
    }

    return commonEmployees;
  }

  // List<Results> getCommonEmployeesAcrossAllTreatments() {
  //   final List<Set<int>> allEmployeeIdSets = [];

  //   // Main treatment employees (safe filtering)
  //   final mainIds =
  //       results.map((e) => e.iD).where((id) => id != null).cast<int>().toSet();
  //   allEmployeeIdSets.add(mainIds);

  //   // Add-ons (safe filtering)
  //   for (var employeeList in addOnEmployeeMap.values) {
  //     final ids = employeeList
  //         .map((e) => e.iD)
  //         .where((id) => id != null)
  //         .cast<int>()
  //         .toSet();
  //     allEmployeeIdSets.add(ids);
  //   }

  //   // Intersect all sets
  //   final commonIds = allEmployeeIdSets.reduce((a, b) => a.intersection(b));

  //   // Filter full employee objects from the main treatment list
  //   return results.where((e) => commonIds.contains(e.iD)).toList();
  // }

  void toggleSwitch({required bool value, required BuildContext context}) {
    selectedToggleSwitchState.value = value;
    debugPrint("Toggle State: ${selectedToggleSwitchState.value}");

    // Reset the selected employee if toggle is turned off
    if (!selectedToggleSwitchState.value) {
      selectedEmployeeId.value = 0; // or null, based on your logic
      debugPrint("Resetting selected employee because toggle is OFF");
    }

    update();
  }

/*
  void toggleSwitch({required bool value, required BuildContext context}) {
    selectedToggleSwitchState.value = value;
    debugPrint("Toggle State: ${selectedToggleSwitchState.value}");
    update();
  }
*/

  void backIconTapAction() {
    Get.back();
  }

  void onDoctorSelected({
    required int employeeId,
    required String staffName,
  }) {
    selectedEmployeeId.value = employeeId;
    selectedStaffName.value = staffName;
    debugPrint("Selected Staff name: ${selectedStaffName.value}");
    debugPrint("Selected Staff ID: ${selectedEmployeeId.value}");
    update();
  }

  Future<void> fetchCustomerEmployees({bool isRetry = false}) async {
    try {
      appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      var treatmentID = treatmentId.value;

      debugPrint(
          "Staff selection screen controller Treatment ID: $treatmentID");
      debugPrint("Using Access Token: $accessToken");

      var response = await apiService.performPostRequest(
        context: Get.context!,
        endpoint: ApiConstants.customerEmployeesEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/json",
        payload: {
          "IgnoreFreelancers": true,
          "LocationID": locationId,
          "access_token": accessToken,
          "TreatmentID": treatmentID,
        },
        successFromJson: (json) => CustomerEmployeesModel.fromJson(json),
      );

      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");

        if (response.errorCode ==
                1000 && response.errorMessage == "invalid access token" && !isRetry) {
          debugPrint("Invalid Access Token detected. Refreshing...");

          // Refresh token
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(
            context: Get.context!,
          );

          // Re-fetch new token and retry
          var newToken = appPreferences.getGuestLoginAccessToken();
          debugPrint(
              "New Access Token after refresh in fetchCustomerEmployees Method: $newToken");

          // Retry with new token
          await fetchCustomerEmployees(isRetry: true);
          return;
        }
      } else {
        debugPrint("Customer Employees API Called Successfully");
        customerEmployeesModel.value = response;
        results.assignAll(response.results ?? []);
      }
    } catch (error) {
      debugPrint("Customer Employees API Exception: $error");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  void confirmNContinueButtonTapAction() {
    if (selectedToggleSwitchState.value == false &&
        selectedEmployeeId.value == 0) {
      appCommonDialogWidget(
          context: Get.context!,
          content:
              "Please choose a staff member, or turn on 'Assign Any Available Staff'");
      return;
    }

    debugPrint(
        "Selected Staff name Confirm Button: ${selectedStaffName.value}");

    debugPrint("Selected Staff ID Confirm Button: ${selectedEmployeeId.value}");
    if (selectedToggleSwitchState.value == true) {
      selectedEmployeeId.value = 0;
      selectedStaffName.value = "";
    }

    debugPrint(
        "Selected Staff name Confirm Button selectedToggleSwitchState.value == true means: ${selectedStaffName.value}");
    debugPrint(
        "Selected Staff ID Confirm Button selectedToggleSwitchState.value == true means: ${selectedEmployeeId.value}");

    Get.toNamed(
      AppRoutes.calenderScreen,
      arguments: [
        selectedStaffName.value,
        treatmentId.value,
        selectedEmployeeId.value,
        treatmentName.value,
        treatmentImage.value,
        selectedToggleSwitchState.value,
        treatmentDuration.value,
        selectedAddOnsList.toList(),
        availableInAdvance.value,
        availableInAdvanceType.value
      ],
    );
  }

  void showAddOnsDialog({
    required BuildContext context,
  }) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
            vertical: screenUtils.height(context: context) / 10,
            horizontal: screenUtils.width(context: context) / 20,
          ),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              // Max height to prevent dialog from overflowing the screen
              maxHeight: screenUtils.height(context: context) * 0.8,
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: screenUtils.height(context: context) / 30,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min, // Dynamic height
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                      child: Row(
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.addOnsText,
                            fontWeight: FontWeight.bold,
                            textSize: 18,
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              color: Colors.transparent,
                              height: 16,
                              width: 16,
                              child: Image.asset(AppIcons.cancelIcon),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: screenUtils.height(context: context) / 30),
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: selectedAddOnsList.length,
                      itemBuilder: (context, index) {
                        final addOn = selectedAddOnsList[index];
                        final name = addOn['name'] ?? 'No name';
                        // final price = int.tryParse(
                        //     addOn['price'].toString().replaceAll(RegExp(r'[^0-9]'), '')
                        // ) ?? 0;

                        final rawPrice = addOn['price'].toString();
                        final price = rawPrice.replaceAll(RegExp(r'\.0$'), '');

                        // final price = addOn['price'] ?? 0;
                        final duration = addOn['duration'] ?? 0;
                        final image = addOn['image'] ?? "";
                        debugPrint(
                            "selectedAddOnsList.length: ${selectedAddOnsList.length}");
                        return Container(
                          margin: EdgeInsets.symmetric(
                              horizontal:
                                  screenUtils.width(context: context) / 30),
                          padding: EdgeInsets.symmetric(
                              vertical:
                                  screenUtils.height(context: context) / 180,
                              horizontal:
                                  screenUtils.width(context: context) / 50),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColor.appBackgroundColor,
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.appSecondaryBackgroundColor
                                    .withAlpha(28),
                                blurRadius: 5,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: appNetworkImageWidget(
                                  fit: BoxFit.cover,
                                  imageUrl: image,
                                  context: context,
                                  imageHeight:
                                      screenUtils.height(context: context) / 18,
                                  imageWidth:
                                      screenUtils.width(context: context) / 8,
                                  errorWidgetContainerHeight:
                                      screenUtils.height(context: context) / 18,
                                  errorWidgetContainerWidth:
                                      screenUtils.width(context: context) / 8,
                                  errorImageScale: 3,
                                ),
                              ),
                              SizedBox(
                                  width:
                                      screenUtils.width(context: context) / 35),
                              Container(
                                width:
                                    screenUtils.width(context: context) / 2.5,
                                alignment: Alignment.centerLeft,
                                child: appTextWidget(
                                  textOverflow: TextOverflow.ellipsis,
                                  context: context,
                                  text: "$name",
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Spacer(),
                              appTextWidget(
                                context: context,
                                text: "\$$price",
                                textColor:
                                    AppColor.primaryTextColor.withAlpha(115),
                                fontWeight: FontWeight.bold,
                                textSize: 14,
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: screenUtils.height(context: context) / 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

/*  void showAddOnsDialog({
    required BuildContext context,
  }) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(

          insetPadding: EdgeInsets.symmetric(
            vertical: screenUtils.height(context: context) / 3,
              horizontal: screenUtils.width(context: context) / 20),
          elevation: 5,
          backgroundColor: AppColor.appBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            // width: 800, // square shape
            height: isIOS ? 500 : 480,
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
                    SizedBox(width: screenUtils.width(context: context) / 20),
                    appTextWidget(
                      context: context,
                      text: AppStrings.addOnsText,
                      fontWeight: FontWeight.bold,
                      textSize: 18,
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        color: Colors.transparent,
                        height: 16,
                        width: 16,
                        child: Image.asset(AppIcons.cancelIcon),
                      ),
                    ),
                    SizedBox(width: screenUtils.width(context: context) / 20),
                  ],
                ),
                SizedBox(height: screenUtils.height(context: context) / 28),
                ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: screenUtils.width(context: context) / 30),
                      padding: EdgeInsets.only(
                          right: screenUtils.width(context: context) / 30,
                          left: screenUtils.width(context: context) / 50,
                          top: screenUtils.height(context: context) / 180,
                          bottom: screenUtils.height(context: context) / 180),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColor.appBackgroundColor,
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.11),
                            blurRadius: 5,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: appNetworkImageWidget(
                              fit: BoxFit.cover,
                              imageUrl:
                                  "https://www.isaacluxe.co/wp-content/uploads/2024/01/Know-About-Botox-Treatment-for-Face.webp",
                              context: context,
                              imageHeight:
                                  screenUtils.height(context: context) / 18,
                              imageWidth:
                                  screenUtils.width(context: context) / 8,
                              errorWidgetContainerHeight:
                                  screenUtils.height(context: context) / 18,
                              errorWidgetContainerWidth:
                                  screenUtils.width(context: context) / 8,
                              errorImageScale: 3,
                            ),
                          ),
                          SizedBox(
                              width: screenUtils.width(context: context) / 35),
                          Container(
                            alignment: Alignment.centerLeft,
                            // color: Colors.yellow,
                            width: screenUtils.width(context: context) / 2.5,
                            child: appTextWidget(
                              textOverflow: TextOverflow.ellipsis,
                              context: context,
                              text: "Dermaplane Dermaplane",
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          appTextWidget(
                            context: context,
                            text: "\$254.00",
                            textColor: AppColor.primaryTextColor
                                .withValues(alpha: 0.45),
                            fontWeight: FontWeight.bold,
                            textSize: 14,
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: screenUtils.height(context: context) / 40,
                    );
                  },
                ),
                // SizedBox(
                //   height: screenUtils.height(context: context) / 35,
                // ),
              ],
            ),
          ),
        );
      },
    );
  }*/
}
