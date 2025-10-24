import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ServiceDescriptionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceDescriptionScreenController>(() {
      return ServiceDescriptionScreenController();
    });
  }
}
