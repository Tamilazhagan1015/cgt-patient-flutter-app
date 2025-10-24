import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import '../controller/staff_calendar_2_controller.dart';

class StaffCalendar2Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffCalendar2Controller>(() {
      return StaffCalendar2Controller();
    });
  }
}
