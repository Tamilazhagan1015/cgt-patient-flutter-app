import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SignUpScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpScreenController>(() {
      return SignUpScreenController();
    });
  }
}