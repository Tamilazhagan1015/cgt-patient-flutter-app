import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class BotNavBarBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut<BotNavBarController>(() {
    //   return BotNavBarController();
    // });
    Get.put<BotNavBarController>(
      BotNavBarController(),
      permanent: true,
    );
  }
}
