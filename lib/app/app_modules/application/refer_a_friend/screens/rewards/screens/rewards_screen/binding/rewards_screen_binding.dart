import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RewardsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RewardsScreenController>(() {
      return RewardsScreenController();
    });
  }
}
