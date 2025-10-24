import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/staff_calendar/screens/staff_calendar_screen/controller/staff_calendar_controller.dart';

import '../view/staff_calendar_view.dart';

class StaffCalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffCalendarController>(() {
      return StaffCalendarController();
    });
  }
}
