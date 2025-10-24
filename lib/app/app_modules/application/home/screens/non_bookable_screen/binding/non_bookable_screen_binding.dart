import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class NonBookableScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NonBookableScreenController>(() {
      return NonBookableScreenController();
    });
  }
}

