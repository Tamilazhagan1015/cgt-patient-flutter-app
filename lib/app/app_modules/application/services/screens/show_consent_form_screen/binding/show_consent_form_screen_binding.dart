import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ShowConsentFormScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShowConsentFormScreenController>(() {
      return ShowConsentFormScreenController();
    });
  }
}

