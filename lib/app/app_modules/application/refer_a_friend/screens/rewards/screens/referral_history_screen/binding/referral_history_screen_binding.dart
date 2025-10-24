import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ReferralHistoryScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReferralHistoryScreenController>(() {
      return ReferralHistoryScreenController();
    });
  }
}