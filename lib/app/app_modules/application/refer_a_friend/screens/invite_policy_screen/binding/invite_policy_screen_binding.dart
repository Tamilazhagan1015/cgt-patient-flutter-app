import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class InvitePolicyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InvitePolicyScreenController>(() {
      return InvitePolicyScreenController();
    });
  }
}
