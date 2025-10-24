import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class CalenderScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CalenderScreenController>(() {
      return CalenderScreenController();
    });
  }
}

