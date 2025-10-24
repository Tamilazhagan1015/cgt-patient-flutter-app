import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AddOnsScreenController extends GetxController {
  var treatmentImage = "".obs;
  var treatmentName = "".obs;
  var treatmentDuration = 0.obs;
  var treatmentId = 0.obs;
  var treatmentPrice = 0.0.obs; // Changed from String to double
  var availableInAdvance = 0.obs;
  var availableInAdvanceType = "".obs;
  var isLoading = false.obs;
  var homeScreenData = CustomerTreatmentsModel().obs;
  var selectedTreatmentIndices = <int>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await staffSelectedScreenTwoData();
  }

  Future<void> staffSelectedScreenTwoData() async {
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      debugPrint("Get.arguments: ${Get.arguments}");
      treatmentId.value = Get.arguments[0];
      treatmentName.value = Get.arguments[1];
      treatmentImage.value = Get.arguments[2];
      treatmentDuration.value = Get.arguments[3];
      availableInAdvance.value = Get.arguments[5];
      availableInAdvanceType.value = Get.arguments[6];
      final rawPrice = Get.arguments[4];
      debugPrint("Raw Treatment Price Argument: $rawPrice");
      // Remove all non-numeric/non-dot chars before parsing
      final cleanedPriceString =
          rawPrice.toString().replaceAll(RegExp(r'[^0-9.]'), '');
      treatmentPrice.value = double.tryParse(cleanedPriceString) ?? 0.0;
      debugPrint("Parsed Treatment Price: ${treatmentPrice.value}");
    } else {
      debugPrint(" Staff Invalid or missing arguments");
    }
    await fetchAddons();
  }

  /*Future<void> staffSelectedScreenTwoData() async {
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      treatmentId.value = Get.arguments[0];
      treatmentName.value = Get.arguments[1];
      treatmentImage.value = Get.arguments[2];
      treatmentDuration.value = Get.arguments[3];
      treatmentPrice.value =
          double.tryParse(Get.arguments[4].toString()) ?? 20.0;
      debugPrint("Treatment Price: ${treatmentPrice.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    await fetchAddons();
  }*/

  Future<void> fetchAddons() async {
    try {
      isLoading.value = true;
      update();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      var response = await apiService.performCustomGetRequest(
        context: Get.context!,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        endpoint:
            "${ApiConstants.baseUrl}${ApiConstants.addOns}/${treatmentId.value}/addons?access_token=$accessToken",
        successFromJson: (json) {
          final model = CustomerTreatmentsModel.fromJson(json);
          homeScreenData.value = model;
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

  bool canSelectMore() => selectedTreatmentIndices.length < 5;

  void toggleSelection(int index) {
    if (selectedTreatmentIndices.contains(index)) {
      selectedTreatmentIndices.remove(index);
    } else {
      if (canSelectMore()) {
        selectedTreatmentIndices.add(index);
      } else {
        appCommonDialogWidget(
          context: Get.context!,
          content: AppStrings.addOnsScreenLimitReachedDialogContent,
          title: AppStrings.addOnsScreenLimitReachedDialogTitle,
        );
      }
    }
  }

  double get totalAddOnsPrice {
    final treatments = homeScreenData.value.treatments ?? [];
    return selectedTreatmentIndices.fold(0.0, (sum, index) {
      final price = treatments[index].price?.amount ?? 0.0;
      return sum + price;
    });
  }

  int get totalAddOnsDuration {
    final treatments = homeScreenData.value.treatments ?? [];
    return selectedTreatmentIndices.fold(0, (sum, index) {
      final duration = treatments[index].treatmentDuration ?? 0;
      return sum + duration;
    });
  }

  int get totalDuration => treatmentDuration.value + totalAddOnsDuration;

  double get totalPrice => treatmentPrice.value + totalAddOnsPrice;
}

/*class AddOnsScreenController extends GetxController {
  var treatmentImage = "".obs;
  var treatmentName = "".obs;
  var treatmentDuration = 0.obs;
  var treatmentId = 0.obs;
  var treatmentPrice = "".obs;
  var isLoading = false.obs;
  var homeScreenData = CustomerTreatmentsModel().obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await staffSelectedScreenTwoData();
  }

  Future<void> staffSelectedScreenTwoData() async {
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      treatmentId.value = Get.arguments[0];
      treatmentName.value = Get.arguments[1];
      treatmentImage.value = Get.arguments[2];
      treatmentDuration.value = Get.arguments[3];
      treatmentPrice.value = Get.arguments[4];
      debugPrint(
          "Add Ons Screen Controller Treatment ID: ${treatmentId.value}");
      debugPrint(
          "Add Ons Screen Controller Treatment Name: ${treatmentName.value}");
      debugPrint(
          "Add Ons Screen Controller Treatment Image: ${treatmentImage.value}");
      debugPrint(
          "Add Ons Screen Controller Treatment Duration: ${treatmentDuration.value}");
      debugPrint(
          "Add Ons Screen Controller Treatment Price: ${treatmentPrice.value}");

      // debugPrint(treatmentPrice.value);
    } else {
      debugPrint("Invalid or missing arguments");
    }
    await fetchAddons();
  }

  Future<void> fetchAddons() async {
    try {
      isLoading.value = true;
      update();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var accessToken = appPreferences.getGuestLoginAccessToken();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          headers: {
            "Ocp-Apim-Subscription-Key": subscriptionKey,
          },
          // endpoint:
          //     "${ApiConstants.baseUrl}${ApiConstants.addOns}/${treatmentId.value}/addons?access_token=$accessToken",
          endpoint:
              "${ApiConstants.baseUrl}${ApiConstants.addOns}/2493708/addons?access_token=$accessToken",
          // "${ApiConstants.baseUrl}${ApiConstants.addOns}/${treatmentId.value}/addons?access_token=$accessToken",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            final model = CustomerTreatmentsModel.fromJson(json);
            homeScreenData.value = model;
            return model;
          });
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  var selectedTreatmentIndices = <int>[].obs;

  bool canSelectMore() => selectedTreatmentIndices.length < 5;

  void toggleSelection(int index) {
    print("Add ons Tapped");
    if (selectedTreatmentIndices.contains(index)) {
      selectedTreatmentIndices.remove(index);
    } else {
      if (canSelectMore()) {
        selectedTreatmentIndices.add(index);
      } else {
        // Get.snackbar("Limit reached", "You can select up to 5 treatments only.");
        appCommonDialogWidget(
          context: Get.context!,
          content: AppStrings.addOnsScreenLimitReachedDialogContent,
          title: AppStrings.addOnsScreenLimitReachedDialogTitle,
        );
      }
    }
  }
}*/
