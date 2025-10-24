import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashScreenController>(() {
      return SplashScreenController();
    });
  }
}