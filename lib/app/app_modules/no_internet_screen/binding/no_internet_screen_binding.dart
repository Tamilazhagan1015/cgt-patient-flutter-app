import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class NoInternetScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoInternetScreenController>(() {
      return NoInternetScreenController();
    });
  }
}