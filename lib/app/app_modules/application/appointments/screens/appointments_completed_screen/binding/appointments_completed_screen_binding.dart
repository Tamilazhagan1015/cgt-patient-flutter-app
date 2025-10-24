import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentsCompletedScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentCompletedScreenController>(() {
      return AppointmentCompletedScreenController();
    });
  }
}

