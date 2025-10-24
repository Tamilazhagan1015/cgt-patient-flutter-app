import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ForgotPasswordSuccessScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordSuccessScreenController>(() {
      return ForgotPasswordSuccessScreenController();
    });
  }
}

