import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ShowConsentFormScreenController extends GetxController {
  var signatureFieldTextEditingController = TextEditingController().obs;
  var signatureFieldFocusNode = FocusNode().obs;
  var signatureErrorMessage = "".obs;
  var name = ''.obs;
  var id = ''.obs;

  var signaturePerIndex = <int, Map<String, String>>{}.obs;

  var tappedInitialIndex = (-1).obs;

  var tappedSign = (-1).obs;

  var userId = 0.obs;
  var isSignatureAdded = false.obs;
  var isLoading = false.obs;
  var fontType = "Roboto".obs;

  var initials = ''.obs;
  var initialFontType = "Roboto".obs;

  var serviceName = ''.obs;

  var lastName = ''.obs;
  var fullName = ''.obs;

  var signatureFlag = false.obs;

  var treatmentId = 0.obs;
  var paraList = <Map<String, dynamic>>[].obs;

  var initialsPerIndex = <int, Map<String, String>>{}.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    final fetchedName = await appPreferences.getCustomerFirstName();
    debugPrint("Fetched Name: $fetchedName");
    name.value = fetchedName ?? '';

    final fetchedLastName = await appPreferences.getCustomerLastName();
    debugPrint("Fetched Name: $fetchedLastName");
    lastName.value = fetchedLastName ?? '';

    final fullNameValue =
        "${fetchedName ?? ''} ${fetchedLastName ?? ''}".trim();
    debugPrint("Full Name: $fullNameValue");
    fullName.value = fullNameValue;

    final fetchedUserId = await appPreferences.getCustomerID();
    debugPrint("Fetched ID: $fetchedUserId");
    userId.value = fetchedUserId ?? 0;
    id.value = (fetchedUserId.toString());
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      treatmentId.value = Get.arguments[0];
    }
    debugPrint("treatmentId: ${treatmentId.value}");
    await fetchSignature();
    await fetchTemplate();
  }

  Future<void> fetchTemplate() async {
    try {
      isLoading.value = true;
      update();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          // endpoint: "${ApiConstants.baseUrlCustom}${ApiConstants.customerViewConsentFormEndpoint}/100/2493707",
          endpoint: "${ApiConstants.baseUrlCustom}${ApiConstants.customerViewConsentFormEndpoint}/${userId.value}/${treatmentId.value}",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            if (json != null && json is Map<String, dynamic>) {
              serviceName.value = json['serviceName'] ?? '';
              id.value = json['serviceId'] ?? '';
              signatureFlag.value = json['signatureFlag'] ?? false;
              paraList.value =
                  List<Map<String, dynamic>>.from(json['content'] ?? []);
            }
            return null;
          });
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void backIconTapAction() {
    Get.back();
  }

  Future<void> onInitialTapped(int index) async {
    await fetchSignature(); // Check for existing signature
    if (initials.value.isNotEmpty && initialFontType.value.isNotEmpty) {
      initialsPerIndex[index] = {
        "initials": initials.value,
        "font": initialFontType.value,
      };
      update();
    } else {
      Get.toNamed(
        AppRoutes.signatureSelectionScreen,
      );
    }
  }

  void onSignatureTapped(int index) async {
    await fetchSignature(); // fetch existing if available

    if (fontType.value.isNotEmpty && name.value.isNotEmpty) {
      signaturePerIndex[index] = {
        "signature": name.value,
        "font": fontType.value,
      };
      update();
    } else {
      Get.toNamed(AppRoutes.signatureSelectionScreen);
    }
  }

  Future<void> fetchSignature() async {
    try {
      isLoading.value = true;
      update();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}/${userId.value}",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            if (json["fontType"] != null) {
              isSignatureAdded.value = true;
              fontType.value = json["fontType"];
              initials.value = json["initials"];
              initialFontType.value = json["initialFontType"];
            }
            return null;
          });
    } catch (error) {
      debugPrint("API Exception: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<void> submitConsentForm() async {
    try {
      isLoading.value = true;
      update();

      // Construct the request body using fetched data
      Map<String, dynamic> requestBody = {
        "customerId": userId.value,
        "serviceId": id.value,
        "serviceName": serviceName.value,
        "customerName": name.value,
        "signatureFlag": isSignatureAdded.value,
        "content": paraList,
        "createdAt": DateTime.now().toUtc().toIso8601String(),
      };

      debugPrint("Submitting Consent Form: $requestBody");

      await apiService.simplePostRequest(
        endpoint: "${ApiConstants.baseUrlCustom}${ApiConstants.customerSubmitConsentFormEndpoint}",
        payload: requestBody,
        successFromJson: (json) {
          debugPrint("Submit Response: $json");
          appCommonDialogWidget(
            context: Get.context!,
            title: AppStrings.successText,
            content: "Your consent form submitted successfully.",
            gotItBtnName: AppStrings.ok,
            gotItButtonTextSize: 15,
            buttonWidth: 80,
            onActionTap: () {
              Get.offAllNamed(AppRoutes.botNavBar);
            },
          );
          return null;
        },
      );
    } catch (e) {
      debugPrint("Submit Error: ${e.toString()}");
      Get.snackbar("Error", "Failed to submit consent form");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  bool isFormValid() {
    // Check if all initials are added
    for (var i = 0; i < paraList.length; i++) {
      final section = paraList[i];
      final type = section['type'] ?? '';
      if (type == "Initial") {
        final initialsData = initialsPerIndex[i];
        if (initialsData == null || initialsData.isEmpty) {
          signatureErrorMessage.value = "Please add all initials.";
          update();
          return false;
        }
      }
    }

    // Check if signature is added
    final signatureData =
        signaturePerIndex[0]; // or loop if you support multiple
    if (signatureData == null || signatureData.isEmpty) {
      signatureErrorMessage.value = "Please add a signature.";
      update();
      return false;
    }

    // Clear error message if all is good
    signatureErrorMessage.value = "";
    update();
    return true;
  }
}
