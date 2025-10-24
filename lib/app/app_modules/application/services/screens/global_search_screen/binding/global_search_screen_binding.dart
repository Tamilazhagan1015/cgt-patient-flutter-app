import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class GlobalSearchScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GlobalSearchScreenController>(() {
      return GlobalSearchScreenController();
    });
  }
}