import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class CustomPromotionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomPromotionsController>(() {
      return CustomPromotionsController();
    });
  }
}