import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/controller/transformation_images_screen_controller.dart';

class TransformationImagesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransformationImagesScreenController>(() {
      return TransformationImagesScreenController();
    });
  }
}
