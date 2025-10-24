import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class StaffSelectionScreenTwoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffSelectionScreenTwoController>(() {
      return StaffSelectionScreenTwoController();
    });
  }
}

