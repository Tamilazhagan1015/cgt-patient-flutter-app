import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentsHistoryScreenController extends GetxController {
  var isSelected = false.obs;

  var isBookedTabDataFetched = false.obs;
  var isCompletedTabDataFetched = false.obs;
  var isCancelledTabDataFetched = false.obs;

  @override
  void onInit() {
    super.onInit();
    debugPrint("onInit() is being called");
    appointmentHistoryScreenData();
  }

  void backIconTapAction() {
    Get.back();
  }

  void trailingButtonTapAction() {
    Get.toNamed(AppRoutes.homeScreen);
  }

  Future<void> appointmentHistoryScreenData() async {
   // await Future.wait(
   //    [
        await fetchAppointmentBookedTabDataOnce();
        await fetchAppointmentCompletedTabDataOnce();
        await fetchAppointmentCancelledTabDataOnce();
      // ],
    // );
  }

  Future<void> fetchAppointmentBookedTabDataOnce() async {
    if (!isBookedTabDataFetched.value) {
      await Get.put(AppointmentBookedScreenController())
          .appointmentsBooked(context: Get.context!);
    }
    isBookedTabDataFetched.value = true; // Set the flag to true
    debugPrint("Booked Tab Data Fetched fetched successfully.");
  }

  Future<void> fetchAppointmentCompletedTabDataOnce() async {
    if (!isCompletedTabDataFetched.value) {
      await Get.put(AppointmentCompletedScreenController())
          .appointmentsCompleted(context: Get.context!);
    }
    isCompletedTabDataFetched.value = true; // Set the flag to true
    debugPrint("Completed Tab Data Fetched fetched successfully.");
  }

  Future<void> fetchAppointmentCancelledTabDataOnce() async {
    if (!isCancelledTabDataFetched.value) {
      await Get.put(AppointmentCancelledScreenController())
          .appointmentsCancelled(context: Get.context!);
    }
    isCancelledTabDataFetched.value = true; // Set the flag to true
    debugPrint("Cancelled Tab Data Fetched fetched successfully.");
  }
}
