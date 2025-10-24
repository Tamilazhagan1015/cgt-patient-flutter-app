import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SpecialRewardsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpecialRewardsScreenController>(() {
      return SpecialRewardsScreenController();
    });
  }
}