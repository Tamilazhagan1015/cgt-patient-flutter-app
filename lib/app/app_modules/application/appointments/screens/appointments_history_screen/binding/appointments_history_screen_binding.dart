import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentsHistoryScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppointmentsHistoryScreenController>(() {
      return AppointmentsHistoryScreenController();
    });
  }
}

