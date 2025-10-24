import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ForgotPasswordScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordScreenController>(() {
      return ForgotPasswordScreenController();
    });
  }
}

