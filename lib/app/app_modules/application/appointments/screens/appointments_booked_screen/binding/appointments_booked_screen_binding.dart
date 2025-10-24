import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentsBookedScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentBookedScreenController>(() {
      return AppointmentBookedScreenController();
    });
  }
}
