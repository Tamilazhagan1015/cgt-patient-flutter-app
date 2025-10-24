import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class GlobalSearchScreenController extends GetxController {
  var isLoading = false.obs;
  var allTreatments = <Treatments>[].obs;
  var filteredTreatments = [].obs;
  // var filteredTreatments = <Treatments>[].obs;
  var searchQuery = ''.obs;

/*  @override
  void onInit() {
    super.onInit();
    // fetchAllTreatments();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      filteredTreatments.value = Get.arguments[0];
      debugPrint("Filtered Treatments: ${filteredTreatments.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
  }*/
  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      var passedTreatments = Get.arguments[0];
      filteredTreatments.value = passedTreatments;
      allTreatments.value = passedTreatments; // ✅ add this line
      debugPrint("Filtered Treatments: ${filteredTreatments.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
  }

  Future<void> fetchAllTreatments({bool retrying = false}) async {
    try {
      isLoading.value = true;
      update();

      var locationId = BookerApiConfig.cgtAestheticsLocationID;
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();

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
          // No CategoryID to get all treatments
        },
        successFromJson: (json) => CustomerTreatmentsModel.fromJson(json),
      );

      if (response.errorMessage != null) {
        debugPrint("API Error: ${response.errorMessage}");
        if (response.errorMessage == "invalid access token" && !retrying) {
          await Get.put(GuestTokenManager())
              .loginGuestUserToRefreshGuestLoginToken(context: Get.context!);
          await fetchAllTreatments(retrying: true);
          return;
        }
      } else {
        debugPrint("All Treatments API Called Successfully");
        allTreatments.value = response.treatments ?? [];
        filteredTreatments.value = allTreatments;
      }
    } catch (error) {
      debugPrint("All Treatments API Exception: $error");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void searchTreatments(String query) {
    searchQuery.value = query;

    if (query.isEmpty) {
      filteredTreatments.value = allTreatments;
    } else {
      filteredTreatments.value = allTreatments
          .where((treatment) =>
              treatment.name?.toLowerCase().contains(query.toLowerCase()) ??
              false)
          .toList();
    }
    update();
  }

  void treatmentSelected({
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
  }) {
    var screenName = "Global Search";
    Get.toNamed(AppRoutes.serviceDescriptionScreen, arguments: [
      treatmentId,
      selectedTreatmentName,
      treatmentImage,
      treatmentDuration,
      screenName,
      treatmentPrice,
    ]);
  }

  void serviceListCardsTapAction({
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
    required int availableInAdvance,
    required String availableInAdvanceType
  }) {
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

  Future<void> bookNow ({
    required String selectedTreatmentName,
    required int treatmentId,
    required String treatmentImage,
    required int treatmentDuration,
    required String treatmentPrice,
    required int availableInAdvance,
    required String availableInAdvanceType
  }) async {
    final servicesListController = Get.put(ServicesListScreenController());

    Get.put(ServicesListScreenController()).isButtonLoading.value = true;
    update();

    try {
      await servicesListController.selectTreatment(
        selectedTreatmentName: selectedTreatmentName,
        treatmentId: treatmentId,
        treatmentImage: treatmentImage,
        treatmentDuration: treatmentDuration,
        treatmentPrice: treatmentPrice,
        availableInAdvance: availableInAdvance,
        availableInAdvanceType: availableInAdvanceType
      );
    } catch (e) {
      // Optional: handle error or show snackbar
      print("Error during booking: $e");
    } finally {
      Get.put(ServicesListScreenController()).isButtonLoading.value = false;
      update();
    }
  }

}
