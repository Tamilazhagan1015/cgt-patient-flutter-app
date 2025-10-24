import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ServicesListScreenBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut<ServicesListScreenController>(() {
    //   return ServicesListScreenController();
    // });
      Get.put<ServicesListScreenController>(
      ServicesListScreenController(),
      permanent: true,
    );
  }
}