import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentsCancelledScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentCancelledScreenController>(() {
      return AppointmentCancelledScreenController();
    });
  }
}

