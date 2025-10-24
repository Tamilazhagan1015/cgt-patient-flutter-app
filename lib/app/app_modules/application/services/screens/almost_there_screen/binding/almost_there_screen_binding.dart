import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AlmostThereScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AlmostThereScreenController>(() {
      return AlmostThereScreenController();
    });
  }
}

