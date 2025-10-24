import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RedeemHistoryScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RedeemHistoryScreenController>(() {
      return RedeemHistoryScreenController();
    });
  }
}