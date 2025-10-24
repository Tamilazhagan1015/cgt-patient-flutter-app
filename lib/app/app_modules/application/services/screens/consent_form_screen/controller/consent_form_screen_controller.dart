import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ConsentFormScreenController extends GetxController {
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
  var treatmentId = 0.obs;
  var paraList = <Map<String, dynamic>>[].obs;
  var initialsPerIndex = <int, Map<String, String>>{}.obs;
  var isFormPending = false.obs;
  var lastName = ''.obs;
  var fullName = ''.obs;
  var screenName = ''.obs;
  var isFormFilled = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    final fetchedFirstName = await appPreferences.getCustomerFirstName();
    debugPrint("Fetched Name: $fetchedFirstName");
    name.value = fetchedFirstName ?? '';

    final fetchedLastName = await appPreferences.getCustomerLastName();
    debugPrint("Fetched Name: $fetchedLastName");
    lastName.value = fetchedLastName ?? '';

    final fullNameValue =
        "${fetchedFirstName ?? ''} ${fetchedLastName ?? ''}".trim();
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
      debugPrint("Treatment ID: ${treatmentId.value}");
      isFormPending.value = Get.arguments[1];
      screenName.value = Get.arguments[2];
    }
    debugPrint("treatmentId: ${treatmentId.value}");
    await fetchTemplate();
    isFormValid();
  }

  Future<void> fetchTemplate() async {
    try {
      isLoading.value = true;
      update();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerTemplateConsentEndpoint}/${treatmentId.value}/${userId.value}",
          // endpoint: "${ApiConstants.customerTemplateConsentEndpoint}/2493703",
          successFromJson: (json) {
            debugPrint("API Raw Response: ${json.toString()}");
            if (json != null && json is Map<String, dynamic>) {
              serviceName.value = json['serviceName'] ?? '';
              id.value = json['id'] ?? '';
              paraList.value =
                  List<Map<String, dynamic>>.from(json['content'] ?? []);
            }
            return null;
          });
    } catch (error) {
      debugPrint("API Exception fetchTemplate: ${error.toString()}");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  void backIconTapAction() {
    Get.back();
  }

  Future<void> onInitialTapped(int index) async {
    // tappedInitialIndex.value = index;

    await fetchSignature(); // Check for existing signature

    if (initials.value.isNotEmpty && initialFontType.value.isNotEmpty) {
      initialsPerIndex[index] = {
        "initials": initials.value,
        "font": initialFontType.value,
      };
      update();
      isFormValid();
    } else {
      Get.toNamed(
        AppRoutes.signatureSelectionScreen,
      );
    }
  }

  // void onSignatureTapped(int index) async {
  //   await fetchSignature();
  //
  //   if (fontType.value.isNotEmpty && fullName.value.isNotEmpty) {
  //     signaturePerIndex[index] = {
  //       "signature": fullName.value,
  //       "font": fontType.value,
  //     };
  //     update();
  //     isFormValid();
  //   } else {
  //     Get.toNamed(AppRoutes.signatureSelectionScreen);
  //   }
  // }

  void onSignatureTapped(int index) async {
    tappedSign.value = index;

    await fetchSignature();

    // Check if both signature and font are present
    if (fontType.value.isNotEmpty &&
        fullName.value.isNotEmpty &&
        isSignatureAdded.value) {
      signaturePerIndex[index] = {
        "signature": fullName.value,
        "font": fontType.value,
      };
      update();
      isFormValid();
    } else {
      Get.toNamed(AppRoutes.signatureSelectionScreen);
    }
  }

  Future<void> fetchSignature() async {
    try {
      isLoading.value = true;
      update();

      await apiService.performCustomGetRequest(
        context: Get.context!,
        endpoint:
            "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}/${userId.value}",
        successFromJson: (json) {
          debugPrint("API Raw Response: ${json.toString()}");

          final fetchedFontType = json["fontType"];
          final fetchedFullName = fullName.value;
          final fetchedInitials = json["initials"];
          final fetchedInitialFontType = json["initialFontType"];

          // Only set if both font and initials are provided
          if (fetchedFontType != null &&
              fetchedFontType.toString().trim().isNotEmpty &&
              fetchedInitialFontType != null &&
              fetchedInitialFontType.toString().trim().isNotEmpty) {
            isSignatureAdded.value = true;
            fontType.value = fetchedFontType;
            initials.value = fetchedInitials;
            initialFontType.value = fetchedInitialFontType;
          } else {
            isSignatureAdded.value = false;
          }

          return null;
        },
      );
    } catch (error) {
      final errorString = error.toString();
      if (errorString.contains("404")) {
        debugPrint("404 Not Found");
      } else {
        debugPrint("API Exception fetchSignature: $errorString");
      }
    } finally {
      isLoading.value = false;
      update();
    }
  }

  // Future<void> fetchSignature() async {
  //   try {
  //     isLoading.value = true;
  //     update();
  //     var response = await apiService.performCustomGetRequest(
  //         context: Get.context!,
  //         endpoint:
  //         "${ApiConstants.customerGetSignatureEndpoint}/${userId.value}",
  //         successFromJson: (json) {
  //           debugPrint("API Raw Response: ${json.toString()}");
  //           if (json["fontType"] != null) {
  //             isSignatureAdded.value = true;
  //             fontType.value = json["fontType"];
  //             initials.value = json["initials"];
  //             initialFontType.value = json["initialFontType"];
  //           }
  //           return null;
  //         }
  //         );
  //   } catch (error) {
  //     debugPrint("API Exception fetchSignature: ${error.toString()}");
  //   } finally {
  //     isLoading.value = false;
  //     update();
  //   }
  // }

  Future<void> submitConsentForm() async {
    try {
      isLoading.value = true;
      update();

      // Construct the request body using fetched data
      Map<String, dynamic> requestBody = {
        "customerId": userId.value,
        "serviceId": id.value,
        "serviceName": serviceName.value,
        "customerName": fullName.value,
        "signatureFlag": isSignatureAdded.value,
        "content": paraList,
        "createdAt": DateTime.now().toUtc().toIso8601String(),
      };

      debugPrint("Submitting Consent Form: $requestBody");

      await apiService.simplePostRequest(
        endpoint:
            "${ApiConstants.baseUrlCustom}${ApiConstants.customerSubmitConsentFormEndpoint}",
        payload: requestBody,
        successFromJson: (json) {
          debugPrint("Submit Response: $json");
          appCommonDialogWidget(
            context: Get.context!,
            title: AppStrings.consentFormSubmittedTitleText,
            content:
                "Your consent has been successfully recorded and will apply to all future appointments of this and associated services",
            gotItBtnName: AppStrings.ok,
            gotItButtonTextSize: 15,
            buttonWidth: 80,
            onActionTap: () async {
              // Deleting These controllers to make the apps flow working fine. Don't delete it
              await _safelyDeleteTheController<
                  StaffSelectionScreenTwoController>();
              await _safelyDeleteTheController<CalenderScreenController>();
              await _safelyDeleteTheController<
                  BookingSuccessScreenController>();
              await _safelyDeleteTheController<
                  ServiceDescriptionScreenController>();
              await _safelyDeleteTheController<NonBookableScreenController>();
              await _safelyDeleteTheController<AddOnsScreenController>();
              await _safelyDeleteTheController<AlmostThereScreenController>();
              // await _safelyDeleteTheController<AppointmentsHistoryScreenController>();
              // await _safelyDeleteTheController<AppointmentBookedScreenController>();
              // await _safelyDeleteTheController<AppointmentCompletedScreenController>();
              // await _safelyDeleteTheController<AppointmentCancelledScreenController>();

             //  Get.toNamed(AppRoutes.botNavBar);
              if (screenName.value == "Booked") {
                Future.delayed(Duration(milliseconds: 100), () {
                  Get.offAllNamed(AppRoutes.botNavBar);
                  final appointmentController = Get.find<AppointmentBookedScreenController>();
                  appointmentController.reloadPage();
                });
              }
              else {
                Future.delayed(Duration(milliseconds: 100), () {
                  if (Get.isRegistered<BotNavBarController>()) {
                    final controller = Get.find<BotNavBarController>();
                    controller.scaffoldKey.currentState
                        ?.closeDrawer();
                    controller.tabController?.animateTo(2);
                    controller.botNavBarsIconsTapAction(index: 2);
                    Get.offAllNamed(AppRoutes.botNavBar);
                  } else {
                    debugPrint('BotNavBarController is not registered.');
                  }
                });
              }
            },
          );
          return null;
        },
      );
    } catch (e) {
      debugPrint("Submit Error: ${e.toString()}");
      appCommonDialogWidget(
        context: Get.context!,
        content: "Already Customer has signed the consent form.",
        gotItBtnName: AppStrings.ok,
        gotItButtonTextSize: 15,
        buttonWidth: 80,
        onActionTap: () {
          Get.back();
        },
      );
    } finally {
      isLoading.value = false;
      update();
    }
  }

  // Helper function to safely delete if registered
  Future<void> _safelyDeleteTheController<T extends GetxController>() async {
    if (Get.isRegistered<T>()) {
      await Get.delete<T>();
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
          isFormFilled.value = false;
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
      isFormFilled.value = false;
      update();
      return false;
    }

    // Clear error message if all is good
    signatureErrorMessage.value = "";
    isFormFilled.value = true;
    update();
    return true;
  }
}
