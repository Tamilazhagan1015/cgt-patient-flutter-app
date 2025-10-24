import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class LoginScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginScreenController>(() {
      return LoginScreenController();
    });
  }
}