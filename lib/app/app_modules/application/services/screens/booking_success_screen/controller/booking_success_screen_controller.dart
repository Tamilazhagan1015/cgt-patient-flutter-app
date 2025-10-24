import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class BookingSuccessScreenController extends GetxController {
  var isSelected = false.obs;
  var selectedDepartment = 'Facial'.obs;
  var selectedTreatment = ''.obs;
  var customerTreatmentsModel = CustomerTreatmentsModel().obs;
  var customerTreatmentDepartmentsList = <Treatments>[].obs;
  var customerTreatmentsList = <Treatments>[].obs;
  var date = "".obs;
  var time = "".obs;
  var timeWithAmPm = "".obs;
  var bookingID = "".obs;
  var bookingStaffName = "".obs;
  var bookingTreatmentName = "".obs;
  var bookingTreatmentImage = "".obs;
  var treatmentDuration = 0.obs;
  var treatmentId = 0.obs;
  var serviceName = ''.obs;
  var id = ''.obs;
  var userId = 0.obs;
  var paraList = <Map<String, dynamic>>[].obs;

  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  RxList<Map<String, dynamic>> selectedAddOns = <Map<String, dynamic>>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    bookingSuccessScreenData();
  }

  void showConsentFormDialog() {
    showDialog(
      barrierDismissible: false,
      context: Get.context!,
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
            width: 500,
            height: isIOS ? 270 : 270,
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
                      AppImages.consentFormDialogImage,
                      scale: 4,
                    ),
                    Spacer(),
                  ],
                ),
                SizedBox(height: screenUtils.height(context: context) / 25),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenUtils.width(context: context) / 8),
                  width: screenUtils.width(context: context),
                  // color: Colors.green,
                  child: appTextWidget(
                    context: context,
                    text: AppStrings.signConsentFormText,
                    fontFamily: AppFonts.primaryFont,
                    fontWeight: FontWeight.bold,
                    textSize: 18.0,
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
                          screenUtils.width(context: context) / 12,
                      context: context,
                      buttonName:
                          AppStrings.consentFormDialogOutlinedButtonText,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    SizedBox(width: screenUtils.width(context: context) / 20),
                    appElevatedButtonWidget2(
                      borderRadius: 5,
                      textSize: 13,
                      horizontalPadding:
                          screenUtils.width(context: context) / 12,
                      context: context,
                      buttonName:
                          AppStrings.consentFormDialogElevatedButtonText,
                      onPressed: () {
                        Get.back();
                        Get.toNamed(AppRoutes.consentFormScreen,
                            arguments: [treatmentId.value, false, "Appointment"]);
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: screenUtils.height(context: context) / 30,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void selectDepartment({
    required String department,
    required int categoryId,
  }) {
    selectedDepartment.value = department;
    debugPrint("Category ID: $categoryId");
    update();
  }

  void selectTreatment(String treatment) {
    selectedTreatment.value = treatment;
  }

  void backIconTapAction() {
    Get.back();
  }

  void bookingSuccessScreenData() async {
    final fetchedUserId = await appPreferences.getCustomerID();
    debugPrint("Fetched ID: $fetchedUserId");
    userId.value = fetchedUserId ?? 0;
    if (Get.arguments != null &&
        Get.arguments is List &&
        Get.arguments.isNotEmpty) {
      bookingID.value = Get.arguments[0];
      bookingStaffName.value = Get.arguments[1];
      bookingTreatmentName.value = Get.arguments[2];
      timeWithAmPm.value = Get.arguments[3];
      date.value = Get.arguments[4];
      bookingTreatmentImage.value = Get.arguments[5];
      time.value = Get.arguments[6];
      treatmentDuration.value = Get.arguments[7];
      treatmentId.value = Get.arguments[8];
      selectedAddOns.value = List<Map<String, dynamic>>.from(Get.arguments[9]);
      debugPrint(
          "selectedAddOns in booking success::::::::::${selectedAddOns}");
      debugPrint("Booking Success screen Booking ID: ${bookingID.value}");
      debugPrint(
          "Booking Success screen Booking Staff Name: ${bookingStaffName.value}");
      debugPrint(
          "Booking Success screen Booking Treatment Name: ${bookingTreatmentName.value}");
      debugPrint(
          "Booking Success screen Booking Treatment Time: ${timeWithAmPm.value}");
      debugPrint(
          "Booking Success screen Booking Treatment Date: ${date.value}");
    } else {
      debugPrint("Invalid or missing arguments");
    }
    await fetchConsentFormTemplate();
  }

  Future<void> fetchConsentFormTemplate() async {
    try {
      appLoadingController.isLoading.value = true;
      update();
      var response = await apiService.performCustomGetRequest(
          context: Get.context!,
          endpoint:
              "${ApiConstants.baseUrlCustom}${ApiConstants.customerTemplateConsentEndpoint}/${treatmentId.value}/${userId.value}",
          // endpoint: "${ApiConstants.customerTemplateConsentEndpoint}/2493703",
          successFromJson: (json) {
            debugPrint(
                "API Raw Response from fetchConsentFormTemplate: ${json.toString()}");
            if (json != null && json is Map<String, dynamic>) {
              // Only show dialog if signature is not "Signed"
              if (json['signature'] != "Signed") {
                showConsentFormDialog();
              }

              serviceName.value = json['serviceName'] ?? '';
              id.value = json['id'] ?? '';
              paraList.value =
                  List<Map<String, dynamic>>.from(json['content'] ?? []);
            }
            return null;
            // showConsentFormDialog();
            // if (json != null && json is Map<String, dynamic>) {
            //   serviceName.value = json['serviceName'] ?? '';
            //   id.value = json['id'] ?? '';
            //   paraList.value =
            //       List<Map<String, dynamic>>.from(json['content'] ?? []);
            // }
            // return null;
          });
    } catch (error) {
      debugPrint("API Exception fetchConsentFormTemplate: ${error.toString()}");
    } finally {
      appLoadingController.isLoading.value = false;
      update();
    }
  }

  // void doneButtonTapAction() async {
  //   // Deleting These controllers to make the apps flow working fine. Don't delete it
  // await _safelyDeleteTheController<StaffSelectionScreenTwoController>();
  // await _safelyDeleteTheController<CalenderScreenController>();
  // await _safelyDeleteTheController<BookingSuccessScreenController>();
  // await _safelyDeleteTheController<ServiceDescriptionScreenController>();
  // await _safelyDeleteTheController<NonBookableScreenController>();
  // await _safelyDeleteTheController<AddOnsScreenController>();
  // await _safelyDeleteTheController<AlmostThereScreenController>();
  //   await _safelyDeleteTheController<AppointmentsHistoryScreenController>();
  //   await _safelyDeleteTheController<AppointmentBookedScreenController>();
  //   await _safelyDeleteTheController<AppointmentCompletedScreenController>();
  //   await _safelyDeleteTheController<AppointmentCancelledScreenController>();

  //   // Navigate to main screen
  //   Get.toNamed(AppRoutes.botNavBar);

  //   // Ensure BotNavBarController is available before accessing it
  //   Future.delayed(const Duration(milliseconds: 10), () {
  //     if (Get.isRegistered<BotNavBarController>()) {
  //       final controller = Get.find<BotNavBarController>();
  //       controller.tabController?.animateTo(2);
  //       controller.botNavBarsIconsTapAction(index: 2);
  //     } else {
  //       debugPrint('BotNavBarController is not registered.');
  //     }
  //   });
  // }

  void doneButtonTapAction() async {
    await _safelyDeleteTheController<StaffSelectionScreenTwoController>();
    await _safelyDeleteTheController<CalenderScreenController>();
    await _safelyDeleteTheController<BookingSuccessScreenController>();
    await _safelyDeleteTheController<ServiceDescriptionScreenController>();
    await _safelyDeleteTheController<NonBookableScreenController>();
    await _safelyDeleteTheController<AddOnsScreenController>();
    await _safelyDeleteTheController<AlmostThereScreenController>();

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

// Helper function to safely delete if registered
  Future<void> _safelyDeleteTheController<T extends GetxController>() async {
    if (Get.isRegistered<T>()) {
      await Get.delete<T>();
    }
  }
}
