import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AddOnsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddOnsScreenController>(() {
      return AddOnsScreenController();
    });
  }
}

