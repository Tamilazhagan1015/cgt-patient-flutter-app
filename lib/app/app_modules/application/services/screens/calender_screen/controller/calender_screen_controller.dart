import 'dart:convert';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';
import '../../../../../../app_repositories/network/models/success_models/staff_available_times_model/staff_available_times_model.dart';
import 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/staff_available_times_model/staff_available_times_model.dart'
    as booking_model;

class CalenderScreenController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var availableDate = DateTime.now().obs;
  var availableTimes = "".obs;
  var selectedDateFromCalenderScreen = "".obs;
  var selectedTimeFromCalenderScreen = "00:00:00".obs;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  var selectedSection = ''.obs;
  var selectedTimeIndex = (-1).obs;
  var timeWithAmPm = "".obs;
  var timeSlots = {};
  var staffAvailableDatesModel = StaffAvailableDatesModel().obs;
  var serviceCategoriesList = <ServiceCategories>[].obs;
  var staffAvailableTimesModel = StaffAvailableTimesModel().obs;
  var serviceCategoriesForTimesList = <Itinerary>[].obs;
  var selectedStaffName = "".obs;
  var treatmentId = 0.obs;
  var employeeId = 0.obs;
  var availableInAdvance = 0.obs;
  var availableInAdvanceType = "".obs;
  var treatmentName = "".obs;
  var treatmentImage = "".obs;
  var isWithAnyAvailableStaffStateSwitchToggleD = true.obs;
  var treatmentDuration = 0.obs;
  var availableDatesList = <DateTime>[].obs;

  RxList<Map<String, dynamic>> selectedAddOns = <Map<String, dynamic>>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    // await networkUtils.initializeNetworkConnectivity();
    // // Listen to connectivity changes
    // _connectivitySubscription = networkUtils.connectionStream.listen((status) {
    //   if (status == ConnectivityResult.none) {
    //     if (Get.currentRoute != AppRoutes.noInternetScreen) {
    //       Get.toNamed(AppRoutes.noInternetScreen);
    //     }
    //   } else {
    //     if (Get.currentRoute == AppRoutes.noInternetScreen) {
    //       Get.back();
    //       calenderScreenData(); // Refresh data when coming back online
    //     }
    //   }
    // });

    calenderScreenData();
  }

  @override
  void onClose() {
    print("Calender Page closed");
    super.onClose();
  }

  int availableInDays() {
    if (availableInAdvanceType.value == "days") {
      return availableInAdvance.value;
    } else {
      return (availableInAdvance.value * 30);
    }
  }

  void calenderScreenData() async {
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      selectedStaffName.value = Get.arguments[0];
      treatmentId.value = Get.arguments[1];
      employeeId.value = Get.arguments[2];
      treatmentName.value = Get.arguments[3];
      treatmentImage.value = Get.arguments[4];
      isWithAnyAvailableStaffStateSwitchToggleD.value = Get.arguments[5];
      treatmentDuration.value = Get.arguments[6];
      availableInAdvance.value = Get.arguments[8];
      availableInAdvanceType.value = Get.arguments[9];
      debugPrint(
          "Calender screen Selected Staff Name: ${selectedStaffName.value}");
      debugPrint("Day type: ${availableInAdvance.value.toInt()}");
      debugPrint("Type: ${availableInAdvanceType.value}");
      selectedAddOns
          .assignAll(List<Map<String, dynamic>>.from(Get.arguments[7] as List));
      debugPrint("selectedAddOns::::::::::${selectedAddOns}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    // selectedDate.value = availableDate.value;

    DateTime initialDate = availableDate.value;

    if (initialDate.weekday == DateTime.saturday) {
      initialDate = initialDate.add(Duration(days: 2));
    } else if (initialDate.weekday == DateTime.sunday) {
      initialDate = initialDate.add(Duration(days: 1));
    }

    selectedDate.value = initialDate;
    availableDate.value = initialDate;

    debugPrint("Selected Date: ${selectedDate.value}");
    String formattedDate = DateFormat("yyyy-MM-dd").format(selectedDate.value);
    selectedDateFromCalenderScreen.value = formattedDate;
    debugPrint(
        "Calender screen selectedDateFromCalenderScreen.value onInit: ${selectedDateFromCalenderScreen.value}");
    await fetchStaffAvailableDates();
    await fetchStaffAvailableTimes();
  }

  void updateSelectedDate({required DateTime date}) async {
    debugPrint("Selected Date: $date");
    selectedDate.value = date;
    availableDate.value = selectedDate.value;

    selectedTimeFromCalenderScreen.value = "00:00:00";
    timeWithAmPm.value = "";
    selectedTimeIndex.value = -1;
    selectedSection.value = "";

    debugPrint("availableDate.value ${availableDate.value}");
    String formattedDate = DateFormat("yyyy-MM-dd").format(selectedDate.value);
    selectedDateFromCalenderScreen.value = formattedDate;
    debugPrint(
        "selectedDateFromCalenderScreen.value ${selectedDateFromCalenderScreen.value}");

    await fetchStaffAvailableDates();
    await fetchStaffAvailableTimes();
  }

  void selectTime({
    required String section,
    required int index,
  }) {
    if (selectedSection.value != section) {
      selectedTimeIndex.value = -1;
    }

    selectedSection.value = section;
    selectedTimeIndex.value = index;

    String selectedTime = timeSlots[section]![index];
    DateTime time = DateFormat("hh:mm a").parse(selectedTime);
    String formattedTime = DateFormat("HH:mm:ss").format(time);

    // Store selected time values
    selectedTimeFromCalenderScreen.value = formattedTime;
    timeWithAmPm.value = selectedTime;

    // Find matching availability
    String fullStartTime =
        "${selectedDateFromCalenderScreen.value}T$formattedTime-07:00";
    booking_model.Availability? selectedAvailability =
        _findAvailabilityByStartTime(fullStartTime);

    if (selectedAvailability != null) {
      _updateAddOnsWithAvailabilityItems(selectedAvailability);
    }
  }

  void _updateAddOnsWithAvailabilityItems(
      booking_model.Availability availability) {
    final availabilityItems = availability.availabilityItems ?? [];

    // Create map for quick lookup by serviceId
    final availabilityMap = {
      for (var item in availabilityItems) item.serviceId: item
    };

    // Update each add-on with corresponding availability item
    final updatedAddOns = selectedAddOns.map((addOn) {
      final serviceId = addOn['id'];
      final item = availabilityMap[serviceId];

      if (item != null) {
        return {
          ...addOn,
          'startDateTime': item.startDateTime,
          'duration': item.duration,
          'employeeId': item.employeeId,
          // Add other fields you need from availabilityItem
        };
      }
      return addOn; // No match found
    }).toList();

    selectedAddOns.assignAll(updatedAddOns);
  }

  Future<void> fetchStaffAvailableDates() async {
    try {
      appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID.toString();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var guestLoginAccessToken = appPreferences.getGuestLoginAccessToken();
      var employeeID = employeeId.value.toString();
      var serviceId = treatmentId.value.toString();
      var isWithAnyAvailableStaffStateSwitchToggled =
          isWithAnyAvailableStaffStateSwitchToggleD;
      var rawDate = availableDate.value;
      debugPrint("Raw Date: $rawDate");
      var parsedDate = DateTime.parse(rawDate.toString());
      var parsedToDate = DateTime.now().add(Duration(days: availableInDays()));
      var fromDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      var toDate = DateFormat('yyyy-MM-dd').format(parsedToDate);
      debugPrint("From Date: $fromDate");
      debugPrint("Tooooo Date: $toDate");

      debugPrint("Location ID: $locationId");
      debugPrint("Subscription Key: $subscriptionKey");
      debugPrint("Guest Login Access Token: $guestLoginAccessToken");
      debugPrint("Employee ID: $employeeID");
      debugPrint("Service ID: $serviceId");
      debugPrint("From Date: $fromDate");
      debugPrint(
          "isWithAnyAvailableStaffStateSwitchToggled: $isWithAnyAvailableStaffStateSwitchToggled");
      List<Map<String, dynamic>> itineraryItems = [];

      // Main treatment
      Map<String, dynamic> mainTreatment = {
        "serviceId": treatmentId.value,
      };
      if (!isWithAnyAvailableStaffStateSwitchToggled.value) {
        mainTreatment["employeeId"] = employeeID;
      }
      itineraryItems.add(mainTreatment);

      // Add-ons
      for (var addOn in selectedAddOns) {
        if (!isWithAnyAvailableStaffStateSwitchToggled.value) {
          addOn["employeeId"] = employeeID;
        }
        itineraryItems.add({
          "serviceId": addOn['id'], // Use add-on ID
        });
      }

      var requestBody = {
        "locationId": locationId,
        "fromDateTime": "${fromDate}T00:00:00-06:00",
        "toDateTime": "${toDate}T23:59:59-06:00",
        "includeEmployees": true,
        "itineraries": [
          {
            "packageId": null,
            "itineraryItems": itineraryItems,
          }
        ]
      };
      debugPrint("Request Body: $requestBody");

      var response = await apiService.performPostRequest(
        context: Get.context!,
        payload: requestBody,
        endpoint: ApiConstants.staffAvailableDatesEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
          "Authorization": "Bearer $guestLoginAccessToken",
        },
        successFromJson: (json) => json,
      );
      if ((response["errorCode"] == "1000" ||
          response["errorMessage"] == "invalid access token")) {
        debugPrint(
            "Guest access token expired (dates). Refreshing and retrying...");

        await Get.put(GuestTokenManager())
            .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
        return await fetchStaffAvailableDates();
      }

      // if (response.containsKey('availability')) {
      //   List<dynamic> availabilityList = response['availability'] ?? [];

      //   for (var dateTimeStr in availabilityList) {
      //     debugPrint("Raw DateTime: $dateTimeStr");
      //     availableTimes.value = dateTimeStr;
      //     debugPrint("Stored Raw DateTime: $dateTimeStr");
      //     // await fetchStaffAvailableTimes();
      //   }
      // } else {
      //   debugPrint("Unexpected response format or no availability found.");
      // }
      if (response.containsKey('availability')) {
        List<dynamic> availabilityList = response['availability'] ?? [];

        // Parse and store API dates
        availableDatesList.assignAll(
          availabilityList
              .map((dateStr) => DateTime.parse(dateStr).toLocal())
              .toList(),
        );
        debugPrint("Available Dates: ${availableDatesList}");
      } else {
        debugPrint("Unexpected response format or no availability found.");
      }
    } catch (error) {
      debugPrint("Staff Available Dates API Exception: ${error.toString()}");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  Future<void> fetchStaffAvailableTimes() async {
    try {
      appLoadingController.showLoading();
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID.toString();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var guestLoginAccessToken = appPreferences.getGuestLoginAccessToken();
      var employeeID = employeeId.toString();
      var serviceId = treatmentId.value.toString();
      var isWithAnyAvailableStaffStateSwitchToggled =
          isWithAnyAvailableStaffStateSwitchToggleD.value;
      // var fromDateTime = availableTimes.value;
      print("availableTimes: ${availableTimes.value}");
      var fromDateTime = availableTimes.value.isNotEmpty
          ? availableTimes.value
          : "${selectedDateFromCalenderScreen.value}T00:00:00-07:00";
      List<Map<String, dynamic>> itineraryItems = [];

      Map<String, dynamic> mainTreatment = {
        "serviceId": treatmentId.value,
      };
      if (!isWithAnyAvailableStaffStateSwitchToggled) {
        mainTreatment["employeeId"] = employeeID;
      }
      itineraryItems.add(mainTreatment);
      // Map<String, dynamic> itineraryItem = {
      //   "serviceId": treatmentId.value,
      // };

      // itineraryItems.add(itineraryItem);
      // if (!isWithAnyAvailableStaffStateSwitchToggled) {
      //   itineraryItem["employeeId"] = employeeId;
      // }

      for (var addOn in selectedAddOns) {
        Map<String, dynamic> addOnItem = {
          "serviceId": addOn['id'],
        };
        if (!isWithAnyAvailableStaffStateSwitchToggled) {
          addOnItem["employeeId"] = employeeID;
        }
        itineraryItems.add(addOnItem);
      }

      debugPrint("Location ID For Times: $locationId");
      debugPrint("Subscription Key For Times: $subscriptionKey");
      debugPrint("Guest Login Access Token For Times: $guestLoginAccessToken");
      debugPrint("Employee ID For Times: $employeeId");
      debugPrint("Service ID For Times: $serviceId");
      debugPrint("From Date For Times: $fromDateTime");
      debugPrint(
          "isWithAnyAvailableStaffStateSwitchToggled For Times: $isWithAnyAvailableStaffStateSwitchToggled");
      var requestBody = {
        "locationId": locationId,
        "fromDateTime": fromDateTime,
        "toDateTime": fromDateTime,
        "includeEmployees": true,
        "itineraries": [
          {
            "packageId": null,
            "itineraryItems": itineraryItems,
            // [
            //   {
            //     "serviceId": treatmentId.value,
            //   },
            // ],
          }
        ]
      };
      debugPrint("Request Body::::: $requestBody");
      var response = await apiService.performPostRequest(
        context: Get.context!,
        // queryParams: {
        //   "LocationId": locationId,
        //   "fromDateTime": fromDateTime,
        //   if (!isWithAnyAvailableStaffStateSwitchToggled &&
        //       employeeID.isNotEmpty)
        //     "employeeId": employeeID,
        //   "serviceId": serviceId,
        // },
        payload: requestBody,
        endpoint: ApiConstants.staffAvailableTimesEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
          "Authorization": "Bearer $guestLoginAccessToken",
        },
        successFromJson: (json) {
          debugPrint("Raw Response JSON: ${jsonEncode(json)}");
          return StaffAvailableTimesModel.fromJson(json);
          // if (json is List && json.isNotEmpty) {
          //   return StaffAvailableTimesModel.fromJson(json.first);
          // } else if (json is Map<String, dynamic>) {
          //   return StaffAvailableTimesModel.fromJson(json);
          // } else {
          //   throw Exception("Unexpected API response format");
          // }
        },
      );

      staffAvailableTimesModel.value = response;
      serviceCategoriesForTimesList.value = response.itineraryList ?? [];

      updateAddOnsWithStartDateTime(response);

      extractAvailableTimesIfEmployeeIdQueryParamsPassed(response: response);

/*      // Determine which extraction method to use
      if (!isWithAnyAvailableStaffStateSwitchToggled && employeeID.isNotEmpty) {
        extractAvailableTimesIfEmployeeIdQueryParamsPassed(response: response);
      } else {
        extractAvailableTimesIfEmployeeIdQueryParamsNotPassed(
            response: response);
      }*/
    } catch (error) {
      debugPrint("Staff Available Times API Exception: ${error.toString()}");
    } finally {
      appLoadingController.hideLoading();
      update();
    }
  }

  booking_model.Availability? _findAvailabilityByStartTime(
      String startDateTime) {
    for (var itinerary in staffAvailableTimesModel.value.itineraryList ?? []) {
      for (var availability in itinerary.availabilities ?? []) {
        if (availability.startDateTime == startDateTime) {
          return availability;
        }
      }
    }
    return null;
  }

  void updateAddOnsWithStartDateTime(StaffAvailableTimesModel response) {
    final allAvailabilityItems = <AvailabilityItem>[];

    // Flatten all availability items
    response.itineraryList?.forEach((itinerary) {
      itinerary.availabilities?.forEach((availability) {
        availability.availabilityItems?.forEach((item) {
          allAvailabilityItems.add(item);
        });
      });
    });

    debugPrint(
        "🧩 All Flattened Availability Items: ${allAvailabilityItems.length}");

    // Skip the first item which is the main treatment
    final addOnAvailabilityItems = allAvailabilityItems.skip(1).toList();

    // Update only add-ons (excluding the main treatment)
    final updatedAddOns = selectedAddOns.asMap().entries.map((entry) {
      final index = entry.key;
      final addOn = entry.value;

      // Match with the corresponding addOn availability (index-wise)
      final matchingStartDateTime = index < addOnAvailabilityItems.length
          ? addOnAvailabilityItems[index].startDateTime
          : null;

      if (matchingStartDateTime != null) {
        return {
          ...addOn,
          'startDateTime': matchingStartDateTime,
        };
      }

      return addOn;
    }).toList();

    selectedAddOns.assignAll(updatedAddOns);

    debugPrint(
        "✅ Updated selectedAddOns with correct startDateTime: $selectedAddOns");
  }

  void extractAvailableTimesIfEmployeeIdQueryParamsPassed({
    required StaffAvailableTimesModel response,
  }) {
    Map<String, List<String>> extractedSlots = {
      'Morning': [],
      'Afternoon': [],
      'Evening': [],
    };

    final selectedDate = availableDate.value;
    final now = DateTime.now();

    for (var category in response.itineraryList ?? []) {
      for (var service in category.availabilities ?? []) {
        if (service.startDateTime != null) {
          DateTime startUtc = DateTime.parse(service.startDateTime!).toUtc();
          DateTime startPdt = startUtc.subtract(const Duration(hours: 5));

          // Create a slotDateTime using selected date but time from startPdt
          final slotDateTime = DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
            startPdt.hour,
            startPdt.minute,
          );

          if (slotDateTime.isAfter(now)) {
            String formattedTime = DateFormat('hh:mm a').format(startPdt);

            // Classify based on hour
            if (startPdt.hour < 12) {
              extractedSlots['Morning']!.add(formattedTime);
            } else if (startPdt.hour < 17) {
              extractedSlots['Afternoon']!.add(formattedTime);
            } else {
              extractedSlots['Evening']!.add(formattedTime);
            }
          }
        }
      }
    }

    timeSlots.assignAll(extractedSlots);
    update();
  }

  void nextButtonTapAction({required BuildContext context}) {
    debugPrint("Selected Date: ${selectedDateFromCalenderScreen.value}");
    debugPrint("Selected Time: ${selectedTimeFromCalenderScreen.value}");

    if (selectedTimeFromCalenderScreen.value == "00:00:00" ||
        selectedDateFromCalenderScreen.value.isEmpty) {
      appCommonDialogWidget(
        context: context,
        content: AppStrings.selectTime,
      );
    } else {
      var selectedDateAndTimeInPDTFormat =
          "${selectedDateFromCalenderScreen.value}T${selectedTimeFromCalenderScreen.value}-07:00";
      debugPrint(
          "Selected Date And Time In PDT Format: $selectedDateAndTimeInPDTFormat");
      Get.delete<
          AlmostThereScreenController>(); // Deleting the Almost There Screen Controller before entering into the almost there screen because its not updating the data all the time
      Get.toNamed(
        AppRoutes.almostThereScreen,
        arguments: [
          treatmentName.value,
          selectedStaffName.value,
          selectedDateFromCalenderScreen.value,
          timeWithAmPm.value,
          treatmentImage.value,
          treatmentId.value,
          employeeId.value,
          selectedTimeFromCalenderScreen.value,
          selectedDateAndTimeInPDTFormat,
          isWithAnyAvailableStaffStateSwitchToggleD.value,
          treatmentDuration.value,
          selectedAddOns.toList(),
        ],
      );
    }
  }

  void backIconTapAction() {
    Get.back();
  }
}
