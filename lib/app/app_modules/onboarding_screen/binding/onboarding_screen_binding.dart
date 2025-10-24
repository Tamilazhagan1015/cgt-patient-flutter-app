import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class OnboardingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingScreenController>(() {
      return OnboardingScreenController();
    });
  }
}
