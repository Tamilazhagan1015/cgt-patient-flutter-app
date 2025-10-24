import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ConsentFormScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsentFormScreenController>(() {
      return ConsentFormScreenController();
    });
  }
}

