import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class GiftCardScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GiftCardScreenController>(() {
      return GiftCardScreenController();
    });
  }
}
